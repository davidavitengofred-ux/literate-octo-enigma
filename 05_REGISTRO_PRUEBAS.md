# 05_REGISTRO_PRUEBAS

## Pruebas realizadas

| # | Fecha | Qué se comprobó | Método | Resultado | Estado |
|---|-------|-----------------|--------|-----------|--------|
| 1 | 2026-12-07 | `git --version` | Terminal | `git version 2.56.1.windows.2` | Confirmado |
| 2 | 2026-12-07 | `git status` | Terminal | Working tree clean | Confirmado |
| 3 | 2026-12-07 | `git remote -v` | Terminal | `origin` → GitHub correcto | Confirmado |
| 4 | 2026-12-07 | `git push` | Terminal | `Everything up-to-date` | Confirmado |
| 5 | 2026-12-07 | `opencode plugin list` | Terminal | `ponytail 5.3.3` instalado | Confirmado |
| 6 | 2026-12-07 | `opencode browse` → YouTube | Navegador | HTTP 200 | Confirmado |
| 7 | 2026-12-07 | `opencode browse` → GitHub | Navegador | HTTP 200 | Confirmado |
| 8 | 2026-12-08 | Rama renombrada `master` → `main` | Terminal | Rama `main` trackeada en GitHub | Confirmado |
| 9 | 2026-12-08 | `opencode browse` → Google Maps | Navegador | Búsqueda ejecutada, 8 empresas visibles | Confirmado |
| 10 | 2026-12-09 | Creación de `PROTOCOLO_MAESTRO_DE_TRABAJO_IA.md` | Escritura | Archivo creado con 14 apartados | Confirmado |
| 11 | 2026-12-09 | Integración de arquitectura 4 capas en archivos maestros | Edición | 4 archivos actualizados | Confirmado |
| 12 | 2026-12-09 | Commit y push a GitHub | Terminal | `ec6f517` sincronizado | Confirmado |
| 13 | 2026-12-09 | Investigación 4 repos GitHub (auto-ontology, ponytail, graphify, agentskills) | opencode browse | 4 repos analizados, READMEs leídos, 4 pestañas cerradas | Confirmado |
| 14 | 2026-12-09 | Integración de brief de Pi como Proyecto B | Lectura + escritura | 3 archivos creados en `PROYECTO_B_WEB_SERVICIOS/`, coherencia verificada | Confirmado |
| 15 | 2026-12-09 | Lectura de resumen D: y clarificación de rutas | Lectura + escritura | Resumen leído, proyecto Astro confirmado como abandonado, docs actualizados | Confirmado |

## Cómo registrar una prueba

1. Añadir fila: número, fecha, qué se comprobó, método, resultado, estado.
2. Si el resultado es Fallido, abrir incidencia en `04_REGISTRO_INCIDENCIAS.md`.
