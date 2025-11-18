-- Auto-setup for GXC language support
-- This file is loaded automatically by Neovim

if vim.g.loaded_gxc then
  return
end
vim.g.loaded_gxc = 1

-- Auto-setup LSP when nvim-lspconfig is available
vim.api.nvim_create_autocmd("FileType", {
  pattern = "gxc",
  callback = function()
    local ok, lspconfig = pcall(require, "lspconfig")
    if ok then
      require("gxc.lsp").setup()
    end
  end,
})
