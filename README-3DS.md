# Cosecha Infinita — Edición Nintendo 3DS XL (3D estereoscópico)

Port nativo en **C (`devkitARM` + `libctru` + `citro2d`)** con los **10 mundos y 40 niveles reales** exportados automáticamente desde la versión web/Android (`tools/export_levels.js`).

## Características para 3DS XL
- **3D estereoscópico real** en la pantalla superior (`400×240`) controlado por el **slider 3D** físico de la consola (separa cielo, montañas, lomas cafetaleras, flora venezolana, escenario principal y primer plano en planos de profundidad).
- **Pantalla táctil inferior (`320×240`)**: HUD en vivo (vidas, café, puntuación, récord, cartel de la hacienda), **selector táctil `M1`–`M10`**, botón **`TEST`**, **`REINICIO`** y **`AUDIO`**.
- **Guardado persistente en tarjeta SD**: `sdmc:/3ds/CosechaInfinita/save.dat`.
- **Los 40 niveles y 7 jefes reales** (`530` plataformas, `211` enemigos, `199` sacos de café y `512` cerezas).

## Controles físicos
| Botón 3DS XL | Acción |
| --- | --- |
| Cruceta / Circle Pad | Mover izquierda / derecha |
| `A` / `B` / `Arriba` | Saltar (altura variable) |
| `X` | Reiniciar nivel |
| `L` / `R` | Cambiar de mundo (desbloqueados o en `TEST`) |
| `SELECT` | Activar / desactivar modo `TEST` |
| `START` | Pausar / reanudar |
| Slider 3D | Ajustar profundidad estereoscópica |

## Cómo compilar a `.3dsx` (para Homebrew Launcher)

### Opción 1 — Automática en la nube (sin instalar nada en tu PC)
1. Sube esta carpeta a un repositorio de **GitHub**.
2. Ve a la pestaña **Actions** → ejecuta **`Build Nintendo 3DS (.3dsx)`**.
3. Descarga el artefacto **`CosechaInfinita-3DSXL`** (`CosechaInfinita.3dsx` + `CosechaInfinita.smdh`).

### Opción 2 — Local en Windows (con devkitPro)
1. Instala **devkitPro** (`devkitProUpdater`) y marca el paquete **3DS Development (`3ds-dev`)**.
2. Abre la consola **MSYS2 MinGW64** de devkitPro y ejecuta:
   ```bash
   cd /c/Users/will/Desktop/juego-3ds
   make
   ```
3. Se generará **`CosechaInfinita.3dsx`** listo para jugar.

### Cómo instalarlo en tu Nintendo 3DS XL
1. Copia **`CosechaInfinita.3dsx`** en la tarjeta SD dentro de:
   ```text
   sd:/3ds/CosechaInfinita/CosechaInfinita.3dsx
   ```
2. Abre **Homebrew Launcher** en tu 3DS XL y lanza **Cosecha Infinita**.

## Re-exportar niveles si modificas la versión web
```bash
node tools/export_levels.js
```
