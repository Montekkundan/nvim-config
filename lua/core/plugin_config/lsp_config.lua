local ok_mason, mason = pcall(require, "mason")
if ok_mason then
  mason.setup()
end

local ok_mason_lsp, mason_lspconfig = pcall(require, "mason-lspconfig")
if ok_mason_lsp then
  mason_lspconfig.setup({
    ensure_installed = {
      "lua_ls", "jdtls", "clangd", "pyright", "ts_ls", "tailwindcss",
      "cssls", "html", "jsonls", "gopls", "elixirls", "ruby_lsp"
    }
  })
end

local ok_lspconfig, lspconfig = pcall(require, "lspconfig")
if not ok_lspconfig then
  return
end

local ok_cmp, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
if ok_cmp then
  lspconfig.util.default_config.capabilities = vim.tbl_deep_extend(
    "force",
    lspconfig.util.default_config.capabilities,
    cmp_nvim_lsp.default_capabilities()
  )
end

local function setup_if_cmd(server, cmd, opts)
  if vim.fn.executable(cmd) == 1 then
    lspconfig[server].setup(opts or {})
  end
end

lspconfig.lua_ls.setup {
  settings = {
    Lua = {
      diagnostics = { globals = { "vim" } },
      workspace = {
        library = {
          [vim.fn.expand "$VIMRUNTIME/lua"] = true,
          [vim.fn.stdpath "config" .. "/lua"] = true,
        },
      },
    },
  }
}

setup_if_cmd("jdtls", "jdtls")
setup_if_cmd("clangd", "clangd")
setup_if_cmd("pyright", "pyright-langserver")
setup_if_cmd("ts_ls", "typescript-language-server")
setup_if_cmd("tailwindcss", "tailwindcss-language-server")
setup_if_cmd("cssls", "vscode-css-language-server")
setup_if_cmd("html", "vscode-html-language-server")
setup_if_cmd("jsonls", "vscode-json-language-server")
setup_if_cmd("gopls", "gopls")
setup_if_cmd("ruby_lsp", "ruby-lsp")

local elixirls_settings = {
  settings = {
    elixirLS = {
      dialyzerEnabled = false,
      fetchDeps = false
    }
  }
}

local elixirls_cmd = vim.env.ELIXIR_LS_PATH
if elixirls_cmd and vim.fn.filereadable(elixirls_cmd) == 1 then
  lspconfig.elixirls.setup(vim.tbl_deep_extend("force", elixirls_settings, {
    cmd = { elixirls_cmd },
  }))
else
  setup_if_cmd("elixirls", "elixir-ls", elixirls_settings)
end

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspConfig", {}),
  callback = function(ev)
    vim.bo[ev.buf].omnifunc = "v:lua.vim.lsp.omnifunc"
    local opts = { buffer = ev.buf }

    vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
    vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
    vim.keymap.set("n", "<space>wa", vim.lsp.buf.add_workspace_folder, opts)
    vim.keymap.set("n", "<space>wr", vim.lsp.buf.remove_workspace_folder, opts)
    vim.keymap.set("n", "<space>wl", function()
      print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
    end, opts)
    vim.keymap.set("n", "<space>d", vim.lsp.buf.type_definition, opts)
    vim.keymap.set("n", "<space>rn", vim.lsp.buf.rename, opts)
    vim.keymap.set({ "n", "v" }, "<space>ca", vim.lsp.buf.code_action, opts)
    vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
    vim.keymap.set("n", "<space>f", function()
      vim.lsp.buf.format { async = true }
    end, opts)
  end,
})
