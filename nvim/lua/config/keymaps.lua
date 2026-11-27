-- Atajos generales. Los de plugins (buscar archivos, LSP, etc.) están en lua/plugins/.
-- Regla: lo "estilo VSCode" usa Ctrl/Alt/F-keys; lo "estilo Vim" usa <Espacio> + letra.
local map = function(mode, lhs, rhs, desc)
  vim.keymap.set(mode, lhs, rhs, { desc = desc, silent = true })
end

-- ── Estilo VSCode ────────────────────────────────────────────────────────────
map({ "n", "i", "v" }, "<C-s>", "<cmd>w<cr><esc>", "Guardar archivo")
map("n", "<C-a>", "ggVG", "Seleccionar todo")

-- Ctrl+Z deshace (por defecto en la terminal SUSPENDE nvim; si pasa, volvé con "fg")
map("n", "<C-z>", "u", "Deshacer (Ctrl+Z)")
map("i", "<C-z>", "<C-o>u", "Deshacer (Ctrl+Z)")
map("v", "<C-z>", "<esc>u", "Deshacer (Ctrl+Z)")
-- Ctrl+Y rehace (Ctrl+Shift+Z lo usa kitty). En vim puro también es Ctrl+R
map("n", "<C-y>", "<C-r>", "Rehacer (Ctrl+Y)")
map("i", "<C-y>", "<C-o><C-r>", "Rehacer (Ctrl+Y)")

-- Ctrl+/ comenta (la terminal a veces lo manda como Ctrl+_)
vim.keymap.set({ "n", "x" }, "<C-/>", function() return vim.fn.mode() == "n" and "gcc" or "gc" end, { expr = true, remap = true, desc = "Comentar" })
vim.keymap.set({ "n", "x" }, "<C-_>", function() return vim.fn.mode() == "n" and "gcc" or "gc" end, { expr = true, remap = true, desc = "Comentar" })

-- Copiar / cortar / pegar con la selección de Shift+flechas (modo "select")
map("s", "<C-c>", "<C-g>y", "Copiar selección")
map("s", "<C-x>", '<C-g>"+d', "Cortar selección")
map("s", "<C-v>", '<C-g>"_d<C-r><C-o>+', "Pegar sobre la selección")
map("x", "<C-c>", "y", "Copiar selección")
map("x", "<C-x>", "d", "Cortar selección")
map("i", "<C-v>", "<C-r><C-o>+", "Pegar (Ctrl+V)")

-- Ctrl+/ también sobre una selección hecha con Shift+flechas
vim.keymap.set("s", "<C-/>", "<C-g>gc", { remap = true, desc = "Comentar selección" })
vim.keymap.set("s", "<C-_>", "<C-g>gc", { remap = true, desc = "Comentar selección" })

-- Ctrl+←/→ salta de a palabra frenando en puntuación (como VSCode)
map("i", "<C-Left>", "<C-o>b", "Palabra anterior")
map("i", "<C-Right>", "<C-o>e<Right>", "Fin de palabra siguiente")
map({ "n", "x" }, "<C-Left>", "b", "Palabra anterior")
map({ "n", "x" }, "<C-Right>", "e", "Fin de palabra siguiente")
-- Ctrl+Backspace / Ctrl+Supr borran una palabra
map("i", "<C-BS>", "<C-w>", "Borrar palabra anterior")
map("i", "<C-Del>", "<C-o>de", "Borrar palabra siguiente")

