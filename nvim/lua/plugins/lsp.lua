-- LSP = el "IntelliSense" de VSCode: autocompletado, ir a definición, errores, renombrar...
-- Los servidores se instalan solos con Mason (abrilo con :Mason para agregar más lenguajes).
return {
  {
    "mason-org/mason.nvim",
    cmd = "Mason",
    opts = { ui = { border = "rounded" } },
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "mason-org/mason.nvim" },
    event = "VeryLazy",
    opts = {
      ensure_installed = { "prettierd", "stylua", "ruff", "shfmt", "codelldb", "taplo" },
    },
  },
  {
    "mason-org/mason-lspconfig.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = { "mason-org/mason.nvim", "neovim/nvim-lspconfig", "saghen/blink.cmp" },
    config = function()
      -- Ajustes por servidor
      vim.lsp.config("lua_ls", {
        settings = { Lua = { workspace = { checkThirdParty = false }, hint = { enable = true } } },
      })
      vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })

      require("mason-lspconfig").setup({
        ensure_installed = {
          "lua_ls",       -- Lua (para editar esta config)
          "vtsls",        -- TypeScript / JavaScript / React
          "eslint",
          "html", "cssls", "jsonls", "tailwindcss",
          "pyright",      -- Python
          "bashls",
        },
        automatic_enable = true,
      })

      -- Atajos que se activan cuando hay un LSP en el archivo
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(ev)
          local m = function(keys, fn, desc, mode)
            vim.keymap.set(mode or "n", keys, fn, { buffer = ev.buf, desc = desc })
          end
          local P = function() return Snacks.picker end
          -- Estilo VSCode
          m("<F12>", function() P().lsp_definitions() end, "Ir a definición (F12)")
          m("<S-F12>", function() P().lsp_references() end, "Ver referencias (Shift+F12)")
          m("<F2>", vim.lsp.buf.rename, "Renombrar símbolo (F2)")
          m("<C-.>", vim.lsp.buf.code_action, "Quick fix / acciones (Ctrl+.)", { "n", "x" })
          m("<A-S-f>", function() require("conform").format({ lsp_format = "fallback" }) end, "Formatear (Shift+Alt+F)")
          m("<F8>", function() vim.diagnostic.jump({ count = 1, float = true }) end, "Siguiente error (F8)")
          m("<S-F8>", function() vim.diagnostic.jump({ count = -1, float = true }) end, "Error anterior")
          -- Estilo Vim
          m("gd", function() P().lsp_definitions() end, "Ir a definición")
          m("gr", function() P().lsp_references() end, "Ver referencias")
          m("gI", function() P().lsp_implementations() end, "Ir a implementación")
          m("gy", function() P().lsp_type_definitions() end, "Ir a definición de tipo")
          m("K", function() vim.lsp.buf.hover({ border = "rounded" }) end, "Info del símbolo (hover)")
          m("<leader>cr", vim.lsp.buf.rename, "Renombrar")
          m("<leader>ca", vim.lsp.buf.code_action, "Acciones de código", { "n", "x" })
          m("<leader>cd", vim.diagnostic.open_float, "Ver error de la línea")
          m("<leader>cf", function() require("conform").format({ lsp_format = "fallback" }) end, "Formatear archivo")
          m("<leader>co", function()
            vim.lsp.buf.code_action({ apply = true, context = { only = { "source.organizeImports" }, diagnostics = {} } })
          end, "Organizar imports")
          m("<leader>cR", "<cmd>LspRestart<cr>", "Reiniciar LSP")
          m("<leader>cm", "<cmd>Mason<cr>", "Mason (instalar lenguajes)")
        end,
      })
    end,
  },

  -- Autocompletado (como IntelliSense). Enter o Tab aceptan, ↑/↓ o Ctrl+N/P navegan.
  {
    "saghen/blink.cmp",
    version = "1.*",
    event = { "InsertEnter", "CmdlineEnter" },
    dependencies = { "rafamadriz/friendly-snippets" },
    opts = {
      keymap = {
        preset = "enter",
        ["<Tab>"] = { "select_and_accept", "snippet_forward", "fallback" },
        ["<S-Tab>"] = { "snippet_backward", "fallback" },
        ["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
      },
      appearance = { nerd_font_variant = "mono" },
      completion = {
        documentation = { auto_show = true, auto_show_delay_ms = 200, window = { border = "rounded" } },
        menu = { border = "rounded" },
        ghost_text = { enabled = true },   -- sugerencia en gris, estilo Copilot
      },
      signature = { enabled = true, window = { border = "rounded" } },
      sources = { default = { "lsp", "path", "snippets", "buffer" } },
    },
  },

  -- Formatear al guardar (Prettier, Stylua, Ruff...)
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd = "ConformInfo",
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        python = { "ruff_format", "ruff_organize_imports" },
        javascript = { "prettierd" }, typescript = { "prettierd" },
        javascriptreact = { "prettierd" }, typescriptreact = { "prettierd" },
        json = { "prettierd" }, jsonc = { "prettierd" }, css = { "prettierd" }, scss = { "prettierd" },
        html = { "prettierd" }, markdown = { "prettierd" }, yaml = { "prettierd" },
        sh = { "shfmt" },
        rust = { "rustfmt" },
        toml = { "taplo" },
      },
      format_on_save = function(buf)
        if vim.g.disable_autoformat or vim.b[buf].disable_autoformat then return end
        return { timeout_ms = 1500, lsp_format = "fallback" }
      end,
    },
    init = function()
      vim.api.nvim_create_user_command("FormatToggle", function()
        vim.g.disable_autoformat = not vim.g.disable_autoformat
        vim.notify("Formatear al guardar: " .. (vim.g.disable_autoformat and "OFF" or "ON"))
      end, {})
      vim.keymap.set("n", "<leader>uf", "<cmd>FormatToggle<cr>", { desc = "Toggle formatear al guardar" })
    end,
  },
}
