-- lazy.nvim: el "marketplace de extensiones". Abrilo con :Lazy  (o <Espacio>L)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git", lazypath })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = { { import = "plugins" } },
  install = { colorscheme = { "tokyonight" } },
  checker = { enabled = true, notify = false },   -- busca actualizaciones en silencio
  change_detection = { notify = false },
  ui = { border = "rounded" },
})

vim.keymap.set("n", "<leader>L", "<cmd>Lazy<cr>", { desc = "Plugins (Lazy)" })
