# Keybinding changes

`<leader>` is Space. Press `Ctrl-Space` for the leader menu or `<leader>fk` to search mappings.

Editor-wide shortcuts now live in `lua/core/keymaps.lua`. Plugin shortcuts live with their plugin specs; `lua/plugin/whichkey.lua` supplies the group names and reads each mapping’s description. Aerial’s `<leader>o`, for example, has one definition covering both Normal and Visual modes.

| Binding | Change and reason |
| --- | --- |
| `Ctrl-Space` | Opens which-key at the actual leader instead of looking up an incorrectly escaped prefix. |
| `af`, `if`, and other text objects | Use the installed Tree-sitter selection API in Visual and operator-pending modes. Only captures provided by the buffer’s language override native text objects. |
| `<leader>lh` | Still toggles hints for the current buffer. Rust starts with hints off. A shared `LspAttach` hook installs LSP shortcuts for separately configured clients such as TypeScript, too. |
| `<leader>vc` / `<leader>vp` | Compile and preview are local to buffers with the corresponding VimTeX commands. VimTeX’s built-in shortcuts use `\l` so they don’t compete with `<leader>l` for LSP. |
| `<leader>\g` | Works before entering Insert mode and uses Copilot’s actual state, including changes made with `:Copilot enable` or `:Copilot disable`. |
| `F12` | Toggles the terminal from Normal mode or a ToggleTerm terminal, freeing backtick for mark jumps and literal input. |
| `<leader>dc` / `<leader>tw` | Start or continue debugging / toggle workspace diagnostics. Removed their aliases `<leader>ds` / `<leader>tt` and the no-op session lookup `<leader>dg`. |
| `Ctrl-h/j/k/l` | Retained for window navigation; removed the duplicate Alt bindings. `<C-w>` followed by a direction also works in plugin windows that reserve a Ctrl key. |

Gitsigns hunk actions are buffer-local on attach. Telescope’s two buffer pickers remain distinct: `<leader><leader>` shows a preview; `<leader>fb` omits it.
