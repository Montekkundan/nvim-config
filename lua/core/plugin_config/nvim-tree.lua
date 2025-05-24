require("nvim-tree").setup({
  sort_by = "case_sensitive",
  view = {
    width = 30,
  },
  renderer = {
    group_empty = true,
    icons = {
      glyphs = {
        git = {
          ignored = "", -- set to "" to remove the star
        },
      },
    },
  },
  filters = {
    dotfiles = true,
  },
})

vim.keymap.set('n', '\\', ':NvimTreeFindFile<CR>')
vim.keymap.set('n', '<leader>t', ':NvimTreeFindFileToggle<CR>')
vim.api.nvim_set_hl(0, "NvimTreeGitIgnored", {})
