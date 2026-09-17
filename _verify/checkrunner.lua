-- checkrunner.lua: the actual work behind _verify/check.sh. Parses every
-- *.md at the wiki root for ```console``` / ```sh``` blocks, replays the
-- console blocks against a real vmrun.lua machine, and reports a diff for
-- every block whose real output does not match what the page shows.
--
-- Run with: lua5.1 _verify/checkrunner.lua [file.md ...]
-- With no arguments, checks every *.md directly under the wiki root (not
-- recursing into _verify, since nothing there is a wiki page).
--
-- Block convention (see _verify/README.txt and _verify/STYLE.txt):
--   <!-- verify: fresh user=root -->            new machine, log user in
--   <!-- verify: fresh user=NAME password=PW --> new machine, ordinary user
--   <!-- verify: continue -->                    same machine+session as the
--                                                 page's previous block
--   <!-- verify: skip reason="..." -->           not replayed; counts as
--                                                 skipped, never as passed
--   <!-- verify: file=/path -->                  the following ```sh``` block
--                                                 is written to that path on
--                                                 the CURRENT machine (needs
--                                                 a prior fresh/continue)
-- A ```console``` block with none of the above directives immediately above
-- it is an error: every example on this wiki must be classified.
--
-- Inside a console block, a line starting with "$ " or "# " is a command;
-- every line up to the next such prompt is that command's expected output,
-- byte for byte, including blank lines. The "$ " vs "# " choice is cosmetic
-- (it tells the reader who is at the keyboard) and is not itself checked
-- against who vmrun is actually logged in as -- the fresh/continue directive
-- is what controls that; keep the two in agreement by hand.

local root = arg[0]:match("^(.*)/[^/]+$") or "."
package.path = root .. "/?.lua;" .. package.path
local Vmrun = dofile(root .. "/vmrun.lua")

local wikiRoot = root .. "/.."

local function readFile(path)
	local f, err = io.open(path, "r")
	if not f then return nil, err end
	local text = f:read("*a")
	f:close()
	return text
end

