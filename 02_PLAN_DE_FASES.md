# 02_PLAN_DE_FASES

## Visión general

El proyecto se divide en 7 fases (FASE_00 a FASE_06). No se avanza a la siguiente sin cerrar y validar la anterior.

## Detalle de fases

| Fase | Archivo | Objetivo | Puerta de control | Estado |
|------|---------|----------|-------------------|--------|
| FASE_00 | `FASES/FASE_00_DEFINICION.md` | Qué queremos conseguir, por qué, para quién y qué significa terminar. | Aprobación del objetivo | Completada |
| FASE_01 | `FASES/FASE_01_INVESTIGACION.md` | Recopilar información, estudiar alternativas, costes, limitaciones y riesgos. | Aprobación de viabilidad | Pendiente |
| FASE_02 | `FASES/FASE_02_DISENO.md` | Definir arquitectura, herramientas, procedimientos y presupuesto. | Aprobación del diseño | Pendiente |
| FASE_03 | `FASES/FASE_03_DESARROLLO.md` | Ejecutar el trabajo en pequeñas tareas, documentando cada avance. | Revisión de entregables | Pendiente |
| FASE_04 | `FASES/FASE_04_PRUEBAS.md` | Comprobar resultados, detectar errores, investigar causas y corregir. | No avanzar con fallos críticos | Pendiente |
| FASE_05 | `FASES/FASE_05_VALIDACION.md` | Verificar que se cumplen los requisitos originales y que el resultado funciona. | Aceptación humana | Pendiente |
| FASE_06 | `FASES/FASE_06_CIERRE.md` | Documentación final, copias de seguridad, instrucciones de uso y mantenimiento. | Proyecto terminado | Pendiente |

## Proyectos del sistema

| Proyecto | Descripción | Estado |
|----------|-------------|--------|
| **Proyecto A** | Construir el sistema personal de colaboración con IA (este). | En curso (V1 completada) |
| **Proyecto B** | Web de servicios `ebrozar.es` — reparación máquinas agrícolas Morata de Jalón. | **Integrado** — FASE_00 en curso (`PROYECTO_B_WEB_SERVICIOS/`) |

**Regla:** Proyecto A debe estar suficientemente terminado y probado antes de convertirse en la herramienta habitual para otros proyectos.

## Versiones de construcción progresiva

| Versión | Contenido | Objetivo | Estado |
|---------|-----------|----------|--------|
| **V1** | Documentación maestra, normas, estado, fases, registros. | Dos IA continúan el mismo proyecto sin perder contexto. | Completada |
| **V2** | Instrucciones por plataforma, coordinador y especialistas, traspaso de tareas, auditoría independiente. | Varias IA colaboran sin contradecirse. | Pendiente |
| **V3** | Skills: investigación, verificación, desarrollo, diagnóstico, documentación automática. | Convertir tareas repetitivas en procedimientos. | Pendiente |
| **V4** | Automatización: traspasos, actualización documental, flujos, recordatorios. | Reducir tareas administrativas. | Pendiente |
| **V5** | Agentes especializados, herramientas conectadas, supervisión cruzada. | Entorno reutilizable para proyectos diferentes. | Pendiente |

**Criterio de avance entre versiones:** pasar cuando la anterior haya superado sus pruebas, no por calendario.

## Dependencias entre fases

FASE_00 → FASE_01 → FASE_02 → FASE_03 → FASE_04 → FASE_05 → FASE_06

Si aparece un problema, se abre incidencia en `04_REGISTRO_INCIDENCIAS.md` y se resuelve sin reiniciar el proyecto.

## Regla de trabajo

Una tarea principal activa cada vez, máximo dos tareas secundarias. Las nuevas ideas se anotan en una lista de aparcamiento, pero no interrumpen la fase actual.
