# RESUMEN DEL SISTEMA DE TRABAJO CON IA
**Fecha:** 08 de diciembre de 2026  
**Carpeta de trabajo:** `C:\Users\David\.opencode\opencodeworkplace`  
**Repositorio GitHub:** `https://github.com/davidavitengofred-ux/literate-octo-enigma.git`  
**Rama principal:** `main`

---

## 1. Entorno y herramientas configuradas

| Elemento | Estado |
|----------|--------|
| Carpeta de trabajo | `C:\Users\David\.opencode\opencodeworkplace` (activa por defecto) |
| Git | ✅ Instalado, usuario configurado (`davidavitengofred-ux` / `davidavitengofred+zed@gmail.com`) |
| GitHub | ✅ Repositorio vinculado, push funcionando |
| Rama | `main` (renombrada de `master`) |
| OpenCode | ✅ Sesión activa, lee `agents.md` automáticamente |
| Ponytail (lazy senior dev) | ✅ Plugin instalado (v5.3.3), nivel `full` |
| `opencode browse` | ✅ Verificada (acceso a YouTube y GitHub) |
| EGM (elephant-goldfish) | ❌ No se instala directamente en OpenCode; se aplica manualmente con archivos Markdown |
| Dominio | `www.ebrozar.es` (comprado en DonDominio) — pendiente configuración DNS |

---

## 2. Archivos creados en la carpeta

### Documentación maestra (memoria compartida entre IA)
| Archivo | Función |
|---------|---------|
| `agents.md` | Filosofía de 5 reglas, protocolo de 7 pasos, estados de información, verificaciones de sesión, comandos Ponytail |
| `00_DOCUMENTO_MAESTRO.md` | Identidad, objetivo, alcance, criterios de éxito |
| `01_ESTADO_ACTUAL.md` | Dónde estamos, qué está hecho, qué falta |
| `02_PLAN_DE_FASES.md` | 7 fases con stage gates, dependencias, entregables |
| `03_REGISTRO_DECISIONES.md` | Qué se decidió, por qué, quién aprobó, decisiones pendientes |
| `04_REGISTRO_INCIDENCIAS.md` | Errores, problemas, causas, soluciones |
| `05_REGISTRO_PRUEBAS.md` | Qué se comprobó y resultados |

### Ciclo de vida por fases
| Archivo | Contenido |
|---------|-----------|
| `FASES/FASE_00_DEFINICION.md` | Fase actual: definición |
| `FASES/README.md` | Índice de todas las fases (00 a 06) |

### Configuración OpenCode
| Archivo | Contenido |
|---------|-----------|
| `opencode.json` | Plugin `@dietrichgebert/ponytail` |
| `skills/ponytail/SKILL.md` | Reglas de Ponytail |
| `.opencode/plugins/ponytail/README.md` | Instrucciones de instalación del plugin |

---

## 3. Filosofía de trabajo: 5 reglas fundamentales

1. **Un proyecto tiene un único objetivo principal y un resultado final verificable.**
2. **El proyecto se divide en fases. No se avanza a la siguiente sin cerrar y validar la anterior.**
3. **Todas las IA consultan una misma documentación de referencia (los archivos .md de este repositorio).**
4. **Los errores, las pruebas, las decisiones y los cambios quedan registrados.**
5. **Tú conservas el control.** La IA investiga, propone, desarrolla y comprueba, pero no cambia unilateralmente el objetivo.

---

## 4. Ciclo de vida por fases (stage gates)

| Fase | Objetivo | Puerta de control | Estado |
|------|----------|-------------------|--------|
| `FASE_00_DEFINICION` | Qué queremos conseguir, por qué, para quién y qué significa terminar. | Aprobación del objetivo | En curso |
| `FASE_01_INVESTIGACION` | Recopilar información, estudiar alternativas, costes, limitaciones y riesgos. | Aprobación de viabilidad | Pendiente |
| `FASE_02_DISENO` | Definir arquitectura, herramientas, procedimientos y presupuesto. | Aprobación del diseño | Pendiente |
| `FASE_03_DESARROLLO` | Ejecutar el trabajo en pequeñas tareas, documentando cada avance. | Revisión de entregables | Pendiente |
| `FASE_04_PRUEBAS` | Comprobar resultados, detectar errores, investigar causas y corregir. | No avanzar con fallos críticos | Pendiente |
| `FASE_05_VALIDACION` | Verificar que se cumplen los requisitos originales y que el resultado funciona. | Aceptación humana | Pendiente |
| `FASE_06_CIERRE` | Documentación final, copias de seguridad, instrucciones de uso y mantenimiento. | Proyecto terminado | Pendiente |

---

