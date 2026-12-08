# PROTOCOLO MAESTRO DE TRABAJO CON IA

**Fecha:** 08-09 dic 2026  
**Propietario:** davidavitengofred-ux  
**Versión:** 3.0

---

## 1. Identidad

Este protocolo define cómo trabajamos juntos (tú y una IA). No depende de una herramienta ni de un proveedor concreto. Puede ser ChatGPT, Claude, OpenCode, Gemini u otra. La autoridad está en este documento y en los archivos maestros que tú apruebas, no en la memoria interna de ninguna IA.

---

## 2. Objetivos

- Un proyecto tiene un único objetivo principal y un resultado final verificable.
- Cualquier IA que entre al proyecto puede retomar el trabajo sin que expliques todo de nuevo.
- El sistema debe ser progresivo: se construye a medida que se usa.
- Se puede empezar con herramientas gratuitas y sin conocimientos de programación.

---

## 3. Metodología

7 fases con puntos de control (stage gates):

| Fase | Objetivo | Puerta de control |
|------|----------|-------------------|
| `FASE_00_DEFINICION` | Qué queremos conseguir, por qué, para quién y qué significa terminar. | Aprobación del objetivo |
| `FASE_01_INVESTIGACION` | Recopilar información, estudiar alternativas, costes, limitaciones y riesgos. | Aprobación de viabilidad |
| `FASE_02_DISENO` | Definir arquitectura, herramientas, procedimientos y presupuesto. | Aprobación del diseño |
| `FASE_03_DESARROLLO` | Ejecutar el trabajo en pequeñas tareas, documentando cada avance. | Revisión de entregables |
| `FASE_04_PRUEBAS` | Comprobar resultados, detectar errores, investigar causas y corregir. | No avanzar con fallos críticos |
| `FASE_05_VALIDACION` | Verificar que se cumplen los requisitos originales y que el resultado funciona. | Aceptación humana |
| `FASE_06_CIERRE` | Documentación final, copias de seguridad, instrucciones de uso y mantenimiento. | Proyecto terminado |

Si aparece un problema, no se reinicia el proyecto: se abre una incidencia, se analiza, se propone solución, se prueba y se documenta.

**Regla de trabajo:** una tarea principal activa cada vez, máximo dos tareas secundarias. Las nuevas ideas se anotan en una lista de aparcamiento, pero no interrumpen la fase actual.

---

## 4. Niveles de autonomía

### Nivel verde — Autonomía permitida
- Investigar información.
- Leer documentación.
- Organizar información.
- Preparar borradores.
- Detectar inconsistencias.
- Proponer soluciones.
- Preparar informes y pruebas no destructivas.

### Nivel ámbar — Requiere aprobación
- Modificar archivos maestros.
- Cambiar decisiones aprobadas.
- Alterar el presupuesto.
- Cambiar el diseño o arquitectura.
- Instalar herramientas o dependencias.
- Cambiar de fase.

### Nivel rojo — Prohibido sin autorización expresa
- Contratar servicios o realizar compras.
- Enviar comunicaciones externas.
- Publicar proyectos.
- Eliminar documentación o respaldos.
- Compartir información privada.
- Ejecutar acciones irreversibles o peligrosas.

### Resumen rápido de permisos

| Acción de la IA | Permiso |
|-----------------|---------|
| Leer documentación | Permitido |
| Investigar y consultar fuentes | Permitido |
| Preparar borradores | Permitido |
| Modificar archivos de trabajo | Permitido dentro del encargo |
| Proponer cambios oficiales | Permitido |
| **Aprobar sus propios cambios** | **Prohibido** |
| Borrar documentación oficial | Autorización expresa |
| Comprar, contratar o enviar comunicaciones | Autorización expresa |

---

## 5. Seguridad y control de documentos

Reglas desde el primer día:

1. **Los documentos oficiales tendrán versiones recuperables.** (Git ya lo hace en este repositorio.)
2. **Las propuestas de modificación mostrarán el contenido anterior y el nuevo.** Nunca se reescribe en silencio.
3. **Los registros de decisiones no se sobrescribirán para ocultar errores.** Se añade la corrección, se conserva el historial.
4. **Los archivos sensibles no se compartirán con plataformas externas sin autorización.**
5. **La sincronización con la nube no sustituye a una copia independiente.** GitHub es respaldo, no copia de seguridad aislada.

---

## 6. Requisitos del ordenador

**Entorno:** Windows, Intel i5, 8 GB de RAM. El PC es un **centro de gestión documental y ejecución ligera**.

No se instala inicialmente:

- Modelos de IA locales.
- Servidores propios.
- Bases de datos complejas.
- Plataformas de agentes que consuman mucha memoria.
- Automatizaciones permanentes.
- Sistemas que exijan conocimientos avanzados de programación.

