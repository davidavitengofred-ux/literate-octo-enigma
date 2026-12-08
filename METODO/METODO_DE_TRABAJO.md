# Método de trabajo por fases

> **Versión:** 1.10 · **Fecha:** 2026-12-08 · **Titular:** David
> **Ámbito:** todos los proyectos de `C:\Users\David\.dsh\dshworkplace`, con cualquier IA.
> Este documento es la referencia única. Si otro documento o una herramienta dice algo distinto,
> manda este.

---

## 1. Qué es y qué no es

Es el conjunto de reglas con las que se decide **qué se hace, en qué orden, con qué evidencia y
quién lo aprueba**. Se construye primero el método y después se adaptan las IA a él; no al revés.

- **Sí es:** método, protocolo y plantillas para cualquier proyecto (software, documentos,
  instalaciones, compras, investigación…).
- **No es:** un proyecto concreto, un equipo de agentes ni una herramienta. Los agentes, skills y
  plugins son medios que se añaden **cuando el trabajo demuestra que hacen falta**.

La regla de oro: **la IA es una colaboradora técnica que trabaja conforme a reglas aprobadas; nunca
la directora del proyecto.**

---

## 2. Las cinco reglas fundamentales

### R1. Un proyecto tiene un único objetivo principal y un resultado final verificable

- El objetivo cabe en una frase, sin «y también».
- El resultado final se describe de forma que se pueda comprobar: qué existe, dónde, cómo se prueba
  y qué tiene que cumplir para considerarse terminado.
- Si durante el proyecto aparecen objetivos nuevos, se convierten en un proyecto aparte o en una
  decisión explícita de David (**nunca en un desvío silencioso**).

### R2. El proyecto se divide en fases y no se avanza sin cerrar y validar la anterior

Cada fase termina con un entregable, una evidencia y una aprobación registrada. Eso es un
**stage gate**. Una fase cerrada sin gate aprobado no está cerrada.

### R3. Todas las IA consultan la misma documentación de referencia

Una sola documentación maestra por proyecto. En DSH, `AGENTS.md` (el de la carpeta de trabajo y el
del proyecto) remite a ella y fija las reglas de la sesión. No se mantienen copias de la verdad en
otras herramientas ni documentos paralelos.

### R4. Errores, pruebas, decisiones y cambios quedan registrados

- Decisiones → `03_REGISTRO_DECISIONES.md`.
- Fallos y problemas → `04_REGISTRO_INCIDENCIAS.md`.
- Comprobaciones → `05_REGISTRO_PRUEBAS.md`.
- Cambios de estado → `01_ESTADO_ACTUAL.md`.

Los registros son **append-only**: no se borra ni se reescribe la historia; si algo se corrige, se
añade una entrada nueva que referencia la anterior.

### R5. David conserva el control

La IA investiga, propone, desarrolla y comprueba. **No cambia unilateralmente** el objetivo, el
alcance, las restricciones, el presupuesto, el diseño aprobado ni el propio método. Tampoco decide
en su nombre cosas que requieran su criterio.

---

## 3. Arquitectura y roles

La organización se describe en [`ARQUITECTURA.md`](ARQUITECTURA.md): cuatro capas y cuatro roles de
especialista (investigador, desarrollador, auditor y documentalista).

Reglas que no se negocian:

- El coordinador no aprueba: reparte, comprueba y pide permiso.
- Cada tarea declara qué rol la ejecuta.
- Un especialista no se audita a sí mismo en una validación crítica: el auditor usa contexto fresco.
- Quien encuentra un fallo lo registra y propone; no lo arregla sin autorización.
- Si no hay especialista, el coordinador puede hacer el trabajo, pero lo declara.

---

## 4. Ciclo de vida y puertas de fase

