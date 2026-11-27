-- Autocomandos y comandos de ayuda para aprender

-- Parpadeo al copiar (para ver qué copiaste)
vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function() vim.hl.on_yank({ timeout = 200 }) end,
})

-- Escribir/borrar sobre una selección (Shift+flechas) NO pisa el portapapeles, como en VSCode
local saved_clip
vim.api.nvim_create_autocmd("ModeChanged", {
  pattern = "*:s",
  callback = function()
    saved_clip = { vim.fn.getreg("+"), vim.fn.getregtype("+") }
  end,
})
vim.api.nvim_create_autocmd("ModeChanged", {
  pattern = "s:*",
  callback = function()
    local new = vim.v.event.new_mode
    -- s -> v/V es Ctrl+C / Ctrl+X / Ctrl+V (esos SÍ deben tocar el portapapeles)
    if saved_clip and not new:match("^[vV\22]") then
      vim.fn.setreg("+", saved_clip[1], saved_clip[2])
      vim.fn.setreg('"', saved_clip[1], saved_clip[2])
    end
    saved_clip = nil
  end,
})

-- Recargar archivos cambiados desde afuera (Cursor, Claude Code, git...)
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "TermClose" }, {
  callback = function() if vim.o.buftype ~= "nofile" then vim.cmd("checktime") end end,
})

-- Volver a la última posición del cursor al reabrir un archivo
vim.api.nvim_create_autocmd("BufReadPost", {
  callback = function(ev)
    local mark = vim.api.nvim_buf_get_mark(ev.buf, '"')
    if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(ev.buf) then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- :Cheatsheet -> abre la guía de atajos en una ventana flotante
local cheatsheet = vim.fn.stdpath("config") .. "/CHEATSHEET.md"
vim.api.nvim_create_user_command("Cheatsheet", function()
  Snacks.win({
    file = cheatsheet, width = 0.8, height = 0.85, border = "rounded",
    title = " Cheatsheet (q o Esc para cerrar) ", title_pos = "center",
    wo = { wrap = true, conceallevel = 2, number = false, relativenumber = false },
    bo = { modifiable = false, filetype = "markdown" },
    keys = { q = "close", ["<Esc>"] = "close" },
  })
end, {})
vim.keymap.set("n", "<leader>h", "<cmd>Cheatsheet<cr>", { desc = "Cheatsheet (guía de atajos)" })
vim.keymap.set("n", "<F1>", "<cmd>Cheatsheet<cr>", { desc = "Cheatsheet" })

-- :ColorLegend -> muestra qué color corresponde a cada tipo de símbolo
vim.api.nvim_create_user_command("ColorLegend", function()
  local rows = {
    { "@variable", "variable local", "const total = 0" },
    { "@variable.parameter", "PARÁMETRO", "function f(usuario)" },
    { "@property", "propiedad / campo", "user.nombre" },
    { "@function", "FUNCIÓN", "calcularTotal()" },
    { "@function.method", "método", "lista.map()" },
    { "@type", "tipo / clase / interfaz", "User, Promise<T>" },
    { "@constant", "constante", "MAX_SIZE" },
    { "@keyword", "palabra clave", "if, return, const" },
    { "@string", "string", '"hola"' },
    { "@number", "número / booleano", "42, true" },
    { "@variable.builtin", "builtin", "this, console, self" },
    { "@module", "módulo / namespace", "React, fs" },
    { "@comment", "comentario", "// nota" },
  }
  local lines, buf = { "", "  Leyenda de colores semánticos", "" }, vim.api.nvim_create_buf(false, true)
  for _, r in ipairs(rows) do
    table.insert(lines, string.format("  %-24s  %s", r[2], r[3]))
  end
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  local ns = vim.api.nvim_create_namespace("color_legend")
  vim.api.nvim_buf_set_extmark(buf, ns, 1, 0, { end_col = #lines[2], hl_group = "Title" })
  for i, r in ipairs(rows) do
    local line = lines[i + 3]
    local start = 2 + 24 + 2
    vim.api.nvim_buf_set_extmark(buf, ns, i + 2, start, { end_col = #line, hl_group = r[1] })
    vim.api.nvim_buf_set_extmark(buf, ns, i + 2, 2, { end_col = start, hl_group = "Comment" })
  end
  vim.bo[buf].modifiable = false
  Snacks.win({ buf = buf, width = 60, height = #lines + 1, border = "rounded",
    title = " Colores (q o Esc para cerrar) ", title_pos = "center", keys = { q = "close", ["<Esc>"] = "close" } })
end, {})
vim.keymap.set("n", "<leader>uC", "<cmd>ColorLegend<cr>", { desc = "Leyenda de colores" })

-- Tip: ver exactamente qué grupo de color tiene lo que está bajo el cursor
vim.keymap.set("n", "<leader>ui", "<cmd>Inspect<cr>", { desc = "Inspeccionar color bajo el cursor" })
