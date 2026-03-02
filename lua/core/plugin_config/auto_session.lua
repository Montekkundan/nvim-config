local ok, auto_session = pcall(require, "auto-session")
if not ok then
  return
end

auto_session.setup({
  auto_restore_enabled = false,
  auto_session_suppress_dirs = { "~/", "~/Downloads", "/" },
})

vim.keymap.set("n", "<leader>qs", "<cmd>SessionSave<cr>", { desc = "Save session" })
vim.keymap.set("n", "<leader>qr", "<cmd>SessionRestore<cr>", { desc = "Restore session" })
