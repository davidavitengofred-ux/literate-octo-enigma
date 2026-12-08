# Sincronización entre entornos

> **Versión:** 1.0 · **Fecha:** 2026-12-08 · **Titular:** David
> Los tres entornos son partes de un mismo sistema. Este documento regula cuándo y cómo se revisan
> para que no aparezcan tres verdades distintas.

## 1. Los tres entornos

| Entorno | Ruta | Herramienta | Rol |
|---|---|---|---|
| **DSH** | `C:\Users\David\.dsh\dshworkplace` | DeepSeek Harness | Por decidir (hoy actúa como coordinador provisional) |
| **OpenCode** | `C:\Users\David\.opencode\opencodeworkplace` | OpenCode | Por decidir |
| **Pi** | `C:\Users\David\.pi\piwork` | Pi | Por decidir |

Los tres publican en el **mismo repositorio** de GitHub. El contenido de cada entorno se copia aquí y
convive con el resto: es un caos ordenado. Por eso:

- **No se borra ni se mueve** nada de otra zona; se ordena con [`MAPA_REPOSITORIO.md`](../MAPA_REPOSITORIO.md).
- Antes de escribir, `git pull`; después, commit y push.
- Cada zona tiene dueño; los demás leen.

- Cada entorno escribe **en su zona**; los demás leen. DSH no reescribe lo de Pi/OpenCode sin
  permiso, y ellos no reescriben lo de DSH.
- Los roles, y si se trabaja **en serie o en paralelo**, los decide David y se registran como
  decisión (`D-###`). Hasta entonces, cada entorno mantiene su rol actual y nadie lo cambia por su
  cuenta.

### 1.1 Qué significa «sincronízate»

Cuando David dice «sincronízate», no es solo GitHub. Son tres pasos:

1. **GitHub:** `git pull --no-rebase`, comprobar remoto, rama y divergencia.
2. **Espacios de trabajo:** ejecutar `METODO/SINCRONIZAR_ENTORNOS.ps1`, que lista lo creado o
   modificado en `C:\Users\David\.opencode\opencodeworkplace` y `C:\Users\David\.pi\piwork` desde la
   última lectura, y **leer** lo nuevo (solo lectura, nunca escribir allí).
3. **Integrar:** resumir los cambios, registrar la revisión y actualizar mapa, tablero o proyecto si
   la charla o el cambio lo justifican.

## 2. Cadencia
- **Ventana de 5 días: de domingo a jueves.** Al menos **una revisión de sincronización** por
  ventana.
- **A petición de David**, en cualquier momento y sin esperar a la ventana.
- Cada revisión se registra en [`REGISTRO_SINCRONIZACION.md`](REGISTRO_SINCRONIZACION.md) y termina
  con el informe de continuidad del protocolo.

La ventana existe para no dejar pasar una semana entera sin comparar memorias; no es una obligación
de revisar los cinco días.

El recordatorio está programado para el **jueves por la mañana** (cierre de la ventana). Si ese día
no hay conexión, se entrega en la siguiente sesión que se abra: el viernes, el domingo siguiente o
cuando David empiece a trabajar. La revisión sigue siendo válida para la ventana en la que se hace.

### 2.1 Repositorio en GitHub

- El repositorio de DSH tiene su copia externa en GitHub.
- Al inicio de cada sesión se comprueba `git remote -v`, `git branch -vv` y `git status -sb`: hay
  remoto, la rama es `main` y no hay divergencia sin explicar.
- Si falta el remoto o hay commits sin subir, se dice en la primera línea de la sesión.
- El `push` lo autoriza David; nunca se fuerza ni se reescribe historia.

## 3. Qué se sincroniza

| Memoria | Qué se compara | Dónde |
|---|---|---|
| **Permanente** | Reglas, método, arquitectura, roles. | `AGENTS.md`, `METODO/` de cada entorno. |
| **Del proyecto** | Objetivo, estado, decisiones, incidencias y pruebas. | `00`–`05` o su equivalente. |
| **De sesión** | Última sesión, tareas pendientes y bloqueos. | Informes de continuidad e historiales. |
| **Procedimientos** | Skills y formas de trabajar que se repiten. | Catálogos y `SKILL.md`. |

