# Neovim config

lazy.nvim, one file per plugin in `lua/plugins/`. Global settings live in `lua/core/`.

```
init.lua
lua/core/     options.lua  lazy.lua  keymaps.lua  autocmds.lua
lua/plugins/  <plugin>.lua   # spec + config + keymaps together
```

`<leader>` is `Space`. Press `<leader>?` for the buffer's live keymaps (which-key).

## Windows & buffers

| Key | Mode | Action |
|---|---|---|
| `<C-h/j/k/l>` | n, terminal | Move to left / lower / upper / right window |
| `<A-h>` / `<A-l>` | n | Previous / next buffer |
| `<A-c>` | n | Close buffer |
| `<A-p>` | n | Pin buffer |
| `<A-1>`–`<A-4>` | n | Jump to harpoon file 1–4 |
| `<leader>w` | n | Save file |
| `<Esc>` | n | Clear search highlight |
| `J` / `K` | v | Move selected lines down / up |
| `p` | x | Paste over selection without overwriting the register |
| `<C-d>` / `<C-u>` / `n` / `N` | n | Scroll / search, keeping the cursor centered |

## Files & search

| Key | Action |
|---|---|
| `<leader>e` | Toggle file tree (neo-tree, left) |
| `<leader>ff` | Find files |
| `<C-p>` | Git files |
| `<leader>fg` | Live grep |
| `<leader>fb` | Buffers |
| `<leader>fT` | All telescope pickers |
| `<leader>ft` | Find TODO comments |
| `<leader>ha` | Harpoon: add file |
| `<leader>hh` | Harpoon: menu |
| `s` / `S` | Flash jump / flash treesitter (n, x, o) |
| `<leader>a` | Symbol outline (aerial) |

## LSP (set when a server attaches)

| Key | Action |
|---|---|
| `gd` / `<F12>` | Go to definition |
| `gr` / `<F11>` | References |
| `K` | Hover |
| `<leader>ca` | Code action |
| `<leader>cr` | Rename symbol |
| `<leader>cf` | Format buffer (also formats on save) |
| `<leader>d` | Line diagnostics (float) |
| `]d` / `[d` | Next / previous diagnostic (opens float) |
| `]t` / `[t` | Next / previous TODO |

## Text objects (treesitter, in operator/visual mode)

`af`/`if` function, `ac`/`ic` class, `aa`/`ia` argument, `ai`/`ii` conditional, `al`/`il` loop. Example: `daf` deletes a function, `cia` changes an argument.

## Diagnostics

| Key | Action |
|---|---|
| `<leader>t` | Diagnostics (Trouble) |
| `<leader>xX` | Buffer diagnostics |
| `<leader>cs` | Symbols |
| `<leader>cl` | LSP definitions / references |
| `<leader>xL` / `<leader>xQ` | Location list / quickfix list |

## Git

| Key | Action |
|---|---|
| `<leader>gg` | Neogit |
| `<leader>gd` | Diff view |
| `<leader>gh` | History of current file |
| `]c` / `[c` | Next / previous hunk |
| `<leader>gs` | Stage / unstage hunk (works on a visual selection) |
| `<leader>gr` | Reset hunk (works on a visual selection) |
| `<leader>gp` | Preview hunk |
| `<leader>gb` | Blame line |
| `<leader>gB` | Toggle inline blame |

## Claude Code

| Key | Action |
|---|---|
| `<leader>ct` | Toggle Claude Code |
| `<leader>cC` | Continue last conversation |
| `<leader>cv` | Verbose mode |
| `<C-,>` | Toggle from terminal mode |

## Sessions

| Key | Action |
|---|---|
| `<leader>qs` | Restore session for this directory |
| `<leader>ql` | Restore last session |

## Completion (blink.cmp, insert mode)

| Key | Action |
|---|---|
| `<C-j>` / `<C-k>` | Next / previous item |
| `<Tab>` | Accept, or jump to next snippet field |
| `<S-Tab>` | Previous snippet field |
| `<C-Space>` | Open menu / toggle docs |
| `<C-e>` | Close menu |
| `<C-b>` / `<C-f>` | Scroll docs up / down |

## Setup notes

- Clipboard needs `wl-clipboard` (Wayland) or `xclip` (X11).
- Formatters, linters and the tree-sitter CLI are installed through mason on first start (`:Mason`).
- Lua editing gets `vim.*` types and completion through lazydev; HTML/JSX tags auto-close and rename together (ts-autotag).
- Plugins come from GitHub over HTTPS. Run `:Lazy sync` after cloning.
