# Método de trabajo — índice

> Método común para todos los proyectos que se trabajen en `C:\Users\David\.dsh\dshworkplace`,
> con DSH.
> **Un solo método; lo único que cambia es cómo se le dan las instrucciones a cada herramienta.**

## Qué hay aquí

| Archivo | Función |
|---|---|
| `README.md` | Este índice: qué es, cómo se usa y por dónde empezar. |
| [`METODO_DE_TRABAJO.md`](METODO_DE_TRABAJO.md) | Documento maestro del método: reglas, fases, gates, roles, estados, integración con DSH. |
| [`ARQUITECTURA.md`](ARQUITECTURA.md) | Las cuatro capas (cerebro, especialistas, memoria, control humano) y la independencia de proveedor. |
| [`PROTOCOLO_DE_TAREA.md`](PROTOCOLO_DE_TAREA.md) | Checklist obligatorio de cada tarea (7 pasos) y plantillas de propuesta, aprobación y cierre. |
| [`SINCRONIZACION_ENTORNOS.md`](SINCRONIZACION_ENTORNOS.md) | Revisión periódica de los tres entornos (DSH, OpenCode y Pi) y fuentes externas. |
| [`PROTOCOLO_INCIDENCIAS.md`](PROTOCOLO_INCIDENCIAS.md) | Los ocho pasos ante un error y la regla de la decisión equivocada. |
| [`SKILLS.md`](SKILLS.md) | Procedimientos en dos niveles: general y por plataforma. |
| [`POLITICA_HERRAMIENTAS.md`](POLITICA_HERRAMIENTAS.md) | Cuándo incorporar cada herramienta y ficha obligatoria. |
| [`SEGURIDAD_DOCUMENTOS.md`](SEGURIDAD_DOCUMENTOS.md) | Permisos por acción, versiones, propuestas con antes/después y datos sensibles. |
| [`CHARLAS.md`](CHARLAS.md) | Lectura semanal de las ideas del proyecto y cómo guardar un prompt como charla. |
| [`../MAPA_REPOSITORIO.md`](../MAPA_REPOSITORIO.md) | Mapa del repositorio compartido: zonas, dueños y qué es canónico. |
| [`TAREAS.md`](../TAREAS.md) | Tablero común de tareas de todos los proyectos. |
| `PLANTILLAS/` | Plantillas para crear la documentación de un proyecto. |
| `NUEVO_PROYECTO.ps1` | Script que crea la estructura y los documentos de un proyecto nuevo a partir de las plantillas. |

## Orden de lectura (si eres una IA y empiezas una sesión)

1. `AGENTS.md` de la raíz: quién es David, entorno y reglas generales.
2. `METODO/METODO_DE_TRABAJO.md`: el método.
3. `METODO/ARQUITECTURA.md`: cómo se organiza (cerebro, especialistas, memoria y control).
4. `METODO/PROTOCOLO_DE_TAREA.md`: el protocolo que debes seguir en cada tarea.
5. Si la tarea pertenece a un proyecto: `PROYECTOS/<PROYECTO>/00_DOCUMENTO_MAESTRO.md`,
   `01_ESTADO_ACTUAL.md`, el archivo de la fase en curso y los registros afectados.

No propongas trabajo sobre un proyecto hasta haber leído esos cinco puntos.

## Reglas mínimas (resumen)

1. **Un objetivo por proyecto** y un resultado final verificable.
2. **Fases con puerta**: no se pasa a la siguiente sin cerrar, documentar y que David apruebe.
3. **Una sola documentación de referencia**, leída por DSH; sin copias paralelas de la verdad.
4. **Todo queda registrado**: decisiones, incidencias, pruebas y cambios.
5. **David conserva el control**: la IA investiga, propone, ejecuta y comprueba, pero no cambia
   el objetivo, el alcance ni el presupuesto por su cuenta, ni implementa una propuesta sin
   aprobación explícita.
6. `01_ESTADO_ACTUAL.md` refleja lo que está hecho y comprobado, no lo que estaba previsto.

## Crear un proyecto nuevo

```powershell
pwsh -File "C:\Users\David\.dsh\dshworkplace\METODO\NUEVO_PROYECTO.ps1" -Nombre "MI_PROYECTO"
```

Crea `PROYECTOS/MI_PROYECTO/` con lo imprescindible (documento maestro, estado actual, plan de
fases, `AGENTS.md` del proyecto y la fase 0). Opciones:

- `-Registros`: añade también los registros de decisiones, incidencias y pruebas.
- `-Historial`: añade `HISTORIAL_SESIONES.md` (registro acumulativo de sesiones).
- `-TodasLasFases`: crea las siete fichas de fase de una vez.
- `-RutaDestino`: crea el proyecto en otra carpeta distinta de `PROYECTOS/`.

Después:

1. Rellena `00_DOCUMENTO_MAESTRO.md` (objetivo, resultado verificable, alcance, criterios de éxito).
2. Pide aprobación del objetivo (**gate G0**) y regístrala en `03_REGISTRO_DECISIONES.md`.
3. Rellena `02_PLAN_DE_FASES.md` y empieza la fase 1.

## Historial del método

| Versión | Fecha | Cambio |
|---|---|---|
| 1.0 | 2026-12-08 | Primera versión: cinco reglas, siete fases con gates, estructura documental, protocolo de tarea e integración con DSH. |
| 1.1 | 2026-12-08 | Se retiran los adaptadores de Claude Code, ChatGPT y Gemini: DSH es la única herramienta y `AGENTS.md` la única puerta de entrada. |
| 1.2 | 2026-12-08 | Se integra la arquitectura de cuatro capas (cerebro coordinador, especialistas, memoria y control humano), con el coordinador como función independiente del proveedor. |
| 1.3 | 2026-12-08 | Se añaden las tres memorias (permanente, de proyecto y de sesión), los niveles de autonomía verde/ámbar/rojo, el informe de continuidad, la regla de foco, las versiones V1–V5 y NotebookLM como apoyo documental. |
| 1.4 | 2026-12-08 | Se añaden el checklist de arranque de sesión, la revisión mínima del auditor, la regla «skill-first» y el `HISTORIAL_SESIONES.md` opcional. Se crea el proyecto `WEB_SERVICIOS` desde el brief de Pi. |
| 1.5 | 2026-12-08 | Se añade la sincronización de los tres entornos (ventana domingo–jueves o a petición), con registro propio y fuentes externas (LM Studio, Gemini, DeepSeek, GPT, Perplexity). |
| 1.6 | 2026-12-08 | Se añaden el tablero único de tareas, el protocolo de incidencias, las skills en dos niveles y la política de herramientas. |
| 1.7 | 2026-12-08 | Se añade la seguridad documental y se fija el equipo como centro documental ligero (sin modelos locales al principio). LM Studio queda aparcado. |
| 1.8 | 2026-12-08 | Se añade la comprobación de arranque del remoto de GitHub y de los plugins y skills acordados. |
| 1.9 | 2026-12-08 | Se añaden las charlas: lectura semanal de ideas y guardado de prompts como `charla_AAAAMMDD_HHMM.txt`. |
| 1.10 | 2026-12-08 | Push automático tras cada commit y visión de producto de `WEB_SERVICIOS`: plantilla replicable y tienda online como fase posterior. |

Cualquier cambio en el método se propone como una decisión más y necesita la aprobación de David.