## 5. Protocolo de trabajo obligatorio para cada tarea

1. **Consultar**: Leer el documento maestro, estado actual, fase y decisiones anteriores.
2. **Proponer**: Explicar qué se va a hacer, por qué y qué archivos se modificarán.
3. **Autorizar**: Esperar tu aprobación cuando haya decisiones relevantes o cambios de alcance.
4. **Ejecutar**: Realizar exclusivamente las tareas autorizadas.
5. **Verificar**: Comprobar el resultado con pruebas, fuentes o evidencias.
6. **Documentar**: Actualizar estado, incidencias, decisiones y resultados.
7. **Entregar**: Explicar qué se ha conseguido, qué falta y qué autorización se necesita para continuar.

---

## 6. Estados de información

| Estado | Significado |
|--------|-------------|
| `Confirmado` | Existe evidencia suficiente. |
| `Hipótesis` | Parece posible, pero falta comprobar. |
| `Propuesta` | Solución que todavía no has aprobado. |
| `Aprobado` | Decisión aceptada expresamente por ti. |

Regla: una sugerencia de la IA nunca se convierte en decisión hasta que tú la apruebes expresamente.

---

## 7. Cómo construir las instrucciones maestras (punto 8)

No se empieza creando diez agentes especializados. Primero se desarrolla un documento:

**`PROTOCOLO_MAESTRO_DE_TRABAJO_IA.md`**

Con estas secciones:

| Apartado | Qué regula |
|----------|------------|
| Identidad | Quién eres y qué papel tiene la IA. |
| Objetivos | Qué se considera un proyecto terminado. |
| Metodología | Cómo se dividen las fases. |
| Autonomía | Qué puede hacer sin autorización. |
| Verificación | Cómo demuestra que algo funciona. |
| Incidencias | Cómo gestiona los errores. |
| Memoria | Qué archivos debe consultar y actualizar. |
| Colaboración | Cómo intercambia información entre IA. |
| Entregas | Qué debe presentar al finalizar cada tarea. |
| Aprobaciones | Cuándo debe detenerse y preguntarte. |

Después de ese protocolo saldrán las instrucciones adaptadas a cada herramienta (AGENTS.md para OpenCode/Codex, CLAUDE.md para Claude Code, INSTRUCCIONES_CHATGPT.md para ChatGPT, etc.).

**Las skills se incorporan posteriormente**, solo cuando detectemos procedimientos que repetimos (ej: skill de investigación técnica, skill de auditoría de resultados, skill de cierre de fases). Así no hay un sistema enorme que requiera más mantenimiento que el propio proyecto.

---

## 8. Proyecto A vs Proyectos B, C, D (punto 9)

Se separan dos cosas:

- **Proyecto A:** Construir tu sistema personal de colaboración con IA (esto mismo que estamos haciendo ahora). Debe quedar suficientemente terminado y probado antes de usarlo como herramienta habitual.
- **Proyectos B, C, D...:** Usar ese sistema para desarrollar tus ideas reales (como la web de servicios).

El proyecto A es este sistema de trabajo. El proyecto B sería la web de servicios `ebrozar.es`. No se mezclan.

---

## 9. Tareas pendientes

| # | Tarea | Estado |
|---|-------|--------|
| 1 | Responder las 5 preguntas para definir la web de servicios | Pendiente |
| 2 | Crear `PROTOCOLO_MAESTRO_DE_TRABAJO_IA.md` | Pendiente |
| 3 | Crear archivos adaptadores por herramienta (CLAUDE.md, etc.) | Pendiente |
| 4 | Configurar DNS de `ebrozar.es` en DonDominio (usando `opencode browse`) | Pendiente — necesitarás estar logueado en tu navegador |
| 5 | Pasar de FASE_00 a FASE_01 (aprobación de objetivo) | Pendiente |

---

## 10. Para continuar en la próxima sesión

Responde estas 5 preguntas (con tus propias palabras):

1. **¿Qué servicios quieres ofrecer en la web?**
2. **¿Para quién es la web?**
3. **¿Cómo sabrías que está terminada?**
4. **¿Qué herramientas de IA has usado ya?**
5. **¿Cuánto tiempo quieres dedicarle por semana?**

**Nada se crea hasta que tú digas "está bien, vamos con esto".**

---

## 11. Verificaciones al iniciar cada sesión

1. **Git**: `git status` y `git remote -v` deben funcionar sin errores.
2. **Rama**: Debe ser `main`, no `master`.
3. **Browser Chrome**: Extensión de OpenCode activa (`chrome://extensions/`).
4. **Leer primero**: `01_ESTADO_ACTUAL.md` y `00_DOCUMENTO_MAESTRO.md`.
