# My Neovim

Personal Neovim configuration with lazy.nvim, native LSP navigation, Tree-sitter highlighting and folding, Telescope search, and tmux navigation.

[Installation](#installation) · [Keymaps](#keymaps) · [Formatting](#formatting) · [Maintenance](#maintenance)

## Requirements

- Neovim 0.12+, Git, `curl`, and `tar`
- A C compiler and CMake for native builds
- [Tree-sitter CLI](https://github.com/tree-sitter/tree-sitter) 0.26.1+ installed through your system package manager
- [ripgrep](https://github.com/BurntSushi/ripgrep) (`rg`) for Telescope searches

## Installation

1. Place this repository in your Neovim config directory, usually `~/.config/nvim`. Run `:echo stdpath('config')` to check the path.
2. Start `nvim`. [lazy.nvim](https://lazy.folke.io/) installs plugins, and nvim-treesitter installs missing parsers in the background.
3. **Open or create a file** to trigger the installation checks for language servers and StyLua. For example, run `:edit init.lua` from the root of this repository. Starting with an empty buffer alone leaves these checks pending.
4. Check `:Lazy`, `:Mason`, and `:TSLog` for progress. Reopen the file after installation if highlighting or language features are missing.

On Windows, run Neovim in WSL. [win32yank](https://github.com/equalsraf/win32yank) can bridge the Windows clipboard. Over SSH, use a terminal with OSC 52 support to copy out and the terminal's paste shortcut to paste in.

## Directory structure

| Path | Purpose |
| --- | --- |
| [init.lua](init.lua) | Set the leader keys and load the configuration. |
| [lua/config/](lua/config/) | Configure editor options, keymaps, autocommands, the clipboard, and lazy.nvim. |
| [lua/plugins/](lua/plugins/) | Define plugin settings, dependencies, and load events by feature. |
| [lua/utils/](lua/utils/) | Implement continuous resizing and window layout restoration. |
| [lazy-lock.json](lazy-lock.json) | Pin plugin revisions for reproducible installs. |

## Keymaps

**Leader is Space.** Press keys in sequence unless joined by a hyphen. For example, `Ctrl-w d` means press Ctrl and W together, release them, then press D without Shift. Pause after `Space`, `g`, `Ctrl-w`, or `z` for which-key hints. Keys below use Normal mode unless noted.

### General editing

| Keys | Action | Source |
| --- | --- | --- |
| `gcc` / Visual `gc` | Toggle comments on the current line / selected lines. | Native |
| `:noh` | Clear search highlighting. | Native |
| `Alt-j` / `Alt-k` | Move the current line down / up. | Custom |
| `gi` | Resume Insert mode at the last insertion position. | Native |
| `gv` | Reselect the previous Visual selection. | Native |
| Insert `Ctrl-t` / `Ctrl-d` | Increase / decrease indentation by one level. | Native |

### Buffers

| Keys | Action |
| --- | --- |
| `[b` / `]b` | Switch to the previous / next buffer. |
| `Ctrl-^` | Switch to the alternate file in this window. |
| `:ls` / `:bd` | List buffers / delete the current buffer. |

### Windows and tmux

| Keys | Action | Source |
| --- | --- | --- |
| `Ctrl-h/j/k/l` | Move left, down, up, or right across splits and configured tmux panes. | vim-tmux-navigator |
| `Ctrl-\` | Return to the previous pane or split. | vim-tmux-navigator |
| `Ctrl-w v` / `Ctrl-w s` | Split vertically / horizontally. | Native |
| `Ctrl-w h/j/k/l` | Move to the window on the left, below, above, or right. | Native |
| `Ctrl-w <` / `Ctrl-w >` | Decrease / increase width by 5 columns. | Custom |
| `Ctrl-w -` / `Ctrl-w +` | Decrease / increase height by 5 rows when a window is above or below. | Custom |
| `Ctrl-w m` | Maximize the current split or restore the saved layout. | Custom |
| `Ctrl-w =` | Balance splits. | Native |
| `Ctrl-w q` | Quit the current window. | Native |

Use a count to override the default step, e.g. `10 Ctrl-w >` adds 10 columns. Continue with `<`, `>`, `-`, or `+` without repeating `Ctrl-w`. These keys return to their usual behavior after 500 ms of inactivity or when you leave the buffer. Changing the split layout invalidates the saved maximize layout.

### Folding

| Keys | Action |
| --- | --- |
| `za` / `zA` | Toggle a fold / toggle folds recursively under the cursor. |
| `zo` / `zc` | Open / close a fold. |
| `zO` / `zC` | Open / close folds recursively at the cursor. |
| `zm` / `zr` | Fold / unfold one more level. |
| `zM` / `zR` | Close / open all folds. |

### Code navigation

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
| `gO` | List document symbols. |

For a declaration in another file, such as a C++ header, run `:lua vim.lsp.buf.declaration()`. The optional `gD` override in [lsp.lua](lua/plugins/lsp.lua) is disabled.

### LSP actions

| Keys | Action |
| --- | --- |
| `grn` | Rename a symbol. |
| `gra` | Show code actions in Normal or Visual mode. |
| `grx` | Run a code lens. |
| `K` | Show hover documentation. Press again to focus the popup. |
| `Ctrl-s` | Show signature help in Insert mode. |

### Diagnostics

| Keys | Action |
| --- | --- |
| `[d` / `]d` | Jump to the previous / next diagnostic. |
| `Ctrl-w d` | Show diagnostics for the current line. Press the sequence again to focus the popup. |
| `Ctrl-w p` / `Ctrl-w c` | Return to the previous window / close the focused window. |

### Completion

In Insert mode, use the [nvim-cmp defaults](lua/plugins/completion.lua).

| Keys | Action |
| --- | --- |
| `Ctrl-n` / `Ctrl-p` | Start completion or select the next / previous candidate. |
| `Ctrl-y` / `Ctrl-e` | Confirm the selected candidate / cancel completion. |

### Telescope and nvim-tree

| Keys | Action |
| --- | --- |
| `Space e` | Toggle nvim-tree. |
| `Space ff` / `Space fg` | Find files / search file contents with ripgrep. |
| `Space fb` / `Space fd` | Search open buffers / diagnostics in the current buffer. |

Telescope and nvim-tree share these shortcuts for opening files.

| Keys | Action |
| --- | --- |
| `Enter` | Open the selected file. |
| `Ctrl-v` | Open in a vertical split. |
| `Ctrl-x` | Open in a horizontal split. |

In nvim-tree, press `Ctrl-]` to change the root to the selected node. Use these filters to control what the tree shows.

| Key | Toggle |
| --- | --- |
| `I` | Files ignored by Git, such as development logs |
| `H` | Hidden files and directories |
| `U` | [Custom filters](lua/plugins/explorer.lua), currently `.git` |
| `C` | Files with no Git changes |

Telescope's file and text searches use ripgrep's default ignore rules. Toggling a filter in nvim-tree only affects the tree.

## Formatting

Use Neovim's native `gq` operator to format a range through `formatexpr`.

| Keys | Range |
| --- | --- |
| `gggqG` | Entire file |
| `gqG` | Current line through the end of the file |
| `gqq` | Current line |
| `gqap` | Current paragraph |
| Visual `gq` | Selected lines |

Lua formatting uses StyLua through none-ls. Both document and range formatting are disabled in `lua_ls`. Check `:Mason` for StyLua if formatting is unavailable. C and C++ use clangd, which reads the project's `.clang-format` when available.

Check `:setlocal formatexpr?` for `v:lua.vim.lsp.formatexpr()`. Without a range formatter, `gq` may reflow plain text or leave the range unchanged.

## Maintenance

- [Mason](lua/plugins/mason.lua) automatically installs the listed language servers (including `gopls`) and formatters. Run `:checkhealth mason` to check tool dependencies. Register additional external formatters in [null-ls.lua](lua/plugins/null-ls.lua).
- [Tree-sitter](lua/plugins/treesitter.lua) uses the `main` branch. Run `:TSInstall <language>` for another parser or `:TSUpdate` to update parsers. Use `:Inspect` to check highlighting and `:InspectTree` to see the syntax tree.
- [Telescope](lua/plugins/picker.lua) builds FZF Native with CMake. If `libfzf.so` is missing, run `:Lazy build telescope-fzf-native.nvim` and restart Neovim.
- To trace a mapping, run `:verbose nmap grn` or `:verbose nmap <Space>ff`. For native commands without a mapping, use `:help gd` or `:help CTRL-]`.

## License

This project is licensed under the MIT License.
The license is effective retroactively, applying to all source code, documentation, and related materials created from the project's inception in 2024 up to the present date.
By using or distributing this software, you agree to be bound by the terms of this license throughout the entire period of development and maintenance.