| # | Fase | Objetivo | Entregable que se aprueba | Gate |
|---|---|---|---|---|
| 0 | Definición | Qué, por qué, para quién y qué significa terminar. | `00_DOCUMENTO_MAESTRO.md` completo | **G0 · Aprobación del objetivo** |
| 1 | Investigación y viabilidad | Recopilar información, estudiar alternativas, costes, límites y riesgos. | Informe de viabilidad y fuentes | **G1 · Aprobación de viabilidad** |
| 2 | Diseño y planificación | Arquitectura, materiales, herramientas, procedimientos y presupuesto. | Diseño + `02_PLAN_DE_FASES.md` | **G2 · Aprobación del diseño** |
| 3 | Desarrollo o construcción | Ejecutar en tareas pequeñas, documentando cada avance. | Entregables parciales verificados | **G3 · Revisión de entregables** |
| 4 | Pruebas y corrección | Comprobar, detectar errores, analizar causas y corregir. | `05_REGISTRO_PRUEBAS.md` + incidencias resueltas | **G4 · Sin fallos críticos** |
| 5 | Validación | Verificar que se cumplen los requisitos originales y que funciona. | Informe de validación | **G5 · Aceptación humana** |
| 6 | Cierre y mantenimiento | Documentación final, copias de seguridad, instrucciones de uso. | Paquete final y copia de seguridad | **G6 · Proyecto terminado** |

### Qué significa aprobar una fase

Un gate se aprueba cuando se cumplen las cuatro condiciones:

1. El entregable existe y está en su sitio.
2. La evidencia está registrada (prueba, fuente, captura o comprobación reproducible).
3. Lo que no se ha podido cerrar está documentado como incidencia o pendiente.
4. David dice **«aprobado»** de forma explícita y queda registrado con fecha, decisión y cita.

### Qué pasa si no se aprueba

- Se registra el motivo y los cambios pedidos.
- Se corrige lo necesario y se vuelve a presentar **el mismo gate**, no se improvisa otro.
- Si la corrección obliga a cambiar el diseño, se vuelve a la fase correspondiente con una decisión
  nueva y su aprobación.

### El error no es un fracaso

Un fallo en la fase 4 no reinicia el proyecto: **abre una incidencia**. Se analiza la causa, se
propone una solución, se prueba y se documenta. Solo si la solución cambia algo aprobado se vuelve
al gate afectado y se pide permiso. Así se evita que cada error obligue a empezar de nuevo.

---

## 5. Estructura documental de cada proyecto

```
PROYECTOS/NOMBRE_DEL_PROYECTO/
  AGENTS.md                     Normas de trabajo para DSH en este proyecto.
  00_DOCUMENTO_MAESTRO.md       Identidad, objetivo, alcance y criterios de éxito.
  01_ESTADO_ACTUAL.md           Dónde estamos: hecho, en curso, siguiente y bloqueos.
  02_PLAN_DE_FASES.md           Etapas, dependencias, entregables y aprobaciones.
  03_REGISTRO_DECISIONES.md     Qué se decidió, por qué y quién lo aprobó.
  04_REGISTRO_INCIDENCIAS.md    Qué falló, por qué y cómo se resolvió.
  05_REGISTRO_PRUEBAS.md        Qué se comprobó y con qué resultado.
  FASES/
    FASE_00_DEFINICION.md … FASE_06_CIERRE.md
  RESPALDOS/                    Versiones anteriores y copias de seguridad.
  FUENTES_Y_DOCUMENTACION/      Manuales, enlaces, referencias y material de apoyo.
```

| Documento | Responde a |
|---|---|
| `00_DOCUMENTO_MAESTRO.md` | ¿Qué estamos construyendo y para qué? |
| `01_ESTADO_ACTUAL.md` | ¿Dónde nos hemos quedado? |
| `02_PLAN_DE_FASES.md` | ¿Qué tenemos que hacer? |
| `03_REGISTRO_DECISIONES.md` | ¿Qué hemos decidido? |
| `04_REGISTRO_INCIDENCIAS.md` | ¿Qué ha salido mal y cómo se resolvió? |
| `05_REGISTRO_PRUEBAS.md` | ¿Qué hemos comprobado? |

### Reglas de la documentación

- **El plan no es la realidad.** `02_PLAN_DE_FASES.md` dice lo previsto;
  `01_ESTADO_ACTUAL.md` dice lo hecho y comprobado. Si discrepan, manda el estado actual.
- No se crean documentos «porque toca»: se empieza por lo imprescindible y se añaden cuando se usan.
- Fechas en formato `AAAA-MM-DD` y enlaces relativos entre documentos.
- Todo dato importante indica su estado (ver sección 6).
- Cada cierre de fase actualiza estado, plan y registro correspondiente **antes** de pedir la
  aprobación.

