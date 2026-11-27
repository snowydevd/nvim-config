return {
  -- Resaltado de sintaxis preciso (base de los colores semánticos)
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      local parsers = {
        "bash", "c", "css", "diff", "dockerfile", "go", "html", "javascript", "jsdoc", "json",
        "lua", "luadoc", "markdown", "markdown_inline", "python", "query", "regex", "rust",
        "scss", "sql", "toml", "tsx", "typescript", "vim", "vimdoc", "yaml", "prisma",
      }
      require("nvim-treesitter").install(parsers)
      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          if pcall(vim.treesitter.start, args.buf) then
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },

  -- Muestra en qué función/clase estás, fijado arriba (como "sticky scroll" de VSCode)
  { "nvim-treesitter/nvim-treesitter-context", event = "BufReadPost", opts = { max_lines = 3 } },

  -- Cierra paréntesis, comillas y llaves automáticamente
  { "echasnovski/mini.pairs", event = "InsertEnter", opts = {} },

  -- Cerrar/renombrar tags HTML/JSX automáticamente
  { "windwp/nvim-ts-autotag", event = "InsertEnter", opts = {} },

  -- Cambios de git en el margen (como en VSCode)
  {
    "lewis6991/gitsigns.nvim",
    event = "BufReadPre",
    opts = {
      current_line_blame = false,
      on_attach = function(buf)
        local gs = require("gitsigns")
        local m = function(l, r, d) vim.keymap.set("n", l, r, { buffer = buf, desc = d }) end
        m("]h", function() gs.nav_hunk("next") end, "Siguiente cambio git")
        m("[h", function() gs.nav_hunk("prev") end, "Cambio git anterior")
        m("<leader>gp", gs.preview_hunk, "Ver cambio")
        m("<leader>gr", gs.reset_hunk, "Revertir cambio")
        m("<leader>gS", gs.stage_hunk, "Stage del cambio")
        m("<leader>gd", gs.diffthis, "Diff del archivo")
        m("<leader>ub", gs.toggle_current_line_blame, "Toggle blame en línea (GitLens)")
      end,
    },
  },

  -- Resalta TODO, FIXME, NOTE, HACK en comentarios
  { "folke/todo-comments.nvim", event = "BufReadPost", opts = {} },

  -- Rodear texto con comillas/paréntesis: selección + "sa" + carácter
  { "echasnovski/mini.surround", event = "VeryLazy", opts = {} },

  -- Muestra los colores #hex con su color real (útil en CSS/Tailwind)
  { "brenoprata10/nvim-highlight-colors", event = "BufReadPost", opts = { enable_tailwind = true } },
}
