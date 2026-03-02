local ok, lint = pcall(require, "lint")
if not ok then
  return
end

lint.linters_by_ft = {
  lua = { "luacheck" },
  javascript = { "eslint_d" },
  javascriptreact = { "eslint_d" },
  typescript = { "eslint_d" },
  typescriptreact = { "eslint_d" },
  go = { "golangcilint" },
  ruby = { "rubocop" },
}

local lint_augroup = vim.api.nvim_create_augroup("UserLintConfig", { clear = true })
vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
  group = lint_augroup,
  callback = function()
    lint.try_lint()
  end,
})

vim.keymap.set("n", "<leader>ll", function()
  lint.try_lint()
end, { desc = "Run lint" })