---

## 6. Los cuatro estados de la información

| Estado | Significado | Regla |
|---|---|---|
| **Confirmado** | Existe evidencia suficiente y verificable. | Se cita la fuente o la prueba. |
| **Hipótesis** | Parece posible, pero no está comprobado. | Debe incluir cómo se va a verificar. |
| **Propuesta** | Solución planteada que aún no ha aprobado David. | No se implementa ni se da por hecha. |
| **Aprobado** | Decisión aceptada expresamente por David. | Solo David puede otorgarlo; queda registrado. |

En los documentos se escriben como etiquetas: `[CONFIRMADO]`, `[HIPÓTESIS]`, `[PROPUESTA]`,
`[APROBADO]`.

Tres consecuencias prácticas:

- Una sugerencia de la IA **no** es una decisión. Sin «aprobado», sigue siendo propuesta.
- Una hipótesis no se usa como base de un diseño sin un plan para comprobarla.
- El silencio, la falta de respuesta o un «ya veremos» **no son aprobación**.

---

## 7. Protocolo obligatorio de cada tarea

Resumen (el detalle y las plantillas están en [`PROTOCOLO_DE_TAREA.md`](PROTOCOLO_DE_TAREA.md)):

1. **Consultar** — documento maestro, estado actual, fase y decisiones anteriores.
2. **Proponer** — qué se va a hacer, por qué, qué archivos se tocan y qué evidencia lo probará.
3. **Autorizar** — esperar aprobación si hay decisión relevante o cambio de alcance.
4. **Ejecutar** — solo lo autorizado, en pasos pequeños y reversibles.
5. **Verificar** — probar el resultado con pruebas, fuentes o evidencias reproducibles.
6. **Documentar** — actualizar estado, decisiones, incidencias y pruebas.
7. **Entregar** — qué se ha conseguido, qué queda y qué autorización se necesita después.

### Regla de foco

- Una **tarea principal activa** y como máximo **dos secundarias**.
- Las ideas nuevas no interrumpen la fase: van a la **lista de aparcamiento** de
  `01_ESTADO_ACTUAL.md` y se valoran al cerrar la fase.
- Cada sesión termina con el **informe de continuidad** de seis preguntas
  ([`PROTOCOLO_DE_TAREA.md`](PROTOCOLO_DE_TAREA.md)); la siguiente sesión empieza exactamente ahí.

---

## 8. Incidencias, cambios y retorno a fases

Toda incidencia se registra con: qué pasó, impacto, causa raíz, solución propuesta, prueba de la
solución y estado.

Protocolo completo (ocho pasos, tipos de error y regla de la decisión equivocada):
[`PROTOCOLO_INCIDENCIAS.md`](PROTOCOLO_INCIDENCIAS.md).

**Severidad:**

| Nivel | Definición | Efecto |
|---|---|---|
| Crítica | Impide cumplir un requisito o usar el resultado. | Bloquea el gate. |
| Mayor | Degrada el resultado o exige trabajo extra. | Se corrige antes de cerrar la fase. |
| Menor | Molesta pero no impide avanzar. | Se registra y se planifica. |
| Observación | Mejora posible, no un fallo. | Se registra para valorar. |

**Cambio de alcance, objetivo, presupuesto o diseño aprobado:** no se ejecuta nunca sin decisión
registrada y aprobación de David. Si la aprobación llega, se actualizan el documento maestro, el
plan y el estado en la misma tarea.

---

## 9. Una sola herramienta: DSH

El trabajo se hace con **DeepSeek Harness**. DSH lee `AGENTS.md` al iniciar una sesión: el de la
carpeta de trabajo aporta el contexto general y el del proyecto añade el suyo. Esos dos archivos y
la documentación maestra son todo lo que una sesión necesita para saber cómo trabajar.

No hay adaptadores para otras IA porque no se usan. Si algún día se incorpora otra herramienta, no
se le da un proyecto propio: se le da un adaptador mínimo que remita a estos mismos documentos. La
documentación maestra sigue siendo única y ningún adaptador puede contener objetivos, decisiones o
presupuestos propios.

---

## 10. Integración con DSH

