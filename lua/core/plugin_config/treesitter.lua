require('nvim-treesitter.configs').setup {
  -- Keep startup deterministic; install/update parsers via :NvimBootstrap.
  ensure_installed = {},
  sync_install = false,

  -- Never install parsers during buffer open.
  auto_install = false,

  highlight = {
    enable = true,
  },
  indent = {
    enable = true,
  },
}
