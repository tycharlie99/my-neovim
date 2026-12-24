# My Neovim

Personal Neovim configuration with lazy.nvim, native LSP navigation, Tree-sitter highlighting and folding, Telescope search, and tmux navigation.

## Quick start

1. Install Neovim 0.12+, Git, `curl`, `tar`, a C compiler, CMake, and [ripgrep](https://github.com/BurntSushi/ripgrep). Install the [Tree-sitter CLI](https://github.com/tree-sitter/tree-sitter) 0.26.1+ through your system package manager.
2. Place this repository in your Neovim config directory, usually `~/.config/nvim`. Run `:echo stdpath('config')` to check the path.
3. Start `nvim`. [lazy.nvim](https://lazy.folke.io/) installs plugins, Mason installs the configured language servers and StyLua, and nvim-treesitter installs missing parsers asynchronously. Reopen the file if highlighting was unavailable during installation.
4. Check `:Lazy`, `:Mason`, and `:TSLog` for installation status. Run `:checkhealth mason` if a server needs additional tools.

On Windows, run Neovim in WSL. [win32yank](https://github.com/equalsraf/win32yank) can bridge the Windows clipboard. Over SSH, use a terminal with OSC 52 support to copy out and the terminal's paste shortcut to paste in.

## Keymaps

**Leader is Space.** Press keys in sequence unless joined by a hyphen. For example, `Ctrl-w d` means press Ctrl and W together, release them, then press D without Shift. Pause after `Space`, `g`, `Ctrl-w`, or `z` for which-key hints. Keys below use Normal mode unless noted.

### Native LSP and navigation

These are Neovim defaults. LSP actions depend on the attached server. Use `:checkhealth vim.lsp` to inspect clients and `:help lsp-defaults` for the full list.

| Keys | Action |
| --- | --- |
| `Ctrl-]` | Jump to the definition using the LSP tag function when available. |
| `Ctrl-t` | Return from a tag jump. |
| `Ctrl-w ]` / `Ctrl-w }` | Open the definition in a split / preview window. |
| `Ctrl-o` / `Ctrl-i` | Move backward / forward in the jump list. |
| `gd` / `gD` | Search for a declaration in the current function / from the start of the file. Both use Vim's text search. |
| `grr` | Find references. |
| `gri` / `grt` | Go to the implementation / type definition. |
| `grn` | Rename a symbol. |
| `gra` | Show code actions in Normal or Visual mode. |
| `grx` / `gO` | Run a code lens / list document symbols. |
| `K` | Show hover documentation. Press again to focus the popup. |
| `Ctrl-s` | Show signature help in Insert mode. |
| `[d` / `]d` | Jump to the previous / next diagnostic. |
| `Ctrl-w d` | Show diagnostics for the current line. Press the sequence again to focus the popup. |
| `Ctrl-w p` / `Ctrl-w c` | Return to the previous window / close the focused window. |

For a declaration in another file, such as a C++ header, run `:lua vim.lsp.buf.declaration()`. The optional `gD` override in [lsp.lua](lua/plugins/lsp.lua) is disabled.

### Formatting

**`Space df` is the only custom LSP mapping.** It requests whole-document formatting. Lua uses StyLua through none-ls when available and falls back to `lua_ls` during installation. C and C++ use clangd, which reads the project's `.clang-format` when available.

Native `gq` formats a range using `formatexpr`. Use `gqq` for one line, `gqap` for a paragraph, Visual mode followed by `gq` for a selection, or `gggqG` for all lines. Without LSP range formatting, `gq` may reflow text. Prefer `Space df` for source files.

### Editing and folding

| Keys | Action | Source |
| --- | --- | --- |
| `gcc` / Visual `gc` | Toggle comments on the current line / selected lines. | Native |
| `Space h` | Clear search highlighting. | Custom |
| `Alt-j` / `Alt-k` | Move the current line down / up. | Custom |
| `gi` | Resume Insert mode at the last insertion position. | Native |
| `za` / `zA` | Toggle a fold / toggle folds recursively under the cursor. | Native |
| `zo` / `zc` | Open / close a fold. | Native |
| `zO` / `zC` | Open / close folds recursively at the cursor. | Native |
| `zm` / `zr` | Fold / unfold one more level. | Native |
| `zM` / `zR` | Close / open all folds. | Native |

In Insert mode, `Ctrl-h/j/k/l` move the cursor and `Ctrl-d` decreases indentation by one level. In the nvim-cmp menu, `Ctrl-n` and `Ctrl-p` select the next and previous items. `Ctrl-y` confirms the selected item and `Ctrl-e` cancels completion.

### Windows and tmux

| Keys | Action | Source |
| --- | --- | --- |
| `Ctrl-h/j/k/l` | Move left, down, up, or right across splits and configured tmux panes. | vim-tmux-navigator |
| `Ctrl-\` | Return to the previous pane or split. | vim-tmux-navigator |
| `Ctrl-w v` / `Ctrl-w s` | Split vertically / horizontally. | Native |
| `Ctrl-w h/j/k/l` | Move to the window on the left, below, above, or right. | Native |
| `Ctrl-w <` / `Ctrl-w >` | Decrease / increase width by 5 columns. | Custom |
| `Ctrl-w -` / `Ctrl-w +` | Decrease / increase height by 5 rows when a window is above or below. | Custom |
| `Ctrl-w m` | Maximize the current split or restore the saved layout for this tab. | Custom |
| `Ctrl-w =` / `Ctrl-w T` | Balance splits / move the window to a new tab. | Native |
| `gt` / `gT` | Switch to the next / previous tab. | Native |
| `Ctrl-w q` | Quit the current window. | Native |

Use a count to override the default step, e.g. `10 Ctrl-w >` adds 10 columns. Continue with `<`, `>`, `-`, or `+` without repeating `Ctrl-w`. These keys return to their usual behavior after 500 ms of inactivity or when you leave the buffer. Changing the split layout invalidates the saved maximize layout.

### Buffers, files, and search

| Keys | Action |
| --- | --- |
| `[b` / `]b` | Switch to the previous / next buffer. |
| `:bd` | Delete the current buffer. |
| `Space e` | Toggle nvim-tree. |
| `Ctrl-]` | In nvim-tree, change the root to the selected node. |
| `Ctrl-v` / `Ctrl-x` | In nvim-tree, open the file in a vertical / horizontal split. |
| `C` | In nvim-tree, toggle hiding files with no Git changes. |
| `Space ff` / `Space fg` | Find files / search file contents with ripgrep. |
| `Space fb` / `Space fd` | Search open buffers / diagnostics in the current buffer. |

## Maintenance

- [Mason](lua/plugins/mason.lua) automatically installs the listed language servers (including `gopls`) and formatters. Register additional external formatters in [null-ls.lua](lua/plugins/null-ls.lua).
- [Tree-sitter](lua/plugins/treesitter.lua) uses the `main` branch. Run `:TSInstall <language>` for another parser or `:TSUpdate` to update parsers. Use `:Inspect` to check highlighting and `:InspectTree` to see the syntax tree.
- [Telescope](lua/plugins/picker.lua) builds FZF Native with CMake. If `libfzf.so` is missing, run `:Lazy build telescope-fzf-native.nvim` and restart Neovim.
- To trace a mapping, run `:verbose nmap grn` or `:verbose nmap <Space>df`. For native commands without a mapping, use `:help gd` or `:help CTRL-]`.

## License

This project is licensed under the MIT License.
The license is effective retroactively, applying to all source code, documentation, and related materials created from the project's inception in 2024 up to the present date.
By using or distributing this software, you agree to be bound by the terms of this license throughout the entire period of development and maintenance.
