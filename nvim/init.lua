-- ============================================================================
--  Neovim para usuarios de VSCode / Cursor
--  Estructura:
--    lua/config/options.lua   -> opciones del editor (como settings.json)
--    lua/config/keymaps.lua   -> atajos de teclado (como keybindings.json)
--    lua/config/lazy.lua      -> gestor de plugins (como el panel de Extensiones)
--    lua/plugins/*.lua        -> cada "extensión" en su archivo
--  Ayuda rápida dentro de nvim:  <Espacio>?  o  :Cheatsheet
-- ============================================================================
vim.g.mapleader = " "       -- La tecla "líder" es ESPACIO (la usás para casi todo)
vim.g.maplocalleader = " "

require("config.options")
require("config.keymaps")
require("config.lazy")
require("config.extras")
