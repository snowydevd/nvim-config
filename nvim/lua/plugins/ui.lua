return {
  -- Íconos de archivos (necesita Nerd Font: ya tenés MesloLGS Nerd Font)
  { "nvim-tree/nvim-web-devicons", lazy = true },

  -- which-key: al apretar <Espacio> (y esperar) muestra TODOS los atajos disponibles.
  -- Es tu "paleta de comandos" mientras aprendés.
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "modern",
      delay = 300,
      spec = {
        { "<leader>f", group = "Buscar (archivos, texto...)" },
        { "<leader>c", group = "Código (LSP)" },
        { "<leader>g", group = "Git" },
        { "<leader>b", group = "Pestañas/buffers" },
        { "<leader>w", group = "Ventanas" },
        { "<leader>x", group = "Problemas" },
        { "<leader>u", group = "Interfaz / toggles" },
        { "<leader>q", group = "Salir" },
        { "<leader>r", group = "Rust" },
        { "<leader>d", group = "Debug" },
        { "g", group = "Ir a (goto)" },
      },
    },
    keys = {
      { "<leader>?", function() require("which-key").show({ global = true }) end, desc = "Mostrar TODOS los atajos" },
    },
  },

  -- Pestañas arriba, como VSCode
  {
    "akinsho/bufferline.nvim",
    event = "VeryLazy",
    opts = {
      options = {
        diagnostics = "nvim_lsp",
        always_show_bufferline = true,
        close_command = function(n) Snacks.bufdelete(n) end,
        offsets = { { filetype = "snacks_layout_box", text = "Explorador", highlight = "Directory" } },
        separator_style = "thin",
      },
      -- Pestañas transparentes (integradas con kitty)
      highlights = function()
        local groups = { "fill", "background", "buffer_visible", "separator", "separator_visible",
          "close_button", "close_button_visible", "modified", "modified_visible", "duplicate",
          "duplicate_visible", "diagnostic", "diagnostic_visible", "error", "warning", "info", "hint",
          "error_diagnostic", "warning_diagnostic", "info_diagnostic", "hint_diagnostic",
          "tab", "tab_close", "trunc_marker", "offset_separator" }
        local h = {}
        for _, g in ipairs(groups) do h[g] = { bg = "NONE" } end
        return h
      end,
    },
    keys = {
      { "<leader>bp", "<cmd>BufferLineTogglePin<cr>", desc = "Fijar pestaña" },
      { "<leader>bo", "<cmd>BufferLineCloseOthers<cr>", desc = "Cerrar las otras pestañas" },
      { "<leader>bb", "<cmd>BufferLinePick<cr>", desc = "Elegir pestaña" },
    },
  },

  -- Barra de estado inferior
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = {
      options = {
        -- tema tokyonight pero con el centro de la barra transparente
        theme = (function()
          local t = vim.deepcopy(require("lualine.themes.tokyonight"))
          for _, mode in pairs(t) do
            if mode.c then mode.c.bg = "NONE" end
          end
          return t
        end)(),
        globalstatus = true, section_separators = "", component_separators = "│",
      },
      sections = {
        lualine_c = { { "filename", path = 1 } },
        lualine_x = { "diagnostics", "filetype" },
      },
    },
  },

  -- snacks.nvim: explorador de archivos, buscador (Ctrl+P), terminal, lazygit, dashboard...
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      dashboard = {
        enabled = true,
        preset = {
          keys = {
            { icon = " ", key = "f", desc = "Buscar archivo   (Ctrl+P)", action = ":lua Snacks.picker.files()" },
            { icon = " ", key = "g", desc = "Buscar texto     (Espacio f g)", action = ":lua Snacks.picker.grep()" },
            { icon = " ", key = "r", desc = "Archivos recientes", action = ":lua Snacks.picker.recent()" },
            { icon = " ", key = "e", desc = "Explorador       (Ctrl+B)", action = ":lua Snacks.explorer()" },
            { icon = "󰋗 ", key = "?", desc = "Cheatsheet       (Espacio ?)", action = ":Cheatsheet" },
            { icon = "󰒲 ", key = "L", desc = "Plugins", action = ":Lazy" },
            { icon = " ", key = "q", desc = "Salir", action = ":qa" },
          },
        },
        sections = { { section = "header" }, { section = "keys", gap = 1, padding = 1 } },
      },
      explorer = { enabled = true, replace_netrw = true },
      picker = {
        enabled = true,
        sources = { explorer = { hidden = true }, files = { hidden = true } },
      },
      indent = { enabled = true },       -- guías de indentación
      notifier = { enabled = true },
      input = { enabled = true },
      words = { enabled = true },         -- resalta usos de la palabra bajo el cursor
      terminal = { enabled = true },
      lazygit = { enabled = true },
      bigfile = { enabled = true },
      quickfile = { enabled = true },
      scope = { enabled = true },
    },
    keys = {
      -- Estilo VSCode
      { "<C-p>", function() Snacks.picker.files() end, desc = "Buscar archivo (Ctrl+P)" },
      { "<C-b>", function() Snacks.explorer() end, desc = "Explorador de archivos (Ctrl+B)" },
      { "<C-S-f>", function() Snacks.picker.grep() end, desc = "Buscar texto en el proyecto" },
      { "<C-S-p>", function() Snacks.picker.commands() end, desc = "Paleta de comandos" },
      { "<C-`>", function() Snacks.terminal() end, mode = { "n", "t" }, desc = "Terminal (Ctrl+`)" },
      { "<C-'>", function() Snacks.terminal() end, mode = { "n", "t" }, desc = "Terminal" },
      -- Estilo Espacio + letra (funcionan siempre, aunque la terminal se coma Ctrl+Shift)
      { "<leader><space>", function() Snacks.picker.files() end, desc = "Buscar archivo" },
      { "<leader>e", function() Snacks.explorer() end, desc = "Explorador" },
      { "<leader>ff", function() Snacks.picker.files() end, desc = "Archivos" },
      { "<leader>fg", function() Snacks.picker.grep() end, desc = "Texto en el proyecto (grep)" },
      { "<leader>fw", function() Snacks.picker.grep_word() end, desc = "Palabra bajo el cursor", mode = { "n", "x" } },
      { "<leader>fr", function() Snacks.picker.recent() end, desc = "Recientes" },
      { "<leader>fb", function() Snacks.picker.buffers() end, desc = "Pestañas abiertas" },
      { "<leader>f/", function() Snacks.picker.lines() end, desc = "Buscar en este archivo" },
      { "<leader>fc", function() Snacks.picker.commands() end, desc = "Paleta de comandos" },
      { "<leader>fk", function() Snacks.picker.keymaps() end, desc = "Buscar atajos de teclado" },
      { "<leader>fh", function() Snacks.picker.help() end, desc = "Ayuda de Neovim" },
      { "<leader>fs", function() Snacks.picker.lsp_symbols() end, desc = "Símbolos del archivo (Ctrl+Shift+O)" },
      { "<leader>fS", function() Snacks.picker.lsp_workspace_symbols() end, desc = "Símbolos del proyecto" },
      { "<leader>fu", function() Snacks.picker.undo() end, desc = "Historial de deshacer" },
      { "<leader>t", function() Snacks.terminal() end, desc = "Terminal" },
      { "<leader>bd", function() Snacks.bufdelete() end, desc = "Cerrar pestaña" },
      { "<A-w>", function() Snacks.bufdelete() end, desc = "Cerrar pestaña (Alt+W)" },
      -- Git
      { "<leader>gg", function() Snacks.lazygit() end, desc = "Lazygit (panel de Git)" },
      { "<leader>gs", function() Snacks.picker.git_status() end, desc = "Archivos modificados" },
      { "<leader>gl", function() Snacks.picker.git_log() end, desc = "Historial (log)" },
      { "<leader>gb", function() Snacks.git.blame_line() end, desc = "Blame de la línea" },
      { "<leader>gB", function() Snacks.gitbrowse() end, desc = "Abrir en GitHub" },
      -- Toggles
      { "<leader>un", function() Snacks.notifier.show_history() end, desc = "Historial de notificaciones" },
    },
    init = function()
      vim.api.nvim_create_autocmd("User", {
        pattern = "VeryLazy",
        callback = function()
          Snacks.toggle.option("wrap", { name = "Ajuste de línea" }):map("<leader>uw")
          Snacks.toggle.option("relativenumber", { name = "Números relativos" }):map("<leader>ur")
          Snacks.toggle.diagnostics():map("<leader>ud")
          Snacks.toggle.inlay_hints():map("<leader>uh")
        end,
      })
    end,
  },

  -- Panel de "Problemas" (como Ctrl+Shift+M en VSCode)
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    opts = {},
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Problemas del proyecto" },
      { "<leader>xb", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Problemas de este archivo" },
      { "<leader>xt", "<cmd>Trouble todo toggle<cr>", desc = "Lista de TODOs" },
    },
  },
}