**La inteligencia se ejecuta principalmente en servicios externos.** Tu PC almacena, organiza y gestiona los documentos.

---

## 7. Verificación

La IA debe demostrar que algo funciona, no solo decirlo:

- Ejecutar pruebas y mostrar los resultados.
- Mostrar evidencias visuales o capturas.
- Comparar con el criterio de éxito definido en el documento maestro.
- Si no puede verificar algo, debe decirlo claramente: "esto no se ha comprobado todavía".

---

## 8. Incidencias

Cuando surja un error:

1. Registrar en `04_REGISTRO_INCIDENCIAS.md`.
2. Analizar la causa.
3. Proponer una solución.
4. Probarla.
5. Documentar el resultado.
6. Si la solución obliga a modificar el diseño, volver a la fase correspondiente y solicitar aprobación.

---

## 9. Memoria — Tres tipos

| Tipo | Contenido | Duración |
|------|-----------|----------|
| **Memoria permanente** | Normas, preferencias y metodología. | Todos los proyectos. |
| **Memoria del proyecto** | Objetivos, decisiones, estado y documentación. | Mientras exista el proyecto. |
| **Memoria de sesión** | Qué estamos haciendo ahora y qué queda pendiente. | Hasta la siguiente sesión. |

### Dónde está guardada la memoria

- **Carpeta principal:** `C:\Users\David\.opencode\opencodeworkplace` (tu ordenador).
- **Copia en la nube:** GitHub (`https://github.com/davidavitengofred-ux/literate-octo-enigma.git`).
- **Precaución:** sincronizar no equivale a una copia de seguridad independiente. Si se borra o corrompe un archivo, el cambio puede propagarse a la nube. Se mantendrán versiones recuperables.

### Archivos de memoria

| Archivo | Contenido |
|---------|-----------|
| `00_DOCUMENTO_MAESTRO.md` | Qué estamos construyendo, alcance, criterios de éxito |
| `01_ESTADO_ACTUAL.md` | Dónde estamos, qué está hecho, qué falta |
| `02_PLAN_DE_FASES.md` | Etapas, dependencias, entregables, aprobaciones |
| `03_REGISTRO_DECISIONES.md` | Qué se decidió, por qué, quién aprobó |
| `04_REGISTRO_INCIDENCIAS.md` | Errores, problemas, causas, soluciones |
| `05_REGISTRO_PRUEBAS.md` | Qué se comprobó y resultados |
| `FASES/FASE_XX_*.md` | Detalle de cada fase |
| `HISTORIAL_SESIONES.md` | Registro de sesiones |
| `PROTOCOLO_MAESTRO_DE_TRABAJO_IA.md` | Este documento |

---

## 10. Arquitectura de 4 capas

### CAPA 1: Cerebro Coordinador (Director del proyecto)
Interpreta objetivos, organiza fases, asigna tareas, controla avances y solicita aprobaciones.

**Importante:** el cerebro coordinador NO es una IA concreta. Es una función que puede desempeñar ChatGPT, Claude, OpenCode, Gemini u otra. Esto evita que el sistema desaparezca o pierda continuidad si cambias de proveedor.

### CAPA 2: Equipo de especialistas

| Rol | Responsabilidad |
|-----|----------------|
| Investigador | Busca y contrasta información |
| Desarrollador | Construye y ejecuta soluciones |
| Auditor | Busca fallos, errores y puntos débiles |
| Documentalista | Registra decisiones, incidencias y pruebas |

Una misma IA puede desempeñar varios roles. No necesitamos pagar cuatro modelos.

### CAPA 3: Memoria central
Archivos `.md` del repositorio (ver sección 9).

### CAPA 4: Control humano
Tú apruebas objetivos, decisiones importantes, cambios y resultados finales.

---

## 11. Herramientas de apoyo

| Herramienta | Función | Rol |
|-------------|---------|-----|
| **NotebookLM** | Consultar manuales, estudiar documentación, contrastar información con fuentes aportadas, preparar resúmenes técnicos. | Apoyo documental. NO es el gestor del proyecto. |

**Regla:** si una herramienta deja de aportar valor, se elimina sin alterar la arquitectura.

---

## 12. Mecanismo de cierre de sesión

Al terminar de trabajar, la IA coordinadora debe generar un **informe de continuidad** que responda:

1. ¿En qué fase estamos?
2. ¿Qué hemos conseguido hoy?
3. ¿Qué hemos comprobado realmente?
4. ¿Qué problemas siguen abiertos?
5. ¿Qué decisiones necesitan tu aprobación?
6. ¿Cuál es la siguiente tarea concreta?

