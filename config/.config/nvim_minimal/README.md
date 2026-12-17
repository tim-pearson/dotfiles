# nvim_minimal

A slimmed-down, C++-focused Neovim config for a restricted work machine.
No AI plugins, no Mason, no LazyVim distro. Language servers and tools come from the system.

## Using it

```bash
# side by side with the main config (data goes to ~/.local/share/nvim_minimal)
NVIM_APPNAME=nvim_minimal nvim
# or put it at ~/.config/nvim on the work machine
```

To check the setup on the work machine, run `:checkhealth`. Then `:Lazy` shows the plugin status.

## What's in it (19 plugins)

| Area | Plugins |
|---|---|
| Plugin manager | lazy.nvim |
| LSP | nvim-lspconfig (default configs only), clangd_extensions.nvim |
| Completion / snippets | blink.cmp (pure-Lua matcher), LuaSnip, friendly-snippets, `snippets/cpp.lua` |
| Syntax | nvim-treesitter (`main` on nvim >= 0.12 with tree-sitter CLI, else `master`) |
| Pickers / UI | snacks.nvim (picker, notifier, terminal, words), which-key, lualine, trouble, mini.nvim (icons, ai, pairs) |
| Files / search | oil.nvim, nvim-spectre (+ plenary) |
| Git | gitsigns, diffview, git-conflict |
| Theme | black-metal |

Plus your `lua/build.lua` (`<leader>b`, `:Build`, `:BuildStop`, `:BuildQuickfix`) and `treesitter_utils`.

Removed: codecompanion, llm.nvim, iron, mdmath, markdown-preview, render-markdown, latex-eval,
kitty-scrollback, flatten, fff, fzf-lua, telescope, git-worktree, toggleterm (cluster ssh terms), output-panel,
nvim-lint/pylint, conform/black, pyright/jedi, mason, vim-commentary (built-in `gc` now does it).

## Keybindings kept

All of your custom maps, plus the LazyVim defaults you relied on:

- **Yours:** `<leader>ff` `fF` `fr` `fq` `fc` `ft` `fa` `fk` `fw` `fm` `fo`, `<leader>,` `<leader>:`,
  `<leader>e` (oil), `<leader>w` (spectre), `<leader>r` (rename), `<C-k>` (diagnostic float),
  `<leader>cf` `cF` `df` `cc` (treesitter helpers), `<A-t>`, `<leader>b` (build), `<leader>/` (comment),
  `qq`/`zz` (visual), `<M-l>`/`<M-h>` (luasnip), `<leader>S`, `<leader><Tab>` (switch header),
  `<leader>dm`/`dq` (diffview), `<leader>gd` `gD` `gs` `gS` `gi` `gI` `gp` `gP`, `<M-i>` (float terminal), blink `<CR>`/`<C-y>`.
- **LazyVim defaults:** `gd` `gr` `gI` `gy` `gD` `K` `gK`, `<leader>ca` `cr` `cd` `cl` `ss` `sS`, `]]`/`[[`,
  `]d` `[d` `]e` `[e` `]w` `[w` `]q` `[q` `]h` `[h`, `<leader>gh*` hunks, `<leader>gg` `gb` `gB` `gl` `gf`,
  `<leader><space>` `sg` `sG` `sw` `sk` `sh` `sd` `sD` `sR` `fb` `fg`, `<leader>xx` `xX` `xl` `xq` `xL` `xQ` `cs`,
  `<leader>u*` toggles (`uf` autoformat), `<S-h>`/`<S-l>`, `<leader>bd` `bb` `bo`, `<C-h/j/l>`, `<A-j>`/`<A-k>`,
  `<C-s>`, `<leader>-` `<leader>|`, `<leader>qq`, `<leader>l`, `<c-/>`.

Changes: `<leader>ff` is the snacks picker now (was fzf-lua). `<leader>gw`/`gW` (git-worktree), the iron `<leader>s*` REPL maps,
`<M-o>`/`<M-p>`/`<M-u>` (cluster ssh terminals) and the markdown/latex/AI maps are gone.
Format-on-save goes through clangd (uses `.clang-format`). Toggle it with `<leader>uf`, or set
`vim.g.autoformat = false` in `lua/config/options.lua`.

---

## Work machine checklist

Check each item with the command shown (`module avail <name>` / `module spider <name>` if the machine uses
environment modules). If it isn't there, the right-hand column says how to get it without root.

### Required

