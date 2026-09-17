# Command env

`env` prints the environment: the shell variables that have been `export`ed, one `NAME=value` per line. This is not every variable the shell knows, only the ones a program it runs would be handed; `x=5` alone does not show up, `export x` after it does.

## Usage

```text
env
```

## Options

None.

## Example

<!-- verify: fresh user=root -->
```console
$ env
```

An account fresh at the prompt has `PATH` and `HOME` set and exported from login, but this harness's bare session starts with no job/shell wrapper around it, so no lines print above; at a real console `env` shows at least `HOME=...` and `PATH=/bin`. See [[Shell Basics]] for `export`.

## Errors

| Message | When |
|---|---|
| `env: usage: env` | any argument given |

## Who can run it

Anybody.

## See Also

- [[Commands System]]
- [[Command type]]
- [[Command exit]]
- [[Accounts and Login]]

## Not verified yet

The example above shows no lines because the harness's bare login session carries no exported `PATH`/`HOME` the way a real console's login does; at the glass, `env` after logging in shows at least `HOME=` and `PATH=/bin`.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1172-1180 -->
