# Neovim para gente de VSCode/Cursor

> `<Espacio>` es la tecla **líder**. Apretala y **esperá**: aparece un menú con todo lo que podés hacer.
> Cerrar esta ventana: `q`  ·  Leyenda de colores: `<Espacio>uC`  ·  Tutorial oficial: `:Tutor`

---

## 1. Lo único que tenés que entender: los MODOS

| Modo | Para qué | Cómo entrar | Cómo salir |
|------|----------|-------------|------------|
| **Normal** | moverte y dar órdenes (por defecto) | `Esc` | — |
| **Insert** | escribir texto (como VSCode) | `i` (antes del cursor), `a` (después), `o` (línea nueva) | `Esc` |
| **Visual** | seleccionar | `v` (caracteres), `V` (líneas), `Ctrl+v` (columna) | `Esc` |
| **Comando** | comandos tipo `:w` | `:` | `Esc` / `Enter` |

**Regla de oro:** si no sabés en qué estado estás, apretá `Esc`. Siempre volvés a Normal.

---

## 2. Atajos que ya conocés de VSCode (funcionan igual)

| VSCode | Acá | Qué hace |
|--------|-----|----------|
| `Ctrl+S` | `Ctrl+S` | Guardar |
| `Ctrl+P` | `Ctrl+P` o `Espacio Espacio` | Buscar archivo |
| `Ctrl+Shift+F` | `Espacio f g` | Buscar texto en el proyecto |
| `Ctrl+Shift+P` | `Espacio f c` | Paleta de comandos |
| `Ctrl+B` | `Ctrl+B` o `Espacio e` | Explorador de archivos |
| `` Ctrl+` `` | `` Ctrl+` `` o `Espacio t` | Terminal |
| `Ctrl+/` | `Ctrl+/` | Comentar línea / selección |
| `Alt+↑/↓` | `Alt+↑/↓` | Mover línea |
| `Ctrl+←/→` | `Ctrl+←/→` | Saltar de a palabra |
| `Ctrl+Backspace` / `Ctrl+Supr` | igual | Borrar palabra anterior / siguiente |
| `Home` / `End` | `Home` / `End` | Inicio / fin de línea |
| `F12` | `F12` o `gd` | Ir a definición |
| `Shift+F12` | `Shift+F12` o `gr` | Ver referencias |
| `F2` | `F2` | Renombrar símbolo |
| `Ctrl+.` | `Ctrl+.` o `Espacio c a` | Quick fix |
| hover del mouse | `K` | Ver tipo/documentación |
| `F8` | `F8` | Siguiente error |
| `Ctrl+Shift+M` | `Espacio x x` | Panel de problemas |
| `Ctrl+Shift+O` | `Espacio f s` | Símbolos del archivo |
| `Shift+Alt+F` | `Espacio c f` | Formatear (también se formatea solo al guardar) |
| `Ctrl+Tab` | `Shift+L` / `Shift+H` | Pestaña siguiente / anterior |
| `Ctrl+W` | `Alt+W` o `Espacio b d` | Cerrar pestaña |
| `Ctrl+\` | `Ctrl+\` | Dividir editor |
| `Ctrl+Space` | `Ctrl+Space` | Forzar autocompletado |
| `Ctrl+Z` | `Ctrl+Z` o `u` | Deshacer |
| `Ctrl+Y` / `Ctrl+Shift+Z` | `Ctrl+Y` o `Ctrl+R` | Rehacer |
| `Ctrl+F` | `/texto` + `Enter`, luego `n`/`N` | Buscar en el archivo |
| `Ctrl+H` | `:%s/viejo/nuevo/g` | Reemplazar en el archivo |
| GitLens / panel Git | `Espacio g g` | Lazygit |

**Seleccionar como en VSCode (también en modo insert):** `Shift+flechas`, `Shift+Home/End`.
Con algo seleccionado: escribir lo reemplaza · `Backspace` lo borra · `Ctrl+C` copia · `Ctrl+X` corta · `Ctrl+V` pega encima · `Tab`/`Shift+Tab` indenta · `Alt+↑/↓` mueve · `Ctrl+/` comenta · una flecha sin Shift cancela.
`Ctrl+V` en modo insert pega. (En modo Normal `Ctrl+V` sigue siendo selección en bloque/columna de Vim.)

**Autocompletado:** aparece solo. `Enter` o `Tab` aceptan. `↑/↓` o `Ctrl+N/P` para moverte.
**Mouse:** funciona (clic, scroll, seleccionar, clic en pestañas y en el explorador).

---

## 3. Moverse (en modo Normal) — acá es donde Vim te hace más rápido

```
        k  ↑
   h ←     → l        w  = siguiente palabra       b = palabra anterior
        j  ↓          0  = inicio de línea         $ = fin de línea
                      gg = inicio del archivo      G = fin del archivo
                      %  = saltar al paréntesis/llave que corresponde
                      Ctrl+d / Ctrl+u = media página abajo / arriba
                      5j = bajar 5 líneas (mirá los números relativos a la izquierda)
                      f( = saltar al próximo "(" de la línea
```

---

## 4. Editar: VERBO + MOVIMIENTO (la "gramática" de Vim)

Verbos: `d` borrar · `c` cambiar (borra y entra en Insert) · `y` copiar · `p` pegar
Objetos: `w` palabra · `iw` "dentro de palabra" · `i"` dentro de comillas · `i(` dentro de paréntesis · `it` dentro de tag

| Escribís | Significa |
|----------|-----------|
| `dd` | borrar línea (`yy` copiar línea) |
| `dw` | borrar palabra |
| `ciw` | cambiar la palabra donde estás parado |
| `ci"` | cambiar el texto entre comillas |
| `di(` | borrar lo que hay dentro de los paréntesis |
| `ct,` | cambiar hasta la próxima coma |
| `yap` | copiar el párrafo/bloque |
| `x` | borrar un carácter |
| `.` | **repetir** la última edición (¡muy poderoso!) |
| `>>` / `<<` | indentar / desindentar |
| `J` | unir línea de abajo con esta |

Multi-cursor "a lo Vim": `*` busca la palabra, `cgn` la cambia, después `.` para repetir en la siguiente.

---

## 5. Archivos y ventanas

| Atajo | Qué hace |
|-------|----------|
| `Espacio f r` | archivos recientes |
| `Espacio f b` | pestañas abiertas |
| `Espacio f w` | buscar la palabra bajo el cursor en el proyecto |
| `Ctrl+h/j/k/l` | moverte entre ventanas (explorador ↔ código ↔ terminal) |
| `Espacio w q` | cerrar ventana |
| `Espacio q q` | salir de Neovim |
| `:w` / `:q` / `:wq` / `:q!` | guardar / salir / guardar y salir / salir sin guardar |

**En el explorador (`Ctrl+B`):** `Enter` abrir · `a` crear archivo (terminá en `/` para carpeta) · `d` borrar · `r` renombrar · `c` copiar · `m` mover · `H` mostrar ocultos · `?` ayuda

**En los buscadores (`Ctrl+P`, etc.):** escribí para filtrar · `Enter` abrir · `Ctrl+v` abrir en split vertical · `Esc` cerrar

---

## 6. Git

`Espacio g g` lazygit · `Espacio g s` archivos modificados · `]h` / `[h` siguiente/anterior cambio · `Espacio g p` ver cambio · `Espacio g r` revertir cambio · `Espacio u b` blame en línea (tipo GitLens)

---

## 7. Interfaz / toggles (`Espacio u ...`)

`uC` leyenda de colores · `ui` inspeccionar el color bajo el cursor · `uw` ajuste de línea · `ur` números relativos · `uh` inlay hints · `ud` diagnósticos · `uf` formatear al guardar

---

## 8. Colores semánticos del tema

| Color | Qué es |
|-------|--------|
| blanco suave | variable |
| **naranja itálica** | parámetro de función |
| verde agua | propiedad / campo (`obj.campo`) |
| **azul negrita** | función |
| **celeste negrita** | método |
| amarillo | tipo / clase / interfaz |
| **rojo-rosado negrita** | constante |
| violeta itálica | palabra clave (`if`, `return`) |
| verde | string |
| naranja claro | número / booleano |
| rosa | builtin (`this`, `console`) |

---

## 9. Plan de aprendizaje sugerido

1. **Día 1:** hacé `:Tutor` (30 min). Usá Neovim con mouse + atajos VSCode, sin culpa.
2. **Semana 1:** forzate a usar `hjkl`, `w`, `b`, `i`, `a`, `o`, `dd`, `yy`, `p`, `u`.
3. **Semana 2:** aprendé `ciw`, `ci"`, `di(`, `.` y `f`/`t`. Acá empezás a ser más rápido que en VSCode.
4. **Siempre:** si te olvidás algo → `Espacio` y esperá, o `Espacio f k` para buscar atajos.

Plugins: `:Lazy` · Lenguajes/LSP: `:Mason` · Salud de la config: `:checkhealth`
Config: `~/.config/nvim/` (`lua/config/keymaps.lua` para tus propios atajos)
