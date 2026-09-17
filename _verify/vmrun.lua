-- vmrun.lua: a headless CeroSecOS machine for the wiki's own verification
-- harness (_verify/check.sh). Not part of the mod; this file lives in the
-- wiki repo and only READS the mod's Lua from CEROSEC_MOD.
--
-- What this gives a caller: load the real engine (same files, same order, as
-- tests/os_test.lua loads them), build a fresh deterministic machine, log a
-- session in, run one command line at a time exactly the way the prompt
-- drives a job (copied from the `exec` helper in tests/os_test.lua -- the
-- scheduler loop is the engine's SCeroSecJobs.lua re-walked by hand, not
-- reimplemented meaning), and hand back the exact lines the terminal would
-- have printed.
--
-- Run with lua5.1. Requires CEROSEC_MOD to point at the mod's repo root, or
-- defaults to the live mod folder the game itself loads.

local Vmrun = {}

Vmrun.MOD_ROOT = os.getenv("CEROSEC_MOD") or "/home/mathieu/Zomboid/mods/CeroSec"
local OS_DIR = Vmrun.MOD_ROOT .. "/42/media/lua/shared/CeroSec/OS/"

-- Same list, same order, as tests/os_test.lua: later files in this list refer
-- to globals the earlier ones define, so the order is not cosmetic.
local FILES = {
	"CeroSecOS", "CeroSecOSComplete", "CeroSecOSCron", "CeroSecOSDev", "CeroSecOSDisk",
	"CeroSecOSFS", "CeroSecOSNet", "CeroSecOSPath", "CeroSecOSScript",
	"CeroSecOSRadio",
	"CeroSecOSShell", "CeroSecOSState", "CeroSecOSSystem", "CeroSecOSUsers",
	"CeroSecOSVM",
}

local loaded = false
local function loadEngine()
	if loaded then return end
	for i = 1, #FILES do
		local path = OS_DIR .. FILES[i] .. ".lua"
		local chunk, err = loadfile(path)
		if not chunk then
			error("vmrun: cannot load " .. path .. " (checked CEROSEC_MOD=" ..
				Vmrun.MOD_ROOT .. "): " .. tostring(err))
		end
		chunk()
	end
	loaded = true
end

-- A fixed moment in the machine's own 1993: 1993-06-15 12:00:00 UTC, seconds
-- since the Unix epoch the way CeroSecOS.dateParts reads env.now (see
-- CeroSecOS.lua, civilFromDays: t=0 is 1970-01-01). Picked once so every
-- wiki example was taken against the same wall clock and `date`, `ls -l` and
-- cron examples never drift between two pages recorded on different days.
Vmrun.FIXED_TIME = 740145600
Vmrun.HOSTNAME = "ksp-wiki-01"

-- A fresh machine: same CeroSecOS.newState every real machine gets, with a
-- deterministic clock in env instead of the game's wall clock. env.now /
-- env.nowMs are the ONLY two fields the engine ever reads for time
-- (CeroSecOS.clockOf, CeroSecOS.nowMsOf) -- nothing else about a fresh state
-- is random, so this machine is as deterministic as the engine itself is.
function Vmrun.newMachine(opts)
	loadEngine()
	opts = opts or {}
	local now = opts.now or Vmrun.FIXED_TIME
	local vm = {
		state = CeroSecOS.newState(opts.hostname or Vmrun.HOSTNAME),
		env = { now = now, nowMs = now * 1000, jobs = {} },
	}
	return vm
end

-- Moves the machine's clock forward by `seconds`, for cron/at examples. This
-- is not a special engine feature: env.now is just the number this harness
-- hands the engine every call, so "advancing time" is this harness choosing
-- to hand it a bigger one next time. What it does NOT do is walk cron's own
-- queue between the old and new time the way the server's scheduler tick
-- does minute by minute -- a jump from 12:00 to 12:05 here does not fire a
-- cron line due at 12:02 unless something in between also calls exec(), the
-- way a `sleep` or a command in the script would. Document this at the call
-- site of any scheduling example.
function Vmrun.advanceTime(vm, seconds)
	vm.env.now = vm.env.now + seconds
	vm.env.nowMs = vm.env.now * 1000
end

-- Logs a session in with CeroSecOS.login, the same call the real BIOS makes
-- once a password is accepted. Stores the running vars/funcs tables the
-- prompt keeps by reference (session.shvars/shfuncs in the real console,
-- see CeroSec.newConsole) so `x=5` on one line and `echo $x` on the next
-- behave the same as they do at the glass.
function Vmrun.login(vm, name, password)
	local session, reason = CeroSecOS.login(vm.state, name, password or "")
	if session == nil then
		error("vmrun: cannot log in as " .. tostring(name) .. ": " .. tostring(reason))
	end
	vm.session = session
	vm.vars = {}
	vm.funcs = {}
	return session
