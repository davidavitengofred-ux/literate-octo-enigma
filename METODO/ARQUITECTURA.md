# Arquitectura del sistema personal de IA

> **Versión:** 2.0 · **Fecha:** 2026-12-08 · **Titular:** David
> **Condición de diseño:** resolver un problema de organización, no montar una infraestructura
> tecnológica complicada.
>
> El proceso (fases, gates y protocolo) está en [`METODO_DE_TRABAJO.md`](METODO_DE_TRABAJO.md).
> Aquí se define **quién hace qué, qué memoria existe y qué puede decidir cada IA**.

---

## 1. Principios

1. **Cuatro capas, ni una más.** Si una capa no resuelve un problema real, se elimina.
2. **El cerebro es una función, no un producto.** Cualquier IA puede ocuparlo leyendo los documentos
   aprobados; no hay «la IA del sistema».
3. **La autoridad está en los documentos, no en la memoria de una IA.**
4. **Proveedor independiente.** Cambiar de IA no cambia el método ni la memoria.
5. **Gratis, sin programar y multiplataforma.** Markdown, un navegador y una IA con plan gratuito.
6. **Progresivo.** Se empieza por lo mínimo y se añade complejidad solo cuando la anterior pasa sus
   pruebas.
7. **Las herramientas son medios, no obligaciones.** Cada una es una función recomendada; si deja de
   aportar valor, se elimina sin alterar la arquitectura.

---

## 2. Las cuatro capas

```
+-------------------------------------------------------------+
|  CAPA 4 · CONTROL HUMANO                                    |
|  David: aprueba objetivos, gates, cambios y resultados      |
+-------------------------------------------------------------+
|  CAPA 3 · MEMORIA CENTRAL                                   |
|  Documentación compartida: objetivo, estado, decisiones,    |
|  incidencias, pruebas e instrucciones                       |
+-------------------------------------------------------------+
|  CAPA 2 · EQUIPO DE ESPECIALISTAS                           |
|  Investigador · Desarrollador · Auditor · Documentalista    |
+-------------------------------------------------------------+
|  CAPA 1 · CEREBRO COORDINADOR                               |
|  Interpreta, planifica, asigna, controla y pide aprobación  |
+-------------------------------------------------------------+
```

No son programas ni servidores: son **funciones** que se reparten entre una o varias IA y David.

---

## 3. Capa 1 · Cerebro coordinador

**Qué hace**

- Interpreta el objetivo aprobado y lo descompone en fases y tareas.
- Asigna cada tarea al especialista adecuado y comprueba que se cierra.
- Mantiene el plan, el estado y las puertas de fase.
- Prepara la propuesta y el informe de continuidad de cada sesión.
- Pide aprobación cuando toca y **se detiene** si no la tiene.

**Qué no hace**

- No aprueba objetivos, fases ni cambios de alcance.
- No decide en nombre de David.
- No sustituye al auditor en la validación crítica.

**Cómo se encarna:** hoy, la sesión de DSH; mañana, cualquier IA que lea `AGENTS.md`, este método y
los documentos del proyecto.

---

## 4. Capa 2 · Especialistas

| Rol | Misión | Entregable | Límite |
|---|---|---|---|
| **Investigador** | Buscar, comparar fuentes, estimar alternativas, costes y riesgos. | Informe con fuentes citadas. | No diseña ni da por buena la solución. |
| **Desarrollador** | Construir, ejecutar y documentar dentro de lo autorizado. | Entregable verificable. | No cambia alcance ni diseño aprobado. |
| **Auditor** | Buscar fallos en entregables, pruebas y conclusiones. | Incidencias y veredicto. | No confirma por cortesía; no arregla por su cuenta. |
| **Documentalista** | Mantener estado, decisiones, incidencias y pruebas al día. | Memoria actualizada. | No decide ni valida nada. |

Reglas:

- Quien ejerce un rol **lo dice**.
- Un especialista **no se audita a sí mismo** en una validación crítica: el auditor usa contexto
  fresco (otra sesión o un subagente independiente).
- Quien encuentra un fallo lo registra y propone; no lo arregla sin autorización.
- Si no hay especialista disponible, el coordinador puede hacer el trabajo, pero lo declara.

---

## 5. Capa 3 · Memoria

### Tres memorias distintas

| Memoria | Contenido | Duración | Dónde vive |
|---|---|---|---|
| **Permanente** | Normas, preferencias y metodología. | Todos los proyectos. | `AGENTS.md` y `METODO/`. |
| **Del proyecto** | Objetivo, decisiones, estado y documentación. | Mientras exista el proyecto. | `PROYECTOS/<NOMBRE>/`. |
| **De sesión** | Qué estamos haciendo y qué queda pendiente. | Hasta la siguiente sesión. | Informe de continuidad + `01_ESTADO_ACTUAL.md`. |

La memoria documental es la referencia común de las tres.

### Dónde se guarda

- Una **carpeta principal** en el ordenador, versionada con git.
- Una **copia externa** en almacenamiento en la nube.
- Nada de agentes locales ni sistemas pesados: el equipo (8 GB de RAM) debe reservar memoria para el
  navegador.

### Precaución: sincronizar no es una copia de seguridad

Si un archivo se borra o se corrompe, la sincronización propaga el daño a la nube. Por eso:

