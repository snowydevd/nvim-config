# nvim-config

Mi configuración de Neovim (pensada para venir de VSCode/Cursor) + extras.

## Contenido

| Carpeta | Qué es | Se instala en |
|---|---|---|
| `nvim/` | Config de Neovim (lazy.nvim, LSP con Mason, blink.cmp, conform, snacks, Rust) | `~/.config/nvim` |
| `nvim/CHEATSHEET.md` | Atajos (también `<Espacio>?` o `:Cheatsheet` en nvim) | — |
| `kitty/` | Terminal kitty (transparencia, tema noctalia) | `~/.config/kitty` |
| `fish/nvim.fish` | `EDITOR`/`VISUAL` = nvim | `~/.config/fish/conf.d/` |

## Instalación

```sh
git clone <url> ~/nvim-config
cd ~/nvim-config
./install.sh          # solo symlinks (con backup de lo existente)
./install.sh --deps   # además instala dependencias con pacman (Arch/CachyOS)
```

Después abrí `nvim`: lazy.nvim descarga los plugins (versiones fijadas en `lazy-lock.json`)
y Mason instala LSPs y formatters (vtsls, pyright, lua_ls, ruff, prettierd, stylua, codelldb, ...).

## Dependencias

- Neovim ≥ 0.11 (probado con 0.12)
- git, ripgrep, fd, lazygit, nodejs/npm, python, rust/cargo, tree-sitter-cli
- Una Nerd Font (uso MesloLGS Nerd Font)
- kitty (opcional, el tema transparente está pensado para él)
