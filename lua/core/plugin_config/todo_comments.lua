local ok, todo_comments = pcall(require, "todo-comments")
if not ok then
  return
end

todo_comments.setup({})

vim.keymap.set("n", "<leader>td", "<cmd>TodoTrouble<cr>", { desc = "Todo (Trouble)" })
vim.keymap.set("n", "<leader>tt", "<cmd>TodoTelescope<cr>", { desc = "Todo (Telescope)" })