end

-- Adds an ordinary account to the machine BEFORE anyone logs into it, the
-- way tests/os_test.lua's `addUser` helper does it: /etc/passwd is a file
-- now, so a second account is a line appended to that file with setData,
-- exactly the way root's own `useradd` would leave it (CeroSecOSUsers.lua,
-- CeroSecOS.newUser + CeroSecOS.PASSWD_PATH). This is for standing a machine
-- up before the first block of a page; a page that wants to SHOW `useradd`
-- running should call Vmrun.exec(vm, "useradd ...") instead, as root, so the
-- example is the real command and not this shortcut.
function Vmrun.addUser(vm, name, password, home, admin)
	local user = CeroSecOS.newUser(name, password or "", home or ("/home/" .. name), admin)
	local node = CeroSecOS.systemNode(vm.state, CeroSecOS.PASSWD_PATH)
	local text = node.data
	if text ~= "" then text = text .. "\n" end
	text = text .. CeroSecOS.passwdLine(user)
	CeroSecOS.setData(vm.state, { user = "root" }, CeroSecOS.PASSWD_PATH, text, vm.env.now)
end

-- Writes a file straight into the VM's filesystem, the way a floppy or a
-- save brought in from elsewhere would arrive -- NOT the way a player types
-- it. Used to stage a script before a console block runs it, so a page never
-- has to show a multi-hundred-character `edit` session just to get a script
-- onto the disk. The console block that follows should still `chmod +x` it
-- on camera if the recipe needs that, so the wiki shows the real command.
function Vmrun.putFile(vm, path, text)
	local ok, reason = CeroSecOS.writeFile(vm.state, vm.session, path, text, false, vm.env.now)
	if ok == nil then
		error("vmrun: cannot write " .. path .. ": " .. tostring(reason))
	end
end

-- Runs one command line as the prompt would: parse it, make a job, step the
-- job until it stops or hits 500 turns, drain what it wrote each pass. This
-- is CeroSecOS.promptJob and CeroSecOS.jobStep, the exact functions the real
-- terminal calls -- lifted turn for turn from tests/os_test.lua's local
-- `exec`, because a second implementation of "how a line becomes output"
-- would be a second engine, not a bench of the first one.
--
-- Returns ok (boolean, job.status == 0), lines (array of strings, already
-- wrapped to CeroSecOS.COLS by CeroSecOS.fit -- the same wrapping the glass
-- shows), control, data (out-of-band orders: a `read` prompt, a background
-- spawn, `clear`; a wiki example that triggers one should be marked
-- `skip` until a later wave teaches the harness to answer it).
function Vmrun.exec(vm, line)
	local session, env = vm.session, vm.env
	if type(session) ~= "table" then error("vmrun: no session; call Vmrun.login first") end

	local job, refusal = CeroSecOS.promptJob(vm.state, session, line, vm.vars,
		session.status, nil, nil, vm.funcs)
	if job == nil then return false, CeroSecOS.fit({ refusal }) end

	local book = env.jobs
	if book ~= nil then book[#book + 1] = job end

	local out = {}
	local orders = {}
	local turns = 0
	while not CeroSecOS.jobIsOver(job) and turns < 500 do
		turns = turns + 1
		CeroSecOS.jobStep(vm.state, job, env, 1000)
		if job.orders ~= nil then
			for k = 1, #job.orders do orders[#orders + 1] = job.orders[k] end
			job.orders = nil
		end
		for k = 1, #job.out do out[#out + 1] = job.out[k] end
		job.out = {}
		if job.state == "waiting" or job.state == "sleeping" then break end
		if job.spawn ~= nil then break end
	end
	for k = 1, #job.out do out[#out + 1] = job.out[k] end
	job.out = {}
	if job.orders ~= nil then
		for k = 1, #job.orders do orders[#orders + 1] = job.orders[k] end
		job.orders = nil
	end

	if book ~= nil then
		for i = #book, 1, -1 do
			if book[i] == job then table.remove(book, i) end
		end
	end

	session.user = job.session.user
	session.cwd = job.session.cwd
	session.stack = job.session.stack
	session.status = job.status

	local control, data = job.control, job.controlData
	if control == nil and orders[1] ~= nil then
		control = orders[1].control
		data = orders[1].data
	end
	if control == nil and job.state == "waiting" and job.ask ~= nil then
		control = "prompt"
		data = { text = job.ask.text, mask = job.ask.mask, cont = job.cont }
	end
	if control == nil and job.spawn ~= nil then
		control = "job"
		data = { prog = { job.spawn }, args = job.args, name = job.name, cmd = line, bg = true }
	end
	return job.status == 0, CeroSecOS.fit(out), control, data
end

return Vmrun
