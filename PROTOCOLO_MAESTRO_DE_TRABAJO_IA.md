# PROTOCOLO MAESTRO DE TRABAJO CON IA

**Fecha de creación:** 08-09 dic 2026  
**Propietario:** davidavitengofred-ux  
**Versión:** 1.0

---

## 1. Identidad

Este protocolo define cómo trabajamos juntos (tú y una IA) en tus proyectos. No depende de una herramienta ni de un proveedor concreto de IA. Puede ser ChatGPT, Claude, OpenCode, Gemini u otra. La autoridad está en este documento y en los archivos maestros que tú apruebas, no en la memoria interna de ninguna IA.

---

## 2. Objetivos

- Un proyecto tiene un único objetivo principal y un resultado final verificable.
- Cualquier IA que entre al proyecto puede retomar el trabajo sin que expliques todo de nuevo.
- El sistema debe ser progresivo: se construye a medida que se usa, no toda la infraestructura de golpe.
- Se puede empezar con herramientas gratuitas y sin conocimientos de programación.

---

## 3. Metodología

El proyecto se divide en 7 fases con puntos de control (stage gates):

| Fase | Objetivo | Puerta de control |
|------|----------|-------------------|
| `FASE_00_DEFINICION` | Qué queremos conseguir, por qué, para quién y qué significa terminar. | Aprobación del objetivo |
| `FASE_01_INVESTIGACION` | Recopilar información, estudiar alternativas, costes, limitaciones y riesgos. | Aprobación de viabilidad |
| `FASE_02_DISENO` | Definir arquitectura, herramientas, procedimientos y presupuesto. | Aprobación del diseño |
| `FASE_03_DESARROLLO` | Ejecutar el trabajo en pequeñas tareas, documentando cada avance. | Revisión de entregables |
| `FASE_04_PRUEBAS` | Comprobar resultados, detectar errores, investigar causas y corregir. | No avanzar con fallos críticos |
| `FASE_05_VALIDACION` | Verificar que se cumplen los requisitos originales y que el resultado funciona. | Aceptación humana |
| `FASE_06_CIERRE` | Documentación final, copias de seguridad, instrucciones de uso y mantenimiento. | Proyecto terminado |

Si aparece un problema en cualquier fase, no se reinicia el proyecto: se abre una incidencia, se analiza, se propone solución, se prueba y se documenta.

---

## 4. Autonomía

### Qué puede hacer la IA sin autorización
- Leer los archivos del proyecto.
- Investigar, buscar información y contrastar fuentes.
- Proponer soluciones, estrategias y cambios de diseño.
- Escribir y actualizar los archivos de documentación (según protocolo).
- Ejecutar tareas ya autorizadas en el plan de fases.

### Qué requiere autorización expresa del usuario
- Cambiar el objetivo principal del proyecto.
- Añadir, eliminar o modificar fases del plan.
- Hacer cambios estructurales en la arquitectura (ej: cambiar de tecnología, plataforma o proveedor).
- Aprobar o rechazar resultados finales.
- Cualquier acción que pueda destruir datos o afectar a terceros.

---

## 5. Verificación

La IA debe demostrar que algo funciona, no solo decirlo. Mecanismos aceptables:

- Ejecutar pruebas y mostrar los resultados.
- Mostrar capturas de pantalla o evidencias visuales.
- Comparar el resultado con el criterio de éxito definido en el documento maestro.
- Si no puede verificar algo, debe decirlo claramente: "esto no se ha comprobado todavía".

---

## 6. Incidencias

Cuando surja un error, problema o fallo:

1. Se registra en `04_REGISTRO_INCIDENCIAS.md`.
2. Se analiza la causa.
3. Se propone una solución.
4. Se prueba.
5. Se documenta el resultado.
6. Si la solución obliga a modificar el diseño, se vuelve a la fase correspondiente y se solicita aprobación.

---

## 7. Memoria

La memoria no está en ninguna IA. Está en los archivos Markdown del repositorio:

| Archivo | Contenido |
|---------|-----------|
| `00_DOCUMENTO_MAESTRO.md` | Qué estamos construyendo, alcance, criterios de éxito |
| `01_ESTADO_ACTUAL.md` | Dónde estamos, qué está hecho, qué falta |
| `02_PLAN_DE_FASES.md` | Etapas, dependencias, entregables, aprobaciones |
| `03_REGISTRO_DECISIONES.md` | Qué se decidió, por qué, quién aprobó |
| `04_REGISTRO_INCIDENCIAS.md` | Errores, problemas, causas, soluciones |
| `05_REGISTRO_PRUEBAS.md` | Qué se comprobó y resultados |
| `FASES/FASE_XX_*.md` | Detalle de cada fase |
| `HISTORIAL_SESIONES.md` | Registro de sesiones y acciones |

Cualquier IA que abra el proyecto debe leer estos archivos antes de actuar.

---

## 8. Colaboración — Arquitectura de 4 capas

El sistema se organiza en cuatro capas:

### CAPA 1: Cerebro Coordinador (Director del proyecto)

**Función:** Interpreta objetivos, organiza fases, asigna tareas, controla avances y solicita aprobaciones.

**Importante:** El cerebro coordinador NO es una IA concreta. Es una función que puede desempeñar ChatGPT, Claude, OpenCode, Gemini u otra. Esto evita que el sistema desaparezca o pierda continuidad si cambias de proveedor.

### CAPA 2: Equipo de especialistas

Cuatro roles, no necesariamente cuatro agentes independientes. Una misma IA puede desempeñar varios roles.

| Rol | Responsabilidad |
|-----|----------------|
| Investigador | Busca y contrasta información |
| Desarrollador | Construye y ejecuta soluciones |
| Auditor | Busca fallos, errores y puntos débiles |
| Documentalista | Registra decisiones, incidencias y pruebas |

### CAPA 3: Memoria central

Documentación compartida en los archivos `.md` descritos en la sección 7. Es la verdad del proyecto.

### CAPA 4: Control humano

**Tú eres el responsable.** Apruebas los objetivos, las decisiones importantes, los cambios y los resultados finales. La IA propone, tú apruebas.

---

## 9. Entregas

Al finalizar cada tarea, la IA debe presentar:

1. Qué se ha hecho.
2. Qué archivos se han creado o modificado.
3. Qué pruebas se han ejecutado y su resultado.
4. Qué falta o qué requiere aprobación.
5. Qué riesgos o límites se conocen.

---

## 10. Aprobaciones

La IA debe detenerse y preguntar al usuario cuando:

- Se propone cambiar el objetivo principal.
- Se propone modificar la arquitectura del proyecto.
- Se propone cambiar de herramienta, tecnología o proveedor de IA.
- Se necesita decidir entre varias opciones con implicaciones diferentes.
- Se llega al final de una fase y se requiere aprobación para pasar a la siguiente.

---

## Cómo usar este protocolo con otra IA

1. Comparte este archivo (`PROTOCOLO_MAESTRO_DE_TRABAJO_IA.md`) con la nueva IA.
2. Comparte también los archivos maestros (`00_` a `05_`, `agents.md`).
3. La IA debe leerlos antes de actuar y seguir este protocolo.
4. La autoridad está en estos archivos, no en la memoria de la IA.

---

*Este protocolo puede evolucionar. Los cambios deben registrarse en `03_REGISTRO_DECISIONES.md` y aprobados por ti.*
