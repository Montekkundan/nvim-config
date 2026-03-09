local ok, which_key = pcall(require, "which-key")
if not ok then
  return
end

which_key.setup({
  delay = 300,
})

which_key.add({
  { "<leader>f", desc = "Format" },
  { "<leader>l", desc = "Lint" },
  { "<leader>x", desc = "Diagnostics" },
})