| Necesidad | En DSH |
|---|---|
| Leer la documentación antes de actuar | Herramientas de lectura de archivos; el protocolo lo exige en el paso 1. |
| Planificar el trabajo de la tarea | `todo_write` con pasos pequeños. |
| Separar roles / auditoría independiente | `subagent` (contexto fresco) y `workflow` para auditorías amplias en paralelo. |
| Procedimientos reutilizables | Skills del catálogo; se crean solo cuando un procedimiento se repite. |
| Acceso a herramientas externas | Plugins, bundles o MCP; `plugin_manager` solo con aprobación y respetando el coste. |
| Investigación con fuentes | `web_search` y `web_fetch`; se citan las URL usadas. |
| Evidencias y comprobaciones | `pwsh` para pruebas reproducibles; resultados en `05_REGISTRO_PRUEBAS.md`. |
| Entrega de resultados | `present` para entregables reales (documentos, hojas, imágenes). |
| Recordatorios de gates pendientes | `schedule_create`, solo si David lo pide. |
| Trazabilidad de cambios | Git: commits pequeños tras cada cierre relevante. |

Regla de coste: **gratis por defecto**; cualquier gasto o instalación que añada coste (plugins,
servicios, suscripciones) se propone antes y no supera ~10 €/mes sin revisión.

**Cada herramienta nueva** (plugin, skill o MCP) debe justificar qué problema resuelve, cuánto
cuesta mantenerla y qué alternativa gratuita existe. Si deja de aportar valor, se retira sin tocar la
arquitectura.

**Antes de crear un procedimiento nuevo**, comprueba si ya existe en el catálogo de skills o en los
plugins instalados: si existe, se reutiliza o se adapta en vez de duplicarlo.

Ficha e inventario de herramientas: [`POLITICA_HERRAMIENTAS.md`](POLITICA_HERRAMIENTAS.md).
Procedimientos en dos niveles: [`SKILLS.md`](SKILLS.md).

---

## 11. Niveles de autonomía

| Nivel | Puede | Ejemplos |
|---|---|---|
| **Verde** | Actuar sin preguntar. | Investigar, leer, organizar información, preparar borradores, detectar inconsistencias, proponer soluciones, preparar informes y pruebas no destructivas, actualizar el estado con hechos comprobados, commits locales. |
| **Ámbar** | Consultar antes. | Modificar documentos maestros, cambiar decisiones aprobadas, alterar presupuesto, diseño o arquitectura, instalar herramientas o dependencias, cambiar de fase, borrar o sobrescribir archivos, reescribir historia de git, publicar o compartir. |
| **Rojo** | Prohibido sin autorización expresa. | Contratar servicios o comprar, enviar comunicaciones externas, publicar proyectos, eliminar documentación o respaldos, compartir información privada, ejecutar acciones irreversibles o peligrosas. |

**Excepción importante:** una IA puede preparar la modificación de un documento para que David la
revise, pero **no puede darla por aprobada** por el hecho de haberla escrito.

Detalle operativo (permisos por acción, versiones y datos sensibles):
[`SEGURIDAD_DOCUMENTOS.md`](SEGURIDAD_DOCUMENTOS.md).

---

## 12. Cómo se empieza un proyecto

1. `NUEVO_PROYECTO.ps1` crea la carpeta y los documentos mínimos.
2. Rellenar el documento maestro (fase 0).
3. Presentar el objetivo a David y pedir **G0**.
4. Con G0 aprobado, completar el plan de fases.
5. Abrir la fase 1 y trabajar con el protocolo de tarea.
6. En cada cierre de fase: actualizar documentos → presentar evidencia → pedir gate → registrar.

---

## 13. Entorno y restricciones

- Windows 11, Intel i5, 8 GB de RAM.
- El PC es **centro de gestión documental y ejecución ligera**; la inteligencia se ejecuta en
  servicios externos.
- **No se instala al principio:** modelos de IA locales, servidores propios, bases de datos
  complejas, plataformas de agentes que consuman mucha memoria, automatizaciones permanentes ni
  sistemas que exijan programación avanzada.
- Presupuesto inicial 0 €; techo aproximado de 10 €/mes y solo si aporta valor demostrable.
- Todo el método vive en Markdown dentro de la carpeta de trabajo y se versiona con git.

