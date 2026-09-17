# What the Shell Lacks

The constructs a real Unix `sh` has that this machine's shell does not, and the one input ceiling that lives at the prompt rather than in the parser. See [[Script Limits]] for this machine's own numeric ceilings on a running script.

## What a real `sh` has that this one does not

- No subshells (`( ... )`), see [[Control Flow]].
- No `<` or `2>` redirection, only `>` and `>>`, see [[Shell Basics]].
- No filename wildcard expansion at the prompt, see [[Shell Basics]].
- No comparison operators inside `$(( ))` (`$((1==1))` is a syntax error
  here).
- No arrays, no `local`, no `trap`, no here-documents (`<<`).
- A typed command line at the prompt is capped at 240 characters
  (`CeroSec.INPUT_MAX`); a script run with `sh`/`./name` or staged as a
  file is not subject to that prompt cap, only to the editor's own
  60-column/4096-byte ceilings when it was typed through `edit` (see
  [[The Editor]]).

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:1268;
     42/media/lua/client/CeroSec/CeroSecTerminal.lua:660;
     42/media/lua/server/CeroSec/SCeroSecSystem.lua:2250 -->


The grammar the parser accepts is fixed at the top of the source file that
tokenizes and parses every script; none of `local`, `trap`, `<<`, or array
syntax appear anywhere in it, which is how this page can say they do not
exist rather than merely that no one has tried them yet.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSScript.lua:15-40 -->

## See Also

- [[Script Limits]]
- [[Shell Basics]]
- [[Control Flow]]