| Tool | Version | Check | If missing |
|---|---|---|---|
| **neovim** | **>= 0.11** (0.12 for treesitter `main`) | `nvim --version` | Prebuilt tarball `nvim-linux-x86_64.tar.gz` from GitHub releases, unpack into `~/.local` (no build needed). The AppImage needs FUSE. Build from source: cmake, make, gcc, gettext, curl |
| **git** | >= 2.19 (partial clone) | `git --version` | Usually present. lazy.nvim clones every plugin with it |
| **clangd** | >= 15 (17+ recommended) | `clangd --version` | Often in an `llvm`/`clang` module. Else use the standalone clangd release zip from github.com/clangd/clangd/releases (no build), or `pip install --user clangd`. A full LLVM build is very slow, so avoid it |
| **C compiler** (gcc/cc) | any | `cc --version` | Needed to compile treesitter parsers (c, cpp, ...) |
| **ripgrep** (`rg`) | any | `rg --version` | Static musl binary from GitHub releases, or `cargo install ripgrep`. Used by grep pickers, spectre and `:grep` |
| **curl** + **tar** | any | `curl --version` | Used by treesitter to download parser sources |
| **make** | any | `make --version` | Your `<leader>b` build runs `make -j8 -C build` |
| **sed** | GNU | `sed --version` | Spectre uses it for replacements |

### Your projects (so clangd understands them)

| Item | Why |
|---|---|
| `build/compile_commands.json` | clangd is started with `--compile-commands-dir=build`. CMake: `-DCMAKE_EXPORT_COMPILE_COMMANDS=ON`. Make-based: `bear -- make` (bear may need building) |
| `.clang-format` in the repo | Format-on-save uses it. Without one, clangd falls back to LLVM style. Disable autoformat if the team doesn't use clang-format |
| `.clangd` (optional) | Extra flags or include paths per project |

### Optional (features degrade gracefully without them)

| Tool | Used by | Check | If missing |
|---|---|---|---|
| **tree-sitter CLI** >= 0.26.1 | nvim-treesitter `main` branch (only with nvim 0.12+) | `tree-sitter --version` | Prebuilt binary from GitHub releases or `cargo install tree-sitter-cli`. **Not** npm. Without it, the config uses the `master` branch automatically |
| **fd** | faster file picker | `fd --version` | Falls back to `rg --files`/`find`. Static binary from GitHub releases |
| **lazygit** | `<leader>gg` | `lazygit --version` | Single Go binary from GitHub releases |
| **gh** | `<leader>gi/gI/gp/gP` | `gh --version` | Skip on a work PC |
| **Nerd Font** in the terminal | icons in oil, lualine, picker, clangd AST | — | Icons show as boxes. Everything still works |
| **xclip / xsel / wl-clipboard** | `clipboard=unnamedplus`, `<leader>cf` / `<leader>cF` copy to `+` | `:checkhealth vim.provider` | Copies stay in nvim's registers only |
| **zsh** | terminal shell | `zsh --version` | Falls back to `$SHELL` automatically |
| **jsregexp** (LuaSnip) | regex snippet transforms | — | Uncomment `build = "make install_jsregexp"` in `completion.lua`. Your cpp snippets don't need it |

### GitHub over SSH (default)

The work PC reaches GitHub over SSH only, so lazy.nvim, every plugin and the treesitter parsers
are cloned from `git@github.com:...`. `ssh -T git@github.com` must work without prompting:
github.com must already be in `known_hosts`, and the key needs no passphrase or must be loaded in `ssh-agent`.
Git runs with `BatchMode=yes`, so a prompt makes it fail instead of hanging.
To use HTTPS instead (e.g. at home), start nvim with `NVIM_GIT_HTTPS=1`.

If a previous attempt left half-finished clones (`*.cloning` in `~/.local/share/<appname>/lazy/`),
delete those entries and restart nvim.

### No network to GitHub on the work machine?

lazy.nvim, every plugin and the treesitter parsers are fetched from GitHub. If the work PC can't reach it:

1. On a machine with access, run `NVIM_APPNAME=nvim_minimal nvim --headless "+Lazy! sync" "+TSUpdateSync" +qa`
   **with the same Neovim version and CPU architecture as the work machine.**
2. Copy `~/.local/share/nvim_minimal/` (plugins under `lazy/`, compiled parsers) and this config dir across.
3. The compiled parsers (`*.so`) need a compatible glibc. If they fail to load, run `:TSInstall! c cpp` on the work machine (needs a C compiler and curl, or put the parser source in place yourself).

blink.cmp is set to the pure-Lua fuzzy matcher, so it doesn't download a Rust binary or need `cargo`.
The lazy update checker is off, so nothing phones home on startup.
