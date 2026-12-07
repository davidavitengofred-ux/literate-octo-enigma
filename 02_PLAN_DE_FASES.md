# 02_PLAN_DE_FASES.md

## Visión general

El proyecto se divide en 7 fases (FASE_00 a FASE_06). No se avanza a la siguiente sin cerrar y validar la anterior.

## Detalle de fases

| Fase | Archivo | Objetivo | Puerta de control | Estado |
|------|---------|----------|-------------------|--------|
| FASE_00 | `FASES/FASE_00_DEFINICION.md` | Qué queremos conseguir, por qué, para quién y qué significa terminar. | Aprobación del objetivo | Completado |
| FASE_01 | `FASES/FASE_01_INVESTIGACION.md` | Recopilar información, estudiar alternativas, costes, limitaciones y riesgos. | Aprobación de viabilidad | En curso |
| FASE_02 | `FASES/FASE_02_DISENO.md` | Definir arquitectura, herramientas, procedimientos y presupuesto. | Aprobación del diseño | Pendiente |
| FASE_03 | `FASES/FASE_03_DESARROLLO.md` | Ejecutar el trabajo en pequeñas tareas, documentando cada avance. | Revisión de entregables | Pendiente |
| FASE_04 | `FASES/FASE_04_PRUEBAS.md` | Comprobar resultados, detectar errores, investigar causas y corregir. | No avanzar con fallos críticos | Pendiente |
| FASE_05 | `FASES/FASE_05_VALIDACION.md` | Verificar que se cumplen los requisitos originales y que el resultado funciona. | Aceptación humana | Pendiente |
| FASE_06 | `FASES/FASE_06_CIERRE.md` | Documentación final, copias de seguridad, instrucciones de uso y mantenimiento. | Proyecto terminado | Pendiente |

## Dependencias entre fases

FASE_00 → FASE_01 → FASE_02 → FASE_03 → FASE_04 → FASE_05 → FASE_06

Si aparece un problema en cualquier fase, se abre una incidencia en `04_REGISTRO_INCIDENCIAS.md` y se resuelve sin reiniciar el proyecto. Si la solución obliga a modificar el diseño, se vuelve a la fase correspondiente y se solicita aprobación.

## Entregables por fase

- FASE_00: Objetivo aprobado y documento maestro vigente.
- FASE_01: Informe de viabilidad con alternativas y riesgos.
- FASE_02: Diseño de arquitectura y plan de trabajo aprobado.
- FASE_03: Código entregado y documentado por tarea.
- FASE_04: Resultados de pruebas y correcciones aplicadas.
- FASE_05: Validación final aceptada por el usuario.
- FASE_06: Documentación final y respaldos realizados.
