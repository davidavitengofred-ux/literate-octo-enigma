# agents.md

## Carpeta de trabajo por defecto

**`C:\Users\David\.opencode\opencodeworkplace`**

Todas las operaciones de lectura, escritura y exploración de archivos se realizan dentro de esta carpeta a menos que se indique explícitamente otra ruta.

---

## Filosofía de trabajo: 5 reglas fundamentales

1. **Un proyecto tiene un único objetivo principal y un resultado final verificable.**
2. **El proyecto se divide en fases. No se avanza a la siguiente sin cerrar y validar la anterior.**
3. **Todas las IA consultan una misma documentación de referencia (los archivos .md de este repositorio).**
4. **Los errores, las pruebas, las decisiones y los cambios quedan registrados.**
5. **Tú conservas el control.** La IA investiga, propone, desarrolla y comprueba, pero no cambia unilateralmente el objetivo. La IA es una colaboradora técnica, no la directora del proyecto.

---

## Estructura de documentación del proyecto

| Archivo | Función |
|---------|---------|
| `00_DOCUMENTO_MAESTRO.md` | Identidad, objetivo, alcance y criterios de éxito. Qué estamos construyendo. |
| `01_ESTADO_ACTUAL.md` | Dónde nos hemos quedado, qué está terminado y qué falta. Refleja la realidad, no el plan. |
| `02_PLAN_DE_FASES.md` | Etapas, dependencias, entregables y aprobaciones. |
| `03_REGISTRO_DECISIONES.md` | Qué se decidió, por qué y quién lo aprobó. |
| `04_REGISTRO_INCIDENCIAS.md` | Errores, problemas, causas, soluciones y pruebas. |
| `05_REGISTRO_PRUEBAS.md` | Qué se ha comprobado y cuáles han sido los resultados. |
| `FASES/FASE_XX_*.md` | Detalle de cada fase del ciclo de vida. |

---

## Ciclo de vida por fases (stage gates)

| Fase | Objetivo | Puerta de control |
|------|----------|-------------------|
| `FASE_00_DEFINICION` | Qué queremos conseguir, por qué, para quién y qué significa terminar. | Aprobación del objetivo |
| `FASE_01_INVESTIGACION` | Recopilar información, estudiar alternativas, costes, limitaciones y riesgos. | Aprobación de viabilidad |
| `FASE_02_DISENO` | Definir arquitectura, herramientas, procedimientos y presupuesto. | Aprobación del diseño |
| `FASE_03_DESARROLLO` | Ejecutar el trabajo en pequeñas tareas, documentando cada avance. | Revisión de entregables |
| `FASE_04_PRUEBAS` | Comprobar resultados, detectar errores, investigar causas y corregir. | No avanzar con fallos críticos |
| `FASE_05_VALIDACION` | Verificar que se cumplen los requisitos originales y que el resultado funciona. | Aceptación humana |
| `FASE_06_CIERRE` | Documentación final, copias de seguridad, instrucciones de uso y mantenimiento. | Proyecto terminado |

Si aparece un problema en cualquier fase, no se reinicia el proyecto: se abre una incidencia (`04_REGISTRO_INCIDENCIAS.md`), se analiza, se propone solución, se prueba y se documenta. Si la solución obliga a modificar el diseño, se vuelve a la fase correspondiente y se solicita aprobación.

---

## Protocolo de trabajo obligatorio para cada tarea

1. **Consultar**: Leer el documento maestro, estado actual, fase y decisiones anteriores.
2. **Proponer**: Explicar qué se va a hacer, por qué y qué archivos se modificarán.
3. **Autorizar**: Esperar tu aprobación cuando haya decisiones relevantes o cambios de alcance.
4. **Ejecutar**: Realizar exclusivamente las tareas autorizadas.
5. **Verificar**: Comprobar el resultado con pruebas, fuentes o evidencias.
6. **Documentar**: Actualizar estado, incidencias, decisiones y resultados.
7. **Entregar**: Explicar qué se ha conseguido, qué falta y qué autorización se necesita para continuar.

---

## Estados de información

| Estado | Significado |
|--------|-------------|
| `Confirmado` | Existe evidencia suficiente. |
| `Hipótesis` | Parece posible, pero falta comprobar. |
| `Propuesta` | Solución que todavía no has aprobado. |
| `Aprobado` | Decisión aceptada expresamente por ti. |

Regla: una sugerencia de la IA nunca se convierte en decisión hasta que tú la apruebes expresamente.

---

## Ponytail - Lazy senior dev mode

Ponytail está instalado y activo en este proyecto. Nivel por defecto: `full`.

| Comando | Qué hace |
|---------|----------|
| `/ponytail [lite\|full\|ultra\|off]` | Activa/ajusta la intensidad o lo apaga |
| `/ponytail-review` | Revisa el diff actual (bugs, seguridad, tests, carga) |
| `/ponytail-audit` | Audita todo el repositorio |
| `/ponytail-debt` | Gestiona atajos diferidos (`shortcut:`) |
| `/ponytail-gain` | Muestra el scoreboard de impacto |
| `/ponytail-help` | Referencia rápida |

---

## Verificaciones al iniciar cada sesión

1. **Git**: `git status` y `git remote -v` deben funcionar sin errores.
2. **GitHub**: `gh auth status` o `ssh -T git@github.com` deben estar autenticados.
3. **Browser Chrome**: La extensión de OpenCode debe estar activa en Google Chrome (`chrome://extensions/`).

---

## Arquitectura del sistema (4 capas)

1. **Cerebro Coordinador** — Función (no IA concreta): interpreta objetivos, organiza fases, asigna tareas, controla avances y solicita aprobaciones. Puede ser ChatGPT, Claude, OpenCode u otra IA.
2. **Equipo de especialistas** — Investigador, Desarrollador, Auditor, Documentalista. Una misma IA puede desempeñar varios roles.
3. **Memoria central** — Archivos `.md` del repositorio (00 a 05, FASES/, HISTORIAL_SESIONES.md).
4. **Control humano** — El usuario aprueba objetivos, decisiones importantes, cambios y resultados finales.

El protocolo completo está en: `PROTOCOLO_MAESTRO_DE_TRABAJO_IA.md`

---

## Notas

- Para cambiar la carpeta de trabajo, se debe solicitar explícitamente un cambio de directorio de sesión.
- Los archivos `.md` son la memoria documental del proyecto. No dependemos de que una IA recuerde conversaciones previas.
