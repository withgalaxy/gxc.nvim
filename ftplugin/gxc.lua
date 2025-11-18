-- Filetype-specific settings for .gxc files
local gxc = require("gxc")
local config = gxc.config

-- Apply settings from config
vim.bo.tabstop = config.settings.tabstop
vim.bo.shiftwidth = config.settings.shiftwidth
vim.bo.expandtab = config.settings.expandtab
vim.bo.smartindent = true
vim.bo.commentstring = config.settings.commentstring
vim.bo.fileencoding = "utf-8"

-- Folding
vim.wo.foldmethod = "syntax"
vim.wo.foldlevel = 99

-- Setup keybindings if enabled
if config.keybindings.enabled then
  local opts = { buffer = true, silent = true }

  vim.keymap.set("n", config.keybindings.frontmatter, "/^---$<CR>:noh<CR>",
    vim.tbl_extend("force", opts, { desc = "[G]alaxy jump to [F]rontmatter" }))

  vim.keymap.set("n", config.keybindings.template, "/^---$<CR>n:noh<CR>",
    vim.tbl_extend("force", opts, { desc = "[G]alaxy jump to [T]emplate" }))

  vim.keymap.set("n", config.keybindings.script, "/<script<CR>:noh<CR>",
    vim.tbl_extend("force", opts, { desc = "[G]alaxy jump to [S]cript" }))

  vim.keymap.set("n", config.keybindings.style, "/<style<CR>:noh<CR>",
    vim.tbl_extend("force", opts, { desc = "[G]alaxy jump to st[Y]le" }))
end
