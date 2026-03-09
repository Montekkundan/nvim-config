# nvim-config

Personal Neovim configuration with `lazy.nvim`.

## Requirements

- `nvim` >= 0.9
- `git`
- `rg`
- `fd`
- `node` + `npm`
- `go` + `gopls`
- `ruby` + `ruby-lsp`

## First-time bootstrap

Open Neovim and run:

```vim
:NvimBootstrap
```

This runs plugin sync, Mason updates, and Treesitter updates.

## Run isolated test environment

Use a local isolated Neovim environment under `.nvim-test/`:

```bash
./scripts/test-config.sh
```

Open a specific project in isolated mode:

```bash
./scripts/test-config.sh /path/to/project
```

## Doctor checks

Inside Neovim:

```vim
:NvimDoctor
```

From terminal (headless):

```bash
./scripts/doctor.sh
```

## Default keymaps added

- `<leader>f` format buffer
- `<leader>ll` run lint
- `<leader>xx` toggle diagnostics (Trouble)
- `<leader>xw` buffer diagnostics
- `<leader>xq` quickfix diagnostics
- `<leader>xl` location list diagnostics
- `<leader>xr` LSP references in Trouble
- `<leader>td` show TODO/FIXME in Trouble
- `<leader>tt` show TODO/FIXME in Telescope
- `<leader>gd` open Diffview
- `<leader>gD` close Diffview
- `<leader>gg` open Neogit
- `<leader>qs` save session
- `<leader>qr` restore session

## Optional Elixir LS path

To use a custom Elixir language server script, set:

```bash
export ELIXIR_LS_PATH="/absolute/path/to/language_server.sh"
```

If `ELIXIR_LS_PATH` is not set, config falls back to `elixir-ls` on PATH.

## Repository hygiene

- `.nvim-test/` is gitignored.
- `.editorconfig` and `.stylua.toml` are included for consistent formatting.
- GitHub Actions smoke test runs `./scripts/test-config.sh --headless '+qall'`.