local function splitLines(text)
	local lines = {}
	-- Keep it simple: split on "\n", drop a single trailing "\r" per line so
	-- a CRLF-saved page still parses the same as an LF one.
	for line in (text .. "\n"):gmatch("(.-)\n") do
		lines[#lines + 1] = (line:gsub("\r$", ""))
	end
	-- gmatch on "text\n" yields one trailing empty string for the appended
	-- newline; drop it so callers do not see a phantom last line.
	if lines[#lines] == "" then lines[#lines] = nil end
	return lines
end

-- Extracts every fenced ```console```/```sh``` block from a page's lines,
-- with whatever <!-- verify: ... --> comment(s) sat directly above its fence
-- (blank lines allowed between the two are NOT allowed here on purpose: a
-- directive must sit right above its block, so nothing between them can be
-- mistaken for its target). `pending` accumulates as a LIST, because two
-- stacked directive comments above one block used to mean the first was
-- lost in silence -- see combineDirectives below, which is what now decides
-- whether a stack is legal.
--
-- Every fence, of ANY language, must carry a label. A bare ``` opening fence
-- is invisible to this extractor (its whole body, including anything that
-- looks like a terminal session, is skipped without a word), which is
-- exactly the hole this closes: a bare opening fence is now a hard error,
-- named by file:line, returned in `errors` rather than raised, so one bad
-- page does not abort the run.
local function extractBlocks(lines)
	local blocks, errors = {}, {}
	local pending = nil
	local i = 1
	while i <= #lines do
		local line = lines[i]
		local directive = line:match("^<!%-%-%s*verify:%s*(.-)%s*%-%->%s*$")
		if directive then
			pending = pending or {}
			pending[#pending + 1] = directive
			i = i + 1
		else
			local fenceType = line:match("^```(%a+)%s*$")
			local bareFence = line == "```"
			-- A ```text``` fence is captured too, but only when a directive
			-- sits directly above it (the 'expect' block, holding the
			-- output a preceding 'run' sh block must match). A bare
			-- ```text``` with nothing above it is unrelated sample text and
			-- falls through to the generic skip branch below, unchanged.
			if fenceType == "console" or fenceType == "sh"
				or (fenceType == "text" and pending ~= nil) then
				local startLine = i
				local body = {}
				i = i + 1
				while i <= #lines and lines[i] ~= "```" do
					body[#body + 1] = lines[i]
					i = i + 1
				end
				if i > #lines then
					error("unterminated ``` fence starting at line " .. startLine)
				end
				i = i + 1 -- skip closing fence
				blocks[#blocks + 1] = {
					type = fenceType, directiveList = pending, body = body, line = startLine,
				}
				pending = nil
			elseif fenceType then
				-- A labeled fence this checker does not replay (lua, text,
				-- bash...): skip its body verbatim, closing bare ``` included,
				-- so nothing inside it is mistaken for a directive or a fence.
				local startLine = i
				i = i + 1
				while i <= #lines and lines[i] ~= "```" do i = i + 1 end
				if i > #lines then
					error("unterminated ``` fence starting at line " .. startLine)
				end
				i = i + 1
				pending = nil
			elseif bareFence then
				local startLine = i
				errors[#errors + 1] = { line = startLine, msg =
					"opening ``` fence has no language label -- every fence " ..
					"must be labeled ('text' for anything not meant to be replayed)" }
				i = i + 1
				while i <= #lines and lines[i] ~= "```" do i = i + 1 end
				i = i + 1 -- past its (also bare) closing fence, if any
				pending = nil
			else
				if line:match("%S") then pending = nil end
				i = i + 1
			end
		end
	end
	return blocks, errors
end

-- A console block's body, split into command/expected-output turns.
local function splitTurns(body, blockLine)
	local turns = {}
	local cur = nil
	for _, l in ipairs(body) do
		local cmd = l:match("^%$ (.*)$")
		local isRoot = false
		if cmd == nil then
			cmd = l:match("^# (.*)$")
			isRoot = cmd ~= nil
		end
		if cmd ~= nil then
			cur = { cmd = cmd, root = isRoot, expected = {} }
			turns[#turns + 1] = cur
		else
			if cur == nil then
				error("console block at line " .. blockLine ..
					": output line before any '$ ' or '# ' prompt: " .. l)
			end
			cur.expected[#cur.expected + 1] = l
		end
	end
	return turns
end

local function parseDirective(directive)
	local action = directive:match("^(%a+)")
	local out = { action = action }
	if action == "fresh" then
		out.user = directive:match("user=(%S+)") or "root"
		out.password = directive:match("password=(%S+)") or ""
	elseif action == "skip" then
		out.reason = directive:match('reason="([^"]*)"') or "(no reason given)"
	elseif action == "file" then
		out.path = directive:match("file=(%S+)")
	elseif action == "run" then
		-- 'run fresh [user=NAME] [password=PW]' or 'run continue': sits
		-- above a ```sh``` block whose body is typed commands, one per
		-- line, no '$ '/'# ' prompt -- the "paste this at the prompt"
		-- recipe block, replayed line by line in sequence.
		-- 'run skip reason="..."': same shape of block (a command shown to
		-- the reader), but never replayed -- for a command whose real
		-- effect needs something vmrun does not have (a clock tick driving
		-- cron/at, a keystroke-by-keystroke editor session). Counts as
		-- skipped, same as a console block's plain 'skip'.
		out.mode = directive:match("^run%s+(%a+)") or "continue"
		if out.mode == "fresh" then
			out.user = directive:match("user=(%S+)") or "root"
			out.password = directive:match("password=(%S+)") or ""
		elseif out.mode == "skip" then
			out.reason = directive:match('reason="([^"]*)"') or "(no reason given)"
		end
	elseif action == "expect" then
		-- Marks the ```text``` block right after a 'run' block as its
		-- expected combined output; see checkFile.
	end
	return out
end

-- A block used to keep only the LAST of several stacked <!-- verify: ... -->
-- comments (extractBlocks overwrote `pending` on each new directive line),
-- so the first one was lost without a trace. The only stack this wiki wants
-- is 'fresh' immediately followed by 'file=', at the top of a page, to open
-- a brand new machine and stage its very first file in one shot (no
-- throwaway login block just to get a machine to write to). Any other stack
-- is refused loudly rather than silently keeping one comment and dropping
-- the rest.
local function combineDirectives(list, path, line)
	if list == nil then return nil end
	if #list == 1 then return parseDirective(list[1]) end
	if #list == 2 then
		local a, b = parseDirective(list[1]), parseDirective(list[2])
		local fresh, file
		if a.action == "fresh" and b.action == "file" then fresh, file = a, b end
		if a.action == "file" and b.action == "fresh" then fresh, file = b, a end
		if fresh and file then
			fresh.filePath = file.path
			return fresh
		end
	end
	io.stderr:write("FAIL " .. path .. ":" .. line ..
		": stacked verify directives ('" .. table.concat(list, "' then '") ..
		"') are not supported -- only 'fresh' immediately followed by " ..
		"'file=' may combine; anything else must be a single directive\n")
	return { action = "stacked_error" }
end

-- Runs one command through vm, folding in the three controls the checker
-- already understands (exit/clear/wall) the same way for a console block's
-- turns and a 'run' sh block's typed lines alike. Appends a report line and
-- answers ok=false when the control is anything else (an interactive prompt
-- the harness cannot step through).
local function execWithControls(vm, cmd, report)
	local ok, actual, control, data = Vmrun.exec(vm, cmd)
	if control == "exit" or control == "clear" then
		-- nothing to append; the control itself is the whole story
	elseif control == "wall" and data ~= nil and data.lines ~= nil then
		for _, l in ipairs(data.lines) do actual[#actual + 1] = l end
	elseif control ~= nil then
		report[#report + 1] = "    command '" .. cmd ..
			"' left an unhandled control '" .. tostring(control) ..
			"' (interactive prompts are not replayable yet; mark this block skip)"
		return actual, false
	end
	return actual, true
end

-- A 'run'/'expect' pair ignores TRAILING blank lines on both sides: the
-- engine's own file-writing (a trailing "\n" becoming a last empty line
-- through splitLines) is a storage artifact, not something a beginner's
-- recipe should have to explain or paste as a mystery empty line at the
-- bottom of a "you should see" box. Leading and inner blank lines still
-- matter and are not touched. See _verify/STYLE.txt, "Recipe format".
local function trimTrailingBlank(list)
	local out = {}
	for i = 1, #list do out[i] = list[i] end
	while #out > 0 and out[#out] == "" do out[#out] = nil end
	return out
end

local function diffLines(expected, actual)
	local out = {}
	local n = math.max(#expected, #actual)
	for i = 1, n do
		local e, a = expected[i], actual[i]
		if e ~= a then
			out[#out + 1] = string.format(
				"    line %d: expected |%s|  got |%s|",
				i, e ~= nil and e or "(missing)", a ~= nil and a or "(missing)")
		end
	end
	return out
end

-- A line that starts (after leading whitespace) with `<!--` opens an HTML
-- block in CommonMark/GFM, which INTERRUPTS whatever paragraph, list item
-- or table it sits inside: the rendered page shows a paragraph cut off mid-
-- sentence and a new one starting with the leftover punctuation. This runs
-- on every .md file, fence-aware but independent of ```console```/```sh```
-- replay, so a page with no example block at all (Home.md, _Sidebar.md) is
-- still checked. See _verify/STYLE.txt, "Comments that interrupt a
-- paragraph".
local function lintCommentPlacement(path, lines, totals)
	local inCode = false
	for i, line in ipairs(lines) do
		if line:match("^```%a*%s*$") then
			inCode = not inCode
		elseif not inCode then
			if line:match("^%s*<!%-%-") then
				local prev = lines[i - 1] or ""
				local prevTrim = prev:match("^%s*(.-)%s*$")
				local prevOk = prevTrim == "" or prevTrim:match("^<!%-%-.*%-%->$") or prevTrim == "```"
				if not prevOk then
					io.stderr:write("FAIL " .. path .. ":" .. i ..
						": comment glued to the previous line with no blank line " ..
						"between them -- it interrupts the paragraph when rendered " ..
						"(see _verify/STYLE.txt)\n")
					totals.failed = totals.failed + 1
				end
				local trailing = line:match("%-%->%s*(.-)%s*$")
				if trailing and trailing ~= "" then
					io.stderr:write("FAIL " .. path .. ":" .. i ..
						": text follows --> on the same line -- move the comment " ..
						"after the text instead (see _verify/STYLE.txt)\n")
					totals.failed = totals.failed + 1
				end
			end
		end
	end
end

-- A page in the new step-by-step recipe format (see _verify/STYLE.txt,
-- "Recipe format") never uses a 4-space indented code block: every block a
-- reader might copy has to be a labeled fence so the harness can see it,
-- and an indented block is invisible to the fence scanner the same way a
-- bare ``` used to be. Only fires on a page that already uses 'run'
-- somewhere (see newFormatPage in checkFile); every other page on the wiki
-- still uses indentation for a plain "here is the equivalent line" aside
-- and is untouched. A line right under a list item ('- ' or '1. ') is an
-- ordinary paragraph continuation, not a stray code block, and is not
-- flagged.
local function lintIndentedCode(path, lines, totals, newFormatPage)
	if not newFormatPage then return end
	local inCode = false
	for i, line in ipairs(lines) do
		if line:match("^```%a*%s*$") then
			inCode = not inCode
		elseif not inCode and line:match("^    %S") then
			local prev = lines[i - 1] or ""
			if prev:match("^%s*$") then
				local j = i - 1
				while j >= 1 and lines[j]:match("^%s*$") do j = j - 1 end
				local underList = j >= 1 and (lines[j]:match("^%s*[-*+]%s") ~= nil
					or lines[j]:match("^%s*%d+%.%s") ~= nil)
				if not underList then
					io.stderr:write("FAIL " .. path .. ":" .. i ..
						": indented code block (4 spaces after a blank line, " ..
						"outside a list) on a page in the new recipe format -- " ..
						"use a labeled fence instead (see _verify/STYLE.txt)\n")
					totals.failed = totals.failed + 1
				end
			end
		end
	end
end

local function checkFile(path, totals)
	local text, err = readFile(path)
	if not text then
		io.stderr:write("cannot read " .. path .. ": " .. tostring(err) .. "\n")
		totals.hardError = true
		return
	end
	local lines = splitLines(text)
	-- A page that uses 'run' anywhere has opted into the new step-by-step
	-- recipe format; computed early so both lints below and the block loop
	-- further down can all key off the same one flag.
	local newFormatPage = text:find("verify: run", 1, true) ~= nil
	lintCommentPlacement(path, lines, totals)
	lintIndentedCode(path, lines, totals, newFormatPage)
	-- extractBlocks can still raise (an unterminated fence): pcall it so one
	-- broken page reports FAIL and lets the rest of the run continue instead
	-- of aborting checkrunner entirely with a path-less Lua error.
	local okExtract, blocks, fenceErrors = pcall(extractBlocks, lines)
	if not okExtract then
		io.stderr:write("FAIL " .. path .. ": " .. tostring(blocks) .. "\n")
		totals.failed = totals.failed + 1
		return
	end
	for _, e in ipairs(fenceErrors) do
		io.stderr:write("FAIL " .. path .. ":" .. e.line .. ": " .. e.msg .. "\n")
		totals.failed = totals.failed + 1
	end

	-- A parser that finds nothing in a file that plainly has a fence is a
	-- broken parser, not a clean page: this must fail loudly rather than
	-- report a quiet zero.
	local mentionsConsole = text:find("```console", 1, true) ~= nil
	local sawConsole = false
	for _, b in ipairs(blocks) do if b.type == "console" then sawConsole = true end end
	if mentionsConsole and not sawConsole then
		io.stderr:write("PARSER BUG: " .. path ..
			" contains ```console``` but zero blocks were extracted\n")
		totals.hardError = true
		return
	end

	local vm = nil
	local pendingFile = nil -- path staged by a `file=` directive, for the NEXT sh block
	-- newFormatPage (above): an sh block with no directive at all is a hard
	-- failure once a page has opted into the new format, so a typed-command
	-- block can never pass unseen.

	local idx = 1
	while idx <= #blocks do
		local b = blocks[idx]
		if b.type == "sh" then
			if b.directiveList == nil and newFormatPage then
				io.stderr:write("FAIL " .. path .. ":" .. b.line ..
					": sh block with no <!-- verify: ... --> directive on a page " ..
					"that uses 'run' -- every block must be classified once a page " ..
					"is in the new recipe format (see _verify/STYLE.txt)\n")
				totals.failed = totals.failed + 1
			end
			local d = combineDirectives(b.directiveList, path, b.line)
			if d ~= nil then
				if d.action == "stacked_error" then
					totals.failed = totals.failed + 1
				elseif d.action == "fresh" then
					-- Combined 'fresh' + 'file=' above one sh block: open the
					-- machine here (same as a console block's fresh would),
					-- then stage this block's body as usual below.
					vm = Vmrun.newMachine()
					if d.user == "root" then
						Vmrun.login(vm, "root", d.password)
					else
						Vmrun.addUser(vm, d.user, d.password)
						Vmrun.login(vm, d.user, d.password)
					end
					pendingFile = d.filePath
				elseif d.action == "file" then
					pendingFile = d.path
				elseif d.action == "run" and d.mode == "skip" then
					totals.skipped = totals.skipped + 1
					io.write("SKIP " .. path .. ":" .. b.line .. ": " .. d.reason .. "\n")
				elseif d.action == "run" then
					if d.mode == "fresh" then
						vm = Vmrun.newMachine()
						if d.user == "root" then
							Vmrun.login(vm, "root", d.password)
						else
							Vmrun.addUser(vm, d.user, d.password)
							Vmrun.login(vm, d.user, d.password)
						end
					elseif vm == nil then
						io.stderr:write("FAIL " .. path .. ":" .. b.line ..
							": 'run continue' with no earlier fresh/continue " ..
							"block on this page\n")
						totals.failed = totals.failed + 1
						vm = "broken"
					end
					if vm ~= "broken" then
						local actualAll, report, blockOk = {}, {}, true
						for _, cmdLine in ipairs(b.body) do
							if cmdLine:match("%S") then
								local actual, ctrlOk = execWithControls(vm, cmdLine, report)
								if not ctrlOk then blockOk = false end
								for _, l in ipairs(actual) do actualAll[#actualAll + 1] = l end
							end
						end
						-- The 'expect' block, when the very next fenced block is one, is
						-- this run block's expected combined output. With none, the
						-- recipe is claiming silence, so the real output must be empty
						-- too -- otherwise "nothing is printed" would be an unchecked
						-- claim rather than a proven one.
						local expected = {}
						local nextB = blocks[idx + 1]
						if nextB ~= nil and nextB.type == "text"
							and nextB.directiveList ~= nil
							and #nextB.directiveList == 1
							and nextB.directiveList[1]:match("^expect%s*$") then
							expected = nextB.body
							idx = idx + 1 -- consumed as this block's expected output
						end
						local d2 = diffLines(trimTrailingBlank(expected), trimTrailingBlank(actualAll))
						if #d2 > 0 then
							blockOk = false
							for _, l in ipairs(d2) do report[#report + 1] = l end
						end
						if blockOk then
							totals.checked = totals.checked + 1
						else
							totals.failed = totals.failed + 1
							io.write("FAIL " .. path .. ":" .. b.line .. "\n")
							for _, l in ipairs(report) do io.write(l .. "\n") end
						end
					end
				end
			end
			if pendingFile ~= nil then
				if vm == nil then
					io.stderr:write("FAIL " .. path .. ":" .. b.line ..
						": file= block needs a machine from an earlier fresh/continue\n")
					totals.failed = totals.failed + 1
				else
					local content = table.concat(b.body, "\n")
					if content ~= "" then content = content .. "\n" end
					local ok, perr = pcall(Vmrun.putFile, vm, pendingFile, content)
					if not ok then
						io.stderr:write("FAIL " .. path .. ":" .. b.line .. ": " ..
							tostring(perr) .. "\n")
						totals.failed = totals.failed + 1
					end
				end
				pendingFile = nil
			end
			-- An sh block with no file= directive is sample text only (e.g. a
			-- script shown for reading, never staged or run); it is not
			-- counted at all.
		elseif b.type == "console" then
			if b.directiveList == nil then
				io.stderr:write("FAIL " .. path .. ":" .. b.line ..
					": console block with no <!-- verify: ... --> directive\n")
				totals.failed = totals.failed + 1
			else
				local d = combineDirectives(b.directiveList, path, b.line)
				if d.action == "stacked_error" then
					totals.failed = totals.failed + 1
				elseif d.action == "skip" then
					totals.skipped = totals.skipped + 1
					io.write("SKIP " .. path .. ":" .. b.line .. ": " .. d.reason .. "\n")
				elseif d.action == "fresh" or d.action == "continue" then
					if d.action == "fresh" then
						vm = Vmrun.newMachine()
						if d.user == "root" then
							Vmrun.login(vm, "root", d.password)
						else
							Vmrun.addUser(vm, d.user, d.password)
							Vmrun.login(vm, d.user, d.password)
						end
					elseif vm == nil then
						io.stderr:write("FAIL " .. path .. ":" .. b.line ..
							": 'continue' with no earlier 'fresh' block on this page\n")
						totals.failed = totals.failed + 1
						vm = "broken"
					end

					if vm ~= "broken" then
						-- splitTurns raises on a line before any '$ '/'# ' prompt;
						-- pcall it so that page reports FAIL (with file:line) and
						-- the run keeps going, instead of an uncaught Lua error
						-- that aborts checkrunner outright with no path attached.
						local okTurns, turns = pcall(splitTurns, b.body, b.line)
						if not okTurns then
							io.stderr:write("FAIL " .. path .. ":" .. b.line .. ": " ..
								tostring(turns) .. "\n")
							totals.failed = totals.failed + 1
						else
							local blockOk = true
							local report = {}
							for _, t in ipairs(turns) do
								local ok, actual, control, data = Vmrun.exec(vm, t.cmd)
								-- A handful of controls have a fixed, screen-free
								-- meaning this harness CAN replay without a real
								-- terminal window behind it: 'exit'/'clear' hand
								-- back no lines of their own (nothing left to
								-- diff), and a successful 'wall' hands back the
								-- exact broadcast lines this console's own glass
								-- would show, which the engine already formats
								-- deterministically (see vmrun.lua's FIXED_TIME).
								-- Anything else stays an unhandled control: mark
								-- that block skip.
								if control == "exit" or control == "clear" then
									-- nothing to append; the control itself is
									-- the whole story
								elseif control == "wall" and data ~= nil and data.lines ~= nil then
									for _, l in ipairs(data.lines) do actual[#actual + 1] = l end
								elseif control ~= nil then
									report[#report + 1] = "    command '" .. t.cmd ..
										"' left an unhandled control '" .. tostring(control) ..
										"' (interactive prompts are not replayable yet; mark this block skip)"
									blockOk = false
								end
								local d2 = diffLines(t.expected, actual)
								if #d2 > 0 then
									blockOk = false
									report[#report + 1] = "    $ " .. t.cmd
									for _, l in ipairs(d2) do report[#report + 1] = l end
								end
							end
							if blockOk then
								totals.checked = totals.checked + 1
							else
								totals.failed = totals.failed + 1
								io.write("FAIL " .. path .. ":" .. b.line .. "\n")
								for _, l in ipairs(report) do io.write(l .. "\n") end
							end
						end
					end
				else
					io.stderr:write("FAIL " .. path .. ":" .. b.line ..
						": unknown verify directive '" .. tostring(d.action) .. "'\n")
					totals.failed = totals.failed + 1
				end
			end
		end
		idx = idx + 1
	end
end

local function listMarkdownFiles()
	local files = {}
	local p = io.popen("ls -1 '" .. wikiRoot .. "'/*.md 2>/dev/null")
	if p then
		for line in p:lines() do files[#files + 1] = line end
		p:close()
	end
	return files
end

local function main()
	local files = {}
	for i = 1, #arg do files[#files + 1] = arg[i] end
	if #files == 0 then files = listMarkdownFiles() end

	local totals = { checked = 0, skipped = 0, failed = 0, hardError = false }
	for _, f in ipairs(files) do checkFile(f, totals) end

	io.write(string.format("%d checked, %d skipped, %d failed\n",
		totals.checked, totals.skipped, totals.failed))
	if totals.hardError or totals.failed > 0 then os.exit(1) end
	os.exit(0)
end

main()