-- Alt+↑/↓ mueve líneas (igual que VSCode)
map("n", "<A-Down>", "<cmd>m .+1<cr>==", "Bajar línea")
map("n", "<A-Up>", "<cmd>m .-2<cr>==", "Subir línea")
map("i", "<A-Down>", "<esc><cmd>m .+1<cr>==gi", "Bajar línea")
map("i", "<A-Up>", "<esc><cmd>m .-2<cr>==gi", "Subir línea")
map("x", "<A-Down>", ":m '>+1<cr>gv=gv", "Bajar selección")
map("s", "<A-Down>", "<C-g>:m '>+1<cr><C-o>gv=<C-o>gv<C-g>", "Bajar selección")
map("x", "<A-Up>", ":m '<-2<cr>gv=gv", "Subir selección")
map("s", "<A-Up>", "<C-g>:m '<-2<cr><C-o>gv=<C-o>gv<C-g>", "Subir selección")
-- Alt+j / Alt+k hacen lo mismo (versión vim)
map("n", "<A-j>", "<cmd>m .+1<cr>==", "Bajar línea")
map("n", "<A-k>", "<cmd>m .-2<cr>==", "Subir línea")
map("x", "<A-j>", ":m '>+1<cr>gv=gv", "Bajar selección")
map("s", "<A-j>", "<C-g>:m '>+1<cr><C-o>gv=<C-o>gv<C-g>", "Bajar selección")
map("x", "<A-k>", ":m '<-2<cr>gv=gv", "Subir selección")
map("s", "<A-k>", "<C-g>:m '<-2<cr><C-o>gv=<C-o>gv<C-g>", "Subir selección")

-- Tab / Shift+Tab indentan en modo visual (y mantienen la selección)
map("x", "<Tab>", ">gv", "Indentar")
vim.keymap.set("s", "<Tab>", function()
  if vim.snippet.active({ direction = 1 }) then return "<cmd>lua vim.snippet.jump(1)<cr>" end
  return "<C-g>><C-o>gv<C-g>"
end, { expr = true, desc = "Indentar / siguiente campo del snippet" })
map("x", "<S-Tab>", "<gv", "Desindentar")
vim.keymap.set("s", "<S-Tab>", function()
  if vim.snippet.active({ direction = -1 }) then return "<cmd>lua vim.snippet.jump(-1)<cr>" end
  return "<C-g><<C-o>gv<C-g>"
end, { expr = true, desc = "Desindentar / campo anterior del snippet" })
map("x", ">", ">gv", "Indentar")
map("x", "<", "<gv", "Desindentar")

-- ── Pestañas (buffers) ───────────────────────────────────────────────────────
map("n", "<S-l>", "<cmd>bnext<cr>", "Pestaña siguiente")
map("n", "<S-h>", "<cmd>bprevious<cr>", "Pestaña anterior")
map("n", "<A-l>", "<cmd>bnext<cr>", "Pestaña siguiente")
map("n", "<A-h>", "<cmd>bprevious<cr>", "Pestaña anterior")

-- ── Ventanas / splits ────────────────────────────────────────────────────────
map("n", "<C-h>", "<C-w>h", "Ir a ventana izquierda")
map("n", "<C-j>", "<C-w>j", "Ir a ventana abajo")
map("n", "<C-k>", "<C-w>k", "Ir a ventana arriba")
map("n", "<C-l>", "<C-w>l", "Ir a ventana derecha")
map("n", "<C-\\>", "<cmd>vsplit<cr>", "Dividir a la derecha (Ctrl+\\ como VSCode)")
map("n", "<leader>w|", "<cmd>vsplit<cr>", "Dividir vertical")
map("n", "<leader>w-", "<cmd>split<cr>", "Dividir horizontal")
map("n", "<leader>wq", "<C-w>c", "Cerrar ventana")

-- ── Varios ───────────────────────────────────────────────────────────────────
map("n", "<Esc>", "<cmd>nohlsearch<cr>", "Limpiar resaltado de búsqueda")
map("n", "<leader>qq", "<cmd>qa<cr>", "Salir de Neovim")
map("n", "<leader>n", "<cmd>enew<cr>", "Archivo nuevo")
-- Mantener el cursor centrado al saltar
map("n", "<C-d>", "<C-d>zz", "Media página abajo")
map("n", "<C-u>", "<C-u>zz", "Media página arriba")
map("n", "n", "nzzzv", "Siguiente resultado")
map("n", "N", "Nzzzv", "Resultado anterior")
-- Pegar sobre una selección sin perder lo copiado
map("x", "p", [["_dP]], "Pegar sin perder el portapapeles")
-- Salir del modo terminal con Esc Esc
map("t", "<Esc><Esc>", [[<C-\><C-n>]], "Salir del modo terminal")
