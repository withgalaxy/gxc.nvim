local M = {}

-- Default configuration
M.config = {
  -- LSP command (can be overridden if galaxy is not in PATH)
  lsp_cmd = { "galaxy", "lsp-server", "--stdio" },
  
  -- Auto-start LSP on .gxc files
  auto_start_lsp = true,
  
  -- Enable keybindings for navigation
  keybindings = {
    enabled = true,
    frontmatter = "<leader>gf",
    template = "<leader>gt",
    script = "<leader>gs",
    style = "<leader>gy",
  },
  
  -- Filetype settings
  settings = {
    tabstop = 2,
    shiftwidth = 2,
    expandtab = true,
    commentstring = "// %s",
  },
}

-- Setup function for user configuration
function M.setup(opts)
  M.config = vim.tbl_deep_extend("force", M.config, opts or {})
  
  if M.config.auto_start_lsp then
    require("gxc.lsp").setup()
  end
end

return M
