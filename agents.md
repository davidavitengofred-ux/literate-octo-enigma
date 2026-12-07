# agents.md

## Carpeta de trabajo por defecto

La carpeta de trabajo por defecto de todas las sesiones con OpenCode es:

**`C:\Users\David\.opencode\opencodeworkplace`**

Todas las operaciones de lectura, escritura y exploración de archivos se realizan dentro de esta carpeta a menos que se indique explícitamente otra ruta.

## Verificaciones al iniciar cada sesión

Al iniciar cualquier sesión de OpenCode se debe verificar lo siguiente:

### 1. Git activo y funcionando con OpenCode

Ejecuta en la terminal de OpenCode:

```bash
git --version
git status
git config user.name
git config user.email
```

- `git --version` debe devolver una versión instalada.
- `git status` no debe devolver error.
- `user.name` y `user.email` deben estar configurados.

Si falta algo, configúralo:

```bash
git config --global user.name "Tu Nombre"
git config --global user.email "tu@email.com"
```

### 2. Cuenta de GitHub anclada con las sesiones de OpenCode en tu PC

Verifica la autenticación de GitHub:

```bash
gh auth status
```

O, si usas SSH:

```bash
ssh -T git@github.com
```

También verifica que el remoto del repositorio apunte a GitHub:

```bash
git remote -v
```

Si no está autenticado, inicia sesión:

```bash
gh auth login
```

### 3. Extensión de browser de OpenCode para Google Chrome activa

Verifica que la extensión de OpenCode esté instalada y activa en Google Chrome:

- Abre Chrome y ve a `chrome://extensions/`.
- Busca la extensión de OpenCode y asegúrate de que esté **activada** (toggle azul).
- Si no la tienes, instálala desde la Chrome Web Store o desde el sitio oficial de OpenCode.

Esta extensión permite a OpenCode usar el navegador Google Chrome en cada sesión.

---

## Ponytail - Lazy senior dev mode

Ponytail está instalado y activo en este proyecto. Es un modo que hace que el agente escriba el mínimo código necesario para resolver cada tarea.

### Cómo activarlo / cambiar nivel

Desde la terminal de OpenCode ejecuta:

```bash
opencode plugin add @dietrichgebert/ponytail
```

O añade a tu `opencode.json`:

```json
{ "plugins": ["@dietrichgebert/ponytail"] }
```

### Comandos disponibles

| Comando | Qué hace |
|---------|----------|
| `/ponytail [lite\|full\|ultra\|off]` | Activa/ajusta la intensidad o lo apaga (default: `full`) |
| `/ponytail-review` | Revisa el diff actual (bugs, seguridad, tests, carga) |
| `/ponytail-audit` | Audita todo el repositorio |
| `/ponytail-debt` | Gestiona atajos diferidos (`shortcut:`) |
| `/ponytail-gain` | Muestra el scoreboard de impacto |
| `/ponytail-help` | Referencia rápida |

### Reglas de Ponytail

- Escribe el mínimo código que resuelva el problema.
- Reusa código existente, librería estándar o dependencias ya instaladas antes de crear algo nuevo.
- Nunca añadas una dependencia por unas pocas líneas.
- Los cambios no triviales (rama, bucle, parser, dinero, seguridad) llevan un pequeño test o assert.
- Nunca cortes: validación en límites de confianza, manejo de errores, seguridad, accesibilidad ni lo que el usuario pidió.
- Termina cada respuesta indicando qué saltaste o no revisaste, y cualquier riesgo.

### Niveles

| Nivel | Comportamiento |
|-------|----------------|
| `lite` | Construye lo pedido; nombra la opción más pequeña en una línea y deja que el usuario elija. |
| `full` | Reglas estándar de Ponytail. Valor por defecto. |
| `ultra` | Además, cuestiona la petición antes de construir. |
| `off` | Desactivado. |

## Notas

- Para cambiar la carpeta de trabajo, se debe solicitar explícitamente un cambio de directorio de sesión.
