local M = {}

local setup_done = false

function M.setup()
  if setup_done then
    return
  end

  local ok, lspconfig = pcall(require, "lspconfig")
  if not ok then
    return
  end

  local configs = require("lspconfig.configs")
  local gxc_config = require("gxc")

  -- Register gxc LSP if not already registered
  if not configs.gxc then
    configs.gxc = {
      default_config = {
        cmd = gxc_config.config.lsp_cmd,
        filetypes = { "gxc" },
        root_dir = lspconfig.util.root_pattern("galaxy.config.toml", "galaxy.config.json", ".git"),
        single_file_support = true,
        settings = {},
      },
    }
  end

  -- Setup LSP
  lspconfig.gxc.setup({})

  setup_done = true
end

return M