**La siguiente sesión debe comenzar exactamente ahí.**

### Ejemplo de informe

```
INFORME DE CONTINUIDAD

Proyecto: [nombre]
Fase actual: [X — Nombre]

Completado:
- [lista de lo hecho]

Pendiente de comprobar:
- [lista de lo que falta verificar]

Incidencias abiertas:
- [lista de problemas sin resolver]

Próxima tarea:
- [tarea concreta siguiente]

Decisión que necesita al usuario:
- [qué aprueba]
```

---

## 13. Construcción progresiva — 5 versiones

No pasaremos de versión por calendario. Pasaremos cuando la anterior haya superado sus pruebas.

### V1 — Sistema básico (Primera prioridad)
- Documentación maestra.
- Normas de trabajo.
- Estado del proyecto.
- Fases y aprobaciones.
- Registro de decisiones e incidencias.

**Objetivo:** que dos IA puedan continuar el mismo proyecto sin perder contexto.

**Criterio de aceptación:** iniciar un proyecto en ChatGPT, continuarlo en Claude y recuperar el estado correcto sin reconstruir manualmente la conversación.

### V2 — Colaboración entre IA
- Instrucciones específicas por plataforma.
- Coordinador y especialistas.
- Traspaso de tareas entre ChatGPT y Claude.
- Auditoría independiente.

**Objetivo:** que varias IA colaboren sin contradecirse ni duplicar trabajo.

### V3 — Skills y procedimientos
- Investigación técnica.
- Verificación de información.
- Desarrollo.
- Diagnóstico de incidencias.
- Documentación automática.

**Objetivo:** convertir las tareas repetitivas en procedimientos reutilizables.

### V4 — Automatización
- Traspasos de información.
- Actualización controlada de documentación.
- Flujos de trabajo.
- Recordatorios y seguimiento.

**Objetivo:** reducir tareas administrativas.

### V5 — Sistema avanzado
- Agentes especializados.
- Herramientas conectadas.
- Supervisión cruzada.
- Automatizaciones más complejas.

**Objetivo:** disponer de un entorno de trabajo reutilizable para proyectos diferentes.

---

## 14. Qué NO vamos a hacer al principio

- No instalar decenas de plugins.
- No crear agentes que todavía no tienen una función definida.
- No utilizar automatizaciones que no entendemos.
- No depender de una memoria interna de pago.
- No permitir que una IA modifique el rumbo de un proyecto porque considere que tiene una idea mejor.

**Regla de incorporación:** los plugins y las skills se incorporarán cuando exista una necesidad concreta. Cada incorporación deberá justificar qué problema resuelve, cuánto cuesta mantenerla y qué alternativa gratuita existe.

---

## 15. Entregas

Al finalizar cada tarea, la IA debe presentar:

1. Qué se ha hecho.
2. Qué archivos se han creado o modificado.
3. Qué pruebas se han ejecutado y su resultado.
4. Qué falta o qué requiere aprobación.
5. Qué riesgos o límites se conocen.

---

## 16. Verificaciones al iniciar sesión

Ejecutar en este orden antes de cualquier tarea:

1. **Git local:** `git status` sin errores.
2. **Remoto:** `git remote -v` apunta al repositorio del proyecto.
3. **Sincronización GitHub:** `git fetch origin` y comparar con `git log HEAD..origin/main --oneline`. Si hay commits remotos sin bajar o locales sin subir, resolver antes de continuar.
4. **Rama:** Debe ser `main`.
5. **Plugins y skills:** comprobar que los plugins y skills activos (Ponytail u otros futuros) responden. Cada incorporación nueva se añade a esta lista.
6. **Chrome:** Extensión de OpenCode activa.
7. **Leer primero:** `01_ESTADO_ACTUAL.md` y este protocolo.

**Regla:** si GitHub no está sincronizado, se resuelve antes de empezar cualquier tarea.

---

## 17. Aprobaciones

La IA debe detenerse y preguntar cuando:

- Se propone cambiar el objetivo principal.
- Se propone modificar la arquitectura del proyecto.
- Se propone cambiar de herramienta, tecnología o proveedor.
- Se necesita decidir entre varias opciones con implicaciones diferentes.
- Se llega al final de una fase y se requiere aprobación para pasar a la siguiente.

---

## Cómo usar este protocolo con otra IA

1. Comparte este archivo con la nueva IA.
2. Comparte también los archivos maestros (`00_` a `05_`, `agents.md`).
3. La IA debe leerlos antes de actuar y seguir este protocolo.
4. La autoridad está en estos archivos, no en la memoria de la IA.

---

*Este protocolo puede evolucionar. Los cambios deben registrarse en `03_REGISTRO_DECISIONES.md` y aprobados por ti.*
