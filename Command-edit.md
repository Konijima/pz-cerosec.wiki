# Command edit

Opens the file in the built-in editor. See [[The Editor]] for how the editor itself works, including its own size limits.

## Usage

```text
edit <file>
```

## Errors

| Message | Why |
| --- | --- |
| `edit: NAME: is a directory` | You named a directory, not a file. |
| `edit: NAME: permission denied` | You may not read it. |
| `edit: NAME: not a directory` | Something on the path to the new file is not a directory. |
| `edit: NAME: invalid name` | The file name itself is not valid. |

Opening a file that does not exist yet starts a new, empty buffer, as long as the directory it would be saved into is one you may write.

## Example

`edit` itself hands the harness an unhandled `edit` control it cannot
replay, but an error path that never opens the editor UI can be shown:

<!-- verify: fresh user=root -->
```console
$ edit /etc
edit: /etc: is a directory
```

## See Also

- [[Commands Files]]
- [[Command cat]]
- [[Command ls]]
- [[The Editor]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5025 -->
