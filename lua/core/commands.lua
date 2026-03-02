local M = {}

local function check_executable(name)
  return vim.fn.executable(name) == 1
end

local function safe_cmd(cmd)
  local ok, err = pcall(vim.cmd, cmd)
  if not ok then
    vim.notify(string.format("Command failed: %s (%s)", cmd, err), vim.log.levels.WARN)
  end
end

vim.api.nvim_create_user_command("NvimBootstrap", function()
  local treesitter_parsers = { "c", "lua", "rust", "vim", "html", "go", "ruby" }

  safe_cmd("Lazy sync")
  safe_cmd("MasonUpdate")
  safe_cmd("TSInstallSync " .. table.concat(treesitter_parsers, " "))
  safe_cmd("TSUpdate")
end, {
  desc = "Sync plugins + Mason + Treesitter parsers",
})

vim.api.nvim_create_user_command("NvimDoctor", function()
  local required = {
    "git",
    "rg",
    "fd",
    "go",
    "gopls",
    "ruby",
    "ruby-lsp",
    "node",
    "npm",
  }

  local missing = {}
  for _, bin in ipairs(required) do
    if not check_executable(bin) then
      table.insert(missing, bin)
    end
  end

  if #missing == 0 then
    vim.notify("NvimDoctor: all required executables are available", vim.log.levels.INFO)
  else
    vim.notify("NvimDoctor missing: " .. table.concat(missing, ", "), vim.log.levels.WARN)
  end

  safe_cmd("checkhealth")
end, {
  desc = "Run Neovim health checks and dependency checks",
})

return M