### 13.1 Herramientas

El inventario, las fichas y las reglas de incorporación están en
[`POLITICA_HERRAMIENTAS.md`](POLITICA_HERRAMIENTAS.md). No se instala nada que no resuelva un
problema real; cualquier herramienta de pago se propone antes, con su coste y la alternativa
gratuita.

### 13.2 Copias de seguridad

- Antes de cada gate se guarda una copia del proyecto en `RESPALDOS/AAAA-MM-DD_faseXX.zip`.
- Además del ZIP, el historial de git hace de red de seguridad de los documentos.
- En la fase 6 se conserva copia final junto a las instrucciones de uso y mantenimiento.
- No se borra un respaldo anterior sin autorización de David.
- **Sincronizar no es una copia de seguridad:** si un archivo se borra o se corrompe, la nube
  propaga el daño. Por eso se mantienen versiones recuperables (git + ZIP), no solo la carpeta
  sincronizada.
- **GitHub** es la copia externa del repositorio: al iniciar sesión se comprueba el remoto, la rama y
  si hay commits sin subir. Cada commit se sube automáticamente a `origin main`; nunca se fuerza ni se
  reescribe historia.

---

## 14. Lo que no vamos a hacer

1. Instalar decenas de plugins ni herramientas que no entendemos.
2. Crear agentes sin una función definida.
3. Automatizar lo que aún no sabemos hacer a mano.
4. Depender de una memoria interna de pago o de un único proveedor.
5. Dejar que una IA cambie el rumbo del proyecto porque cree tener una idea mejor.
6. Crear veinte documentos vacíos el primer día.
7. Confundir el plan con la realidad o reiniciar el proyecto en cada error.

---

## 15. Cambios en este método

Se proponen como una decisión más: qué cambia, por qué, a qué afecta y qué se pierde. Requieren
aprobación de David y una nueva versión anotada en el historial de [`README.md`](README.md).

---

## 16. Sincronización entre entornos

Hay tres entornos de trabajo en el mismo equipo: **DSH**, **OpenCode** y **Pi**. Son partes de un
mismo sistema y se revisan para que no aparezcan tres verdades distintas.

- **Cadencia:** al menos **una revisión por ventana de domingo a jueves** (5 días), y siempre que
  David lo pida.
- **Solo lectura** de los otros dos entornos; se propone y se registra, no se escribe en ellos.
- **Una fuente de verdad por proyecto:** manda el entorno dueño hasta que David decida moverlo.
- **Registro:** cada revisión se anota en `REGISTRO_SINCRONIZACION.md` y cierra con el informe de
  continuidad.
- **Roles y modo (serie o paralelo):** los decide David y quedan registrados; mientras tanto, DSH
  coordina y escribe.

Detalle y protocolo: [`SINCRONIZACION_ENTORNOS.md`](SINCRONIZACION_ENTORNOS.md).

---

## 17. Tablero de tareas

El estado de las tareas se sigue en un **panel único** para todos los proyectos:
[`TAREAS.md`](../TAREAS.md) en la raíz de la carpeta de trabajo.

Estados: `BACKLOG`, `READY`, `IN PROGRESS`, `BLOCKED`, `REVIEW`, `APPROVAL`, `DONE`.

- **DONE** significa que se cumple el criterio de aceptación **con evidencia**, no que la IA haya
  respondido.
- `REVIEW` lo mueve el auditor; `APPROVAL`, solo David.
- Una tarea `IN PROGRESS` por proyecto y como máximo dos secundarias.
- El plan define las tareas; el tablero dice dónde están.

---

## 18. Charlas del proyecto

Las ideas de David viven en `C:\Users\David\.pi\piwork\charlas` como archivos `.txt`. Ahí está el
**porqué y el cómo** del proyecto.

- Se leen **una vez por semana** (junto con la sincronización) y se resumen.
- Cuando David pide «un prompt de una charla» o «vamos a charlar», el texto se guarda literal en
  `charla_AAAAMMDD_HHMM.txt`, siempre empezando por `charla`.
- Una charla no es una decisión: lo que de ella salga se propone y lo aprueba David.

Detalle: [`CHARLAS.md`](CHARLAS.md).
