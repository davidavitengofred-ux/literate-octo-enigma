# Mapa del repositorio

> **Repositorio compartido por los tres entornos** (DSH, Pi y OpenCode). Se sincroniza a
> `https://github.com/davidavitengofred-ux/literate-octo-enigma.git`.
> **Regla de oro: aquí no se borra nada.** Se ordena con este mapa, se añade y se marca lo que es
> canónico y lo que es histórico. Es un caos ordenado a propósito.

## 1. Zonas y dueño

| Zona | Dueño | Qué es |
|---|---|---|
| `AGENTS.md` | DSH | Reglas del entorno DSH. |
| `METODO/` | DSH | Método, arquitectura, protocolos, plantillas, verificación de git. |
| `PROYECTOS/` | DSH | Proyectos de DSH (`WEB_SERVICIOS`). |
| `TAREAS.md` | DSH | Tablero único de tareas. |
| `00_DOCUMENTO_MAESTRO.md` … `05_REGISTRO_PRUEBAS.md` | Pi | Memoria del proyecto de Pi (documentos raíz). |
| `FASES/` | Pi | Fichas de fase del sistema de Pi. |
| `PROTOCOLO_MAESTRO_DE_TRABAJO_IA.md` | Pi | Protocolo consolidado (v2.0). |
| `SKILLS/` | Pi | Procedimientos generales en Markdown. |
| `charlas/` | Pi | Ideas en `.txt` (lectura semanal, append-only). |
| `memoria/` | Pi | Índice y memoria del entorno Pi. |
| `pagina web servicios/` | Pi | Proyecto web original (HTML/CSS y notas). |
| `PROYECTO_B_WEB_SERVICIOS/` | Pi | Copia del proyecto web en formato Pi. |
| `RESUMEN_*.md`, `HISTORIAL_SESIONES.md`, `PLUGINS_SKILLS_ACTIVOS.md` | Pi | Resúmenes y estado del sistema de Pi. |
| `INVESTIGACION_HERRAMIENTAS_GITHUB.md`, `REFERENCIA_SISTEMAS_OTROS_ENTORNOS.md`, `SINCRONIZACION_MULTI_ENTORNO.md` | Pi | Investigación y referencias de Pi. |
| `.opencode/`, `opencode.json` | OpenCode | Configuración y plugin Ponytail. |
| `buscar_empresas_reparacion.js`, `error_google.png` | Pi | Restos de trabajo (no canónicos). |

## 2. Qué es canónico y qué es histórico

- **Canónico para DSH:** `AGENTS.md`, `METODO/`, `PROYECTOS/`, `TAREAS.md`.
- **Canónico para Pi:** `PROTOCOLO_MAESTRO_DE_TRABAJO_IA.md`, `00`–`05`, `FASES/`, `SKILLS/`,
  `charlas/`, `memoria/`.
- **Proyecto web:**
  - `PROYECTOS/WEB_SERVICIOS/` (DSH) es la versión con G0 aprobado y tablero.
  - `pagina web servicios/` y `PROYECTO_B_WEB_SERVICIOS/` son la versión de Pi y su copia.
  - Las tres se leen; **no se borra ninguna**.
- **Histórico:** resúmenes, investigaciones y restos (`RESUMEN_*`, `error_google.png`, etc.).

## 3. Reglas para no romper el caos

1. **No borrar ni mover** archivos de otra zona. Si algo sobra, se marca aquí; no se elimina.
2. **Un dueño por zona:** cada entorno edita lo suyo; los demás leen.
3. **Antes de escribir:** `git pull --no-rebase` (o el script de verificación) para no pisar a otro.
4. **Después de escribir:** commit y push automático.
5. **Conflictos:** gana el dueño de la zona; el otro se adapta.
6. **Mayúsculas:** en Windows `AGENTS.md` y `agents.md` son el mismo archivo. Solo se admite
   `AGENTS.md`; los demás entornos no deben subir `agents.md`.
7. **Charlas:** solo se añaden; nunca se editan ni se borran.

## 4. Cómo se ordena sin borrar

- Este mapa es el índice. Si aparece algo nuevo, se añade aquí una fila.
- Lo que se repite se anota como «duplicado conocido» y se deja; el dueño decide cuándo unificarlo.
- Lo que ya no se usa se marca como `[HISTÓRICO]`, no se elimina.
- Al final de cada revisión de sincronización se comprueba que el mapa sigue siendo cierto.