- El historial de git permite recuperar cualquier versión.
- Antes de cada gate se guarda un ZIP en `RESPALDOS/`.
- Una copia sincronizada **nunca** sustituye a una copia versionada e independiente.

### Reglas

- Una sola fuente de verdad: si dos documentos discrepan, manda el estado comprobado.
- Append-only: no se reescribe la historia.
- Todo dato relevante lleva su estado: `[CONFIRMADO]`, `[HIPÓTESIS]`, `[PROPUESTA]`, `[APROBADO]`.

---

## 6. Capa 4 · Control humano

David aprueba el objetivo, cada gate, los cambios de alcance, diseño o presupuesto, y el cierre.
La aprobación es explícita y queda registrada con fecha y cita.

Los permisos de la IA se organizan en tres niveles (detalle en
[`METODO_DE_TRABAJO.md` §11](METODO_DE_TRABAJO.md#11-niveles-de-autonomía)):

- **Verde**: investigar, leer, organizar, preparar borradores, proponer y comprobar sin daño.
- **Ámbar**: tocar documentos maestros, decisiones aprobadas, diseño, presupuesto, herramientas o
  fase; requiere aprobación.
- **Rojo**: compras, comunicaciones externas, publicación, borrado de documentación o respaldos,
  datos privados y acciones irreversibles; prohibido sin autorización expresa.

Una IA puede **preparar** una modificación de un documento para que David la revise, pero no puede
darla por aprobada por el hecho de haberla escrito.

---

## 7. Construcción por versiones

| Versión | Contenido | Criterio de aceptación |
|---|---|---|
| **V1 · Sistema básico** | Documentación maestra, normas, estado, fases, aprobaciones y registros. | Iniciar un proyecto con una IA y continuarlo con otra recuperando el estado sin reconstruir el contexto. |
| **V2 · Colaboración** | Instrucciones por plataforma, coordinador y especialistas, traspaso de tareas, auditoría independiente. | Varias IA colaboran sin contradecirse ni duplicar trabajo. |
| **V3 · Skills** | Investigación, verificación, desarrollo, diagnóstico y documentación como procedimientos reutilizables. | Una tarea repetitiva se ejecuta igual de bien dos veces con el mismo procedimiento. |
| **V4 · Automatización** | Traspasos, actualización controlada de documentación, flujos y recordatorios. | El trabajo administrativo baja sin perder trazabilidad. |
| **V5 · Sistema avanzado** | Agentes especializados, herramientas conectadas, supervisión cruzada y automatizaciones complejas. | El entorno sirve para proyectos distintos sin rehacerlo. |

**Regla:** no se pasa de versión por calendario, sino cuando la anterior supera sus pruebas.

---

## 8. Independencia de proveedor

**Viaja:** los documentos, el protocolo y las plantillas (Markdown).

**No viaja:** la memoria interna de una IA, su historial de conversación y sus atajos propios.

**Prueba de continuidad:** una IA nueva debe responder leyendo el paquete de documentos:
¿qué se quiere conseguir?, ¿dónde estamos?, ¿qué está aprobado?, ¿qué falta y qué no puedo tocar?
Si no puede, falta memoria.

---

## 9. Herramientas de apoyo

Opcionales y sustituibles. Ninguna es el gestor del proyecto.

| Herramienta | Función | Límite |
|---|---|---|
| **NotebookLM** | Biblioteca de conocimiento: consultar manuales, estudiar documentación, contrastar con las fuentes aportadas y preparar resúmenes técnicos. | Apoyo documental; no gestiona el proyecto ni decide. |
| `web_search` / `web_fetch` | Buscar y leer fuentes actuales. | Se citan las URL. |
| `pwsh` | Comprobar resultados y ejecutar pruebas. | Nada destructivo sin permiso. |
| Git | Versionar y recuperar. | Sin `push` ni reescritura de historia sin permiso. |
| **Gemini / DeepSeek / GPT / Perplexity** | Segunda opinión y búsqueda con fuentes. | Se cita la fuente; nada privado. |

Inventario y fichas: [`POLITICA_HERRAMIENTAS.md`](POLITICA_HERRAMIENTAS.md). El PC es centro
documental; la inteligencia se ejecuta en servicios externos, sin modelos locales al principio.

Los tres entornos (DSH, OpenCode y Pi) se sincronizan según
[`SINCRONIZACION_ENTORNOS.md`](SINCRONIZACION_ENTORNOS.md): al menos una revisión por ventana de
domingo a jueves, y siempre que David lo pida.

**Regla de incorporación:** toda herramienta nueva debe justificar qué problema resuelve, cuánto
cuesta mantenerla y qué alternativa gratuita existe. Si deja de aportar valor, se retira sin tocar la
arquitectura.

---

## 10. Límites y riesgos conocidos

- **El coordinador tiende a decidir de más.** Se corrige con el protocolo, los gates y un auditor
  independiente.
- **La memoria se desactualiza.** Se corrige con el documentalista y con la regla de que el estado
  refleja lo comprobado.
- **Fingir roles no crea independencia.** Para auditar en serio hace falta contexto fresco.
- **No es un sistema multiagente automático.** Es una organización con IA: simple, barata y
  revisable.
- **La autoridad no se delega.** Ninguna capa aprueba en lugar de David.
