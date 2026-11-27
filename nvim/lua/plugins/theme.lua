-- Tema: Tokyo Night (variante "moon") + colores semánticos personalizados.
-- Cada categoría de código tiene un color/estilo propio e inconfundible:
--
--   variable local ........ blanco suave            const total = ...
--   PARÁMETRO ............. naranja + itálica       function f(usuario)
--   propiedad / campo ..... verde agua (teal)       user.nombre
--   FUNCIÓN ............... azul + negrita          calcular()
--   método ................ celeste + negrita       arr.map()
--   tipo / clase / interf.  amarillo                User, Promise<T>
--   constante / enum ...... rojo-rosado + negrita   MAX_SIZE, Color.Red
--   palabra clave ......... violeta + itálica       if, return, const
--   string ................ verde                   "hola"
--   número / booleano ..... naranja claro           42, true
--   builtin (this, console) magenta                 this, console
--   módulo / namespace .... celeste claro           React, fs
--
-- Ver la leyenda en vivo: <Espacio>uC  o  :ColorLegend
return {
  "folke/tokyonight.nvim",
  lazy = false,
  priority = 1000,
  opts = {
    style = "moon",
    -- Transparente: nvim usa el fondo de kitty (negro + opacidad), sin "recuadro" propio
    transparent = true,
    styles = {
      sidebars = "transparent",
      floats = "transparent",
      comments = { italic = true },
      keywords = { italic = true },
      functions = { bold = true },
      variables = {},
    },
    on_highlights = function(hl, c)
      local C = {
        variable  = "#c8d3f5",
        param     = "#ff966c",
        property  = "#4fd6be",
        func      = "#82aaff",
        method    = "#65bcff",
        type      = "#ffc777",
        constant  = "#ff757f",
        keyword   = "#c099ff",
        string    = "#c3e88d",
        number    = "#ffb86c",
        builtin   = "#fca7ea",
        namespace = "#89ddff",
      }
      local set = function(groups, spec)
        for _, g in ipairs(groups) do hl[g] = spec end
      end

      -- Variables
      set({ "@variable", "@lsp.type.variable" }, { fg = C.variable })
      set({ "@variable.builtin", "@lsp.typemod.variable.defaultLibrary" }, { fg = C.builtin, italic = true })
      -- Parámetros
      set({ "@variable.parameter", "@lsp.type.parameter", "@variable.parameter.builtin" },
        { fg = C.param, italic = true })
      -- Propiedades / campos / atributos JSX
      set({ "@variable.member", "@property", "@lsp.type.property", "@field", "@lsp.type.enumMember" },
        { fg = C.property })
      set({ "@tag.attribute" }, { fg = C.property, italic = true })
      -- Funciones y métodos
      set({ "@function", "@function.call", "@lsp.type.function" }, { fg = C.func, bold = true })
      set({ "@function.method", "@function.method.call", "@lsp.type.method" }, { fg = C.method, bold = true })
      set({ "@function.builtin", "@lsp.typemod.function.defaultLibrary" }, { fg = C.builtin, bold = true })
      set({ "@constructor", "@lsp.type.decorator" }, { fg = C.type, bold = true })
      -- Tipos / clases / interfaces
      set({ "@type", "@type.definition", "@lsp.type.type", "@lsp.type.class", "@lsp.type.interface",
        "@lsp.type.struct", "@lsp.type.typeParameter", "@lsp.type.enum" }, { fg = C.type })
      set({ "@type.builtin" }, { fg = C.type, italic = true })
      -- Constantes
      set({ "@constant", "@lsp.typemod.variable.readonly", "@lsp.mod.readonly" }, { fg = C.constant, bold = true })
      set({ "@constant.builtin" }, { fg = C.number, bold = true })
      -- Namespaces / módulos
      set({ "@module", "@lsp.type.namespace" }, { fg = C.namespace })
      -- Keywords, strings, números
      set({ "@keyword", "@keyword.function", "@keyword.return", "@keyword.conditional",
        "@keyword.repeat", "@keyword.import", "@keyword.exception", "@keyword.operator" },
        { fg = C.keyword, italic = true })
      set({ "@string" }, { fg = C.string })
      set({ "@number", "@number.float", "@boolean" }, { fg = C.number })
      -- Componentes JSX/TSX (<Button />) como tipos
      set({ "@tag" }, { fg = C.keyword })
      set({ "@tag.builtin" }, { fg = C.keyword })

      -- La palabra bajo el cursor se resalta en todo el archivo (como VSCode)
      hl.LspReferenceText  = { bg = c.bg_highlight }
      hl.LspReferenceRead  = { bg = c.bg_highlight }
      hl.LspReferenceWrite = { bg = c.bg_highlight, underline = true }

      -- Integración con kitty: que nada pinte un fondo sólido
      for _, g in ipairs({ "StatusLine", "StatusLineNC", "TabLineFill", "WinBar", "WinBarNC",
        "SignColumn", "FoldColumn", "EndOfBuffer", "NormalFloat", "FloatBorder", "FloatTitle",
        "SnacksNormal", "SnacksDashboardNormal", "TreesitterContext", "TreesitterContextLineNumber" }) do
        local base = hl[g]
        if type(base) == "string" then base = hl[base] end   -- grupo enlazado a otro
        if type(base) ~= "table" then base = {} end
        hl[g] = vim.tbl_extend("force", base, { bg = "NONE" })
      end
      hl.TreesitterContextBottom = { underline = true, sp = c.fg_gutter }
      hl.CursorLine = { bg = "#1a1a24" }
      hl.WinSeparator = { fg = c.fg_gutter }
      hl.Pmenu = { bg = "#14141c" }   -- menú de autocompletado: fondo leve para que se lea

      -- Exponer la paleta para :ColorLegend
      vim.g.semantic_palette = C
    end,
  },
  config = function(_, opts)
    require("tokyonight").setup(opts)
    vim.cmd.colorscheme("tokyonight")
  end,
}
