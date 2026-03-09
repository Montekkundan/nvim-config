require('telescope').setup({ file_ignore_patterns = { "node%_modules/.*" } })
pcall(require('telescope').load_extension, 'fzf')
local builtin = require('telescope.builtin')

vim.keymap.set('n', '<c-p>', function()
  builtin.find_files({
    layout_config = {
      preview_width = 0.5,
    },
  })
end, {})
vim.keymap.set('n', '<Space><Space>', builtin.oldfiles, {})
vim.keymap.set('n', '<Space>fg', builtin.live_grep, {})
vim.keymap.set('n', '<Space>fh', builtin.help_tags, {})
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = "Find files" })
vim.keymap.set('n', '<space>fj', require('telescope.builtin').jumplist, { desc = 'jump list' })
vim.keymap.set('n', '<leader>fc', require('telescope.builtin').current_buffer_fuzzy_find, { desc = 'find in current file' })
