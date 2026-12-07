# 05_REGISTRO_PRUEBAS.md

## Pruebas realizadas

| # | Fecha | Qué se comprobó | Método | Resultado | Estado |
|---|-------|-----------------|--------|-----------|--------|
| 1 | 2026-12-07 | `git --version` | Terminal | `git version 2.56.1.windows.2` | Confirmado |
| 2 | 2026-12-07 | `git status` | Terminal | `On branch master`, working tree clean | Confirmado |
| 3 | 2026-12-07 | `git remote -v` | Terminal | `origin` → `https://github.com/davidavitengofred-ux/literate-octo-enigma.git` | Confirmado |
| 4 | 2026-12-07 | `git push origin master` | Terminal | `Everything up-to-date` | Confirmado |
| 5 | 2026-12-07 | `opencode plugin list` | Terminal | `ponytail 5.3.3 @dietrichgebert/ponytail` | Confirmado |
| 6 | 2026-12-07 | `opencode browse` → YouTube | Navegador automatizado | Página cargada (HTTP 200) | Confirmado |
| 7 | 2026-12-07 | `opencode browse` → GitHub | Navegador automatizado | Página cargada (HTTP 200) | Confirmado |

## Cómo registrar una prueba

Cuando se compruebe algo (código, configuración, conexión, resultado de tarea):

1. Añadir una fila a esta tabla con: número, fecha, qué se comprobó, método, resultado y estado (Confirmado / Fallido / Pendiente).
2. Si el resultado es Fallido, abrir una incidencia en `04_REGISTRO_INCIDENCIAS.md`.