## 4. Protocolo de revisión (solo lectura primero)

1. **Leer** de cada entorno: `00_DOCUMENTO_MAESTRO`, `01_ESTADO_ACTUAL`, `03_REGISTRO_DECISIONES`
   y `05_REGISTRO_PRUEBAS` (o su equivalente: `AGENTS.md`, `README`, brief).
2. **Comparar** con el estado de DSH y listar **divergencias**: objetivos, decisiones, estados,
   roles y fechas.
3. **Clasificar** cada divergencia:
   - `[SIN CAMBIOS]` coincide;
   - `[PROPUESTA]` conviene unificar, con el cambio propuesto;
   - `[DECISIÓN]` requiere que David elija.
4. **No escribir** en los otros entornos. Se propone y, si David lo autoriza, se aplica desde aquí o
   se le indica cómo hacerlo.
5. **Registrar** el resultado en `REGISTRO_SINCRONIZACION.md`.
6. **Cerrar** con el informe de continuidad de seis preguntas.

Tiempo razonable: entre 20 y 40 minutos. Si una revisión se alarga más, se parte en tareas.

## 5. Reglas de convivencia

- **Una fuente de verdad por proyecto.** Si dos entornos tienen el mismo proyecto, manda el entorno
  dueño hasta que David decida moverlo; la copia no oficial se marca como tal.
- **No se arregla nada en silencio.** Toda diferencia se registra, aunque no se corrija.
- **Nunca se copian secretos, contraseñas ni datos personales** entre entornos ni a chats externos.
- Lo que se copie de otro entorno se cita con su ruta de origen y la fecha.
- Las conclusiones de la revisión son `[PROPUESTA]` hasta que David las aprueba.

## 6. Fuentes externas de conocimiento

Apoyos, no gestores. Ninguno decide por el proyecto ni sustituye a la memoria documental.

| Fuente | Para qué | Límite |
|---|---|---|
| **Gemini, DeepSeek, GPT** (chat en navegador) | Segunda opinión, explicaciones, contraste. | Copiar solo lo verificado; citar; no volcar datos privados. |
| **Perplexity** | Búsqueda con fuentes y comparación rápida. | Se contrasta con las fuentes originales. |
| **NotebookLM** | Estudiar documentación aportada y preparar resúmenes. | Solo con documentos que David aporte. |
| **LM Studio** (modelos locales) | Crecer en conocimiento sin depender de la nube. | Aparcado: no se instala inicialmente en 8 GB. |

Reglas:

1. Lo que venga de fuera entra como `[HIPÓTESIS]` o `[PROPUESTA]`, nunca como `[CONFIRMADO]` sin
   fuente o prueba.
2. Se cita la fuente (URL, documento o modelo) en el registro o en la nota correspondiente.
3. Coste: gratis por defecto; cualquier suscripción se propone antes.
4. La revisión de los tres entornos se hace **en local**, con las carpetas; las fuentes externas solo
   ayudan a interpretar.

## 7. Roles y modo de trabajo (pendiente de decidir)

| Entorno | Rol | Modo (serie/paralelo) | Decidido el |
|---|---|---|---|
| DSH | _por decidir_ | _por decidir_ | — |
| OpenCode | _por decidir_ | _por decidir_ | — |
| Pi | _por decidir_ | _por decidir_ | — |

Mientras no haya decisión:

- DSH coordina y escribe.
- OpenCode y Pi se leen; sus aportaciones se citan.
- Ningún entorno cambia el objetivo ni el estado de otro.

## 8. Registrar la revisión

Cada revisión añade una entrada a [`REGISTRO_SINCRONIZACION.md`](REGISTRO_SINCRONIZACION.md) con:
fecha, entornos leídos, divergencias, propuestas, decisiones pendientes y qué se actualizó aquí.
