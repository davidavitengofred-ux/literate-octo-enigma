# Tablero de tareas

> **Panel único para todos los proyectos.** Es la fuente de verdad del **estado** de cada tarea.
> Los planes de fase (`02_PLAN_DE_FASES.md`) definen las tareas; aquí se sigue en qué punto están.
> Un tablero en Markdown, sin instalar nada.

## Estados

| Estado | Significado | Quién lo mueve |
|---|---|---|
| **BACKLOG** | Idea pendiente de estudiar. | Cualquiera, al proponer. |
| **READY** | Definida y preparada para empezar. | Coordinador. |
| **IN PROGRESS** | En ejecución ahora. | Quien la ejecuta (declarando rol). |
| **BLOCKED** | Hay un problema que impide avanzar. | Quien la tiene; exige motivo y condición de desbloqueo. |
| **REVIEW** | Esperando comprobación. | Auditor. |
| **APPROVAL** | Esperando la autorización de David. | Coordinador. |
| **DONE** | Terminada **y verificada**. | Solo tras cumplir el criterio de aceptación con evidencia. |

## Reglas

1. **DONE no es «la IA ha respondido».** Es «se cumple el criterio de aceptación y hay evidencia»
   (`P-###` o comprobación registrada). Sin evidencia, la tarea está en REVIEW.
2. **REVIEW** lo mueve el auditor, no quien hizo el trabajo.
3. **APPROVAL** lo mueve solo David. Su «aprobado» se registra con fecha.
4. **BLOCKED** siempre lleva motivo y qué haría falta para desbloquearla.
5. **Foco:** como máximo **una tarea IN PROGRESS por proyecto** y dos secundarias. Lo demás, a
   BACKLOG.
6. El tablero se actualiza **al cerrar la tarea**, no al empezar.
7. Una tarea DONE puede reabrirse si una incidencia demuestra que no cumplía el criterio; se
   registra el motivo y se conserva el historial.

## Tablero

| ID | Proyecto | Tarea | Estado | Rol | Criterio de aceptación | Evidencia | Actualizado |
|---|---|---|---|---|---|---|---|
| WEB-0001 | WEB_SERVICIOS | Redactar el documento maestro v0.1 | DONE | Coordinador | Objetivo, alcance y criterios redactados | `00_DOCUMENTO_MAESTRO.md` v1.0 | 2026-12-08 |
| WEB-0002 | WEB_SERVICIOS | Aprobar el objetivo (G0) | DONE | David | David dice «aprobado» y queda registrado | `03_REGISTRO_DECISIONES.md` D-003 | 2026-12-08 |
| WEB-0007 | WEB_SERVICIOS | Abrir la fase 1: viabilidad de hosting, DNS y SEO local | READY | Coordinador | Informe de viabilidad con fuentes | — | 2026-12-08 |
| WEB-0003 | WEB_SERVICIOS | Definir nombre comercial | DONE | David | Nombre decidido y registrado | D-005 (charla 22:45) | 2026-12-08 |
| WEB-0008 | WEB_SERVICIOS | Definir teléfono y WhatsApp reales | READY | David | Números reales antes del despliegue | — | 2026-12-08 |
| WEB-0009 | WEB_SERVICIOS | Botón de WhatsApp y formulario (Formspree) | BACKLOG | Desarrollador | Funcionan en móvil y escritorio | — | 2026-12-08 |
| WEB-0004 | WEB_SERVICIOS | Revisar viabilidad de hosting gratuito | BACKLOG | Investigador | Tabla de opciones con coste 0 | Nota de fase 1 | 2026-12-08 |
| WEB-0005 | WEB_SERVICIOS | Tienda online de `ebrozar.es` (fase posterior, no aparcada) | BACKLOG | Coordinador | Plan aprobado tras cerrar la V1 | — | 2026-12-08 |
| WEB-0006 | WEB_SERVICIOS | Plantilla replicable: producto a monetizar | BACKLOG | Coordinador | Extraída tras G6 y probada en un segundo negocio | — | 2026-12-08 |
| SIS-0001 | SISTEMA | Definir la lista de plugins y skills acordados | BACKLOG | Coordinador | Lista aprobada y comprobada al inicio | — | 2026-12-08 |
| SIS-0002 | SISTEMA | Mantener el mapa del repositorio compartido | READY | Documentalista | `MAPA_REPOSITORIO.md` actualizado en cada sincronización | — | 2026-12-08 |
