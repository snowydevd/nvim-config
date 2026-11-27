local o = vim.opt

o.number = true            -- números de línea
o.relativenumber = true    -- números relativos: ayudan a aprender saltos tipo "5j"
o.mouse = "a"              -- el mouse funciona (clic, scroll, seleccionar)
o.clipboard = "unnamedplus" -- copiar/pegar usa el portapapeles del sistema
o.termguicolors = true
o.signcolumn = "yes"       -- columna fija para errores/git (evita saltos)
o.cursorline = true
o.scrolloff = 8            -- deja 8 líneas de margen al hacer scroll
o.wrap = false

-- Indentación (2 espacios, como Prettier por defecto)
o.expandtab = true
o.shiftwidth = 2
o.tabstop = 2
o.smartindent = true

-- Búsqueda
o.ignorecase = true
o.smartcase = true         -- si escribís una mayúscula, distingue mayúsculas

-- Selección estilo VSCode: Shift+flechas/Home/End seleccionan (también desde modo insert),
-- escribir reemplaza la selección y una flecha sin Shift la cancela.
o.keymodel = "startsel,stopsel"
o.selectmode = "key"
o.selection = "exclusive"   -- la selección no incluye el carácter bajo el cursor (como VSCode)

-- Ventanas
o.splitright = true
o.splitbelow = true

-- Archivos
o.undofile = true          -- el "deshacer" sobrevive aunque cierres el archivo
o.swapfile = false
o.autoread = true          -- recarga si el archivo cambió afuera (ej: Claude/Cursor)

o.updatetime = 250
o.timeoutlen = 400         -- tiempo para que aparezca la ayuda de which-key
o.confirm = true           -- pregunta antes de cerrar con cambios sin guardar
o.showmode = false         -- el modo ya se ve en la barra inferior
o.laststatus = 3           -- una sola barra de estado (como VSCode)
o.splitkeep = "screen"
o.fillchars = { eob = " " }

vim.diagnostic.config({
  virtual_text = { prefix = "●" },  -- errores al final de la línea (estilo Error Lens)
  severity_sort = true,
  float = { border = "rounded" },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = " ",
      [vim.diagnostic.severity.WARN] = " ",
      [vim.diagnostic.severity.INFO] = " ",
      [vim.diagnostic.severity.HINT] = "󰌵 ",
    },
  },
})
