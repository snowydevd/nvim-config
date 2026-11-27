-- Rust: rustaceanvim (rust-analyzer con extras), crates.nvim (Cargo.toml) y depurador.
-- rust-analyzer lo instala rustup (`rustup component add rust-analyzer`), no Mason.
return {
  {
    "mrcjkb/rustaceanvim",
    version = "^6",
    lazy = false, -- el plugin ya carga solo en archivos .rs
    init = function()
      vim.g.rustaceanvim = {
        server = {
          default_settings = {
            ["rust-analyzer"] = {
              cargo = { allFeatures = true, loadOutDirsFromCheck = true, buildScripts = { enable = true } },
              check = { command = "clippy" },          -- errores + sugerencias de clippy al guardar
              procMacro = { enable = true },
              inlayHints = {                            -- tipos inferidos en gris, como en VSCode
                bindingModeHints = { enable = false },
                closureReturnTypeHints = { enable = "with_block" },
                lifetimeElisionHints = { enable = "skip_trivial" },
              },
              lens = { enable = true },
            },
          },
          on_attach = function(_, buf)
            vim.lsp.inlay_hint.enable(true, { bufnr = buf })
            local m = function(keys, fn, desc)
              vim.keymap.set("n", keys, fn, { buffer = buf, desc = desc })
            end
            local R = function(...) local a = { ... } return function() vim.cmd.RustLsp(a) end end
            m("K", R("hover", "actions"), "Info + acciones (Rust)")
            m("<C-.>", R("codeAction"), "Quick fix (Rust)")
            m("<leader>ca", R("codeAction"), "Acciones de código (Rust)")
            m("<leader>rr", R("runnables"), "Ejecutar (cargo run / binarios)")
            m("<leader>rt", R("testables"), "Elegir test para correr")
            m("<leader>rT", function() vim.cmd.RustLsp({ "testables", bang = true }) end, "Repetir último test")
            m("<leader>rd", R("debuggables"), "Depurar (elegir target)")
            m("<leader>re", R("explainError"), "Explicar error (rustc --explain)")
            m("<leader>rD", R("renderDiagnostic"), "Ver error completo como lo muestra cargo")
            m("<leader>rm", R("expandMacro"), "Expandir macro")
            m("<leader>rc", R("openCargo"), "Abrir Cargo.toml")
            m("<leader>rp", R("parentModule"), "Ir al módulo padre")
            m("<leader>rj", R("joinLines"), "Unir líneas (inteligente)")
            m("<leader>rk", R("moveItem", "up"), "Mover item arriba")
            m("<leader>rJ", R("moveItem", "down"), "Mover item abajo")
            m("<leader>rh", function()
              vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = buf }), { bufnr = buf })
            end, "Toggle tipos inferidos (inlay hints)")
            -- Ctrl+F5 como "Run Without Debugging" de VSCode
            m("<C-F5>", R("runnables"), "Ejecutar")
          end,
        },
      }
    end,
  },

  -- Cargo.toml: versiones de crates, actualizar, docs, autocompletado de nombres
  {
    "saecki/crates.nvim",
    event = "BufRead Cargo.toml",
    opts = {
      completion = { crates = { enabled = true } },
      lsp = { enabled = true, actions = true, completion = true, hover = true },
    },
    config = function(_, opts)
      local crates = require("crates")
      crates.setup(opts)
      vim.api.nvim_create_autocmd("BufRead", {
        pattern = "Cargo.toml",
        callback = function(ev)
          local m = function(k, f, d) vim.keymap.set("n", k, f, { buffer = ev.buf, desc = d }) end
          m("<leader>rv", crates.show_versions_popup, "Versiones del crate")
          m("<leader>rf", crates.show_features_popup, "Features del crate")
          m("<leader>ru", crates.upgrade_crate, "Actualizar crate")
          m("<leader>rU", crates.upgrade_all_crates, "Actualizar todos los crates")
          m("<leader>ro", crates.open_documentation, "Abrir docs.rs")
        end,
      })
    end,
  },

  -- Depurador (como el "Run and Debug" de VSCode). Para Rust usa codelldb (lo instala Mason).
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      { "rcarriga/nvim-dap-ui", dependencies = { "nvim-neotest/nvim-nio" }, opts = {} },
      { "theHamsta/nvim-dap-virtual-text", opts = {} }, -- valores de variables al lado del código
    },
    keys = {
      { "<F5>", function() require("dap").continue() end, desc = "Debug: iniciar / continuar (F5)" },
      { "<S-F5>", function() require("dap").terminate() end, desc = "Debug: detener" },
      { "<F9>", function() require("dap").toggle_breakpoint() end, desc = "Breakpoint (F9)" },
      { "<F10>", function() require("dap").step_over() end, desc = "Debug: paso por encima (F10)" },
      { "<F11>", function() require("dap").step_into() end, desc = "Debug: entrar (F11)" },
      { "<S-F11>", function() require("dap").step_out() end, desc = "Debug: salir" },
      { "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "Breakpoint" },
      { "<leader>dB", function() require("dap").set_breakpoint(vim.fn.input("Condición: ")) end, desc = "Breakpoint condicional" },
      { "<leader>dc", function() require("dap").continue() end, desc = "Iniciar / continuar" },
      { "<leader>du", function() require("dapui").toggle() end, desc = "Panel de debug" },
      { "<leader>de", function() require("dapui").eval() end, desc = "Evaluar expresión", mode = { "n", "x" } },
      { "<leader>dt", function() require("dap").terminate() end, desc = "Detener" },
    },
    config = function()
      local dap, dapui = require("dap"), require("dapui")
      -- abrir/cerrar el panel solo, como VSCode
      dap.listeners.after.event_initialized.dapui = function() dapui.open() end
      dap.listeners.before.event_terminated.dapui = function() dapui.close() end
      dap.listeners.before.event_exited.dapui = function() dapui.close() end
      vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError" })
      vim.fn.sign_define("DapStopped", { text = "▶", texthl = "DiagnosticWarn", linehl = "Visual" })
    end,
  },
}
