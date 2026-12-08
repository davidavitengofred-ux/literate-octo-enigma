# Tablero de tareas

> **Panel único para todos los proyectos.** Fuente de verdad del estado de cada tarea.
> Los planes de fase (`02_PLAN_DE_FASES.md`) definen las tareas; aquí se sigue en qué punto están.

## Estados

| Estado | Significado | Quién lo mueve |
|--------|-------------|----------------|
| **BACKLOG** | Idea pendiente de estudiar | Cualquiera, al proponer |
| **READY** | Definida y preparada | Coordinador |
| **IN PROGRESS** | En ejecución ahora | Quien la ejecuta (declarando rol) |
| **BLOCKED** | Problema que impide avanzar | Quien la tiene; exige motivo y desbloqueo |
| **REVIEW** | Esperando comprobación | Auditor |
| **APPROVAL** | Esperando autorización de David | Coordinador |
| **DONE** | Terminada y verificada | Solo con criterio cumplido y evidencia |

## Reglas

1. **DONE no es "la IA ha respondido."** Es "se cumple el criterio y hay evidencia."
2. **REVIEW** lo mueve el auditor, no quien hizo el trabajo.
3. **APPROVAL** lo mueve solo David.
4. **BLOCKED** siempre lleva motivo y condición de desbloqueo.
5. **Foco:** máximo 1 tarea IN PROGRESS por proyecto + 2 secundarias.
6. El tablero se actualiza al cerrar la tarea, no al empezar.

## Tablero

| ID | Proyecto | Tarea | Estado | Rol | Criterio | Evidencia | Actualizado |
|----|----------|-------|--------|-----|----------|-----------|-------------|
| WEB-0001 | WEB_SERVICIOS | Redactar documento maestro | DONE | Coordinador | Objetivo y alcance aprobados | `00_DOCUMENTO_MAESTRO.md` DSH | 2026-12-08 |
| WEB-0002 | WEB_SERVICIOS | Aprobar objetivo (G0) | DONE | David | "Aprobado" registrado | DSH D-003 | 2026-12-08 |
| WEB-0003 | WEB_SERVICIOS | Definir nombre comercial | DONE | David | Nombre decidido | Charla 22:45, DSH D-005 | 2026-12-08 |
| WEB-0007 | WEB_SERVICIOS | Abrir FASE_01 viabilidad | READY | Coordinador | Informe con fuentes | — | 2026-12-08 |
| WEB-0008 | WEB_SERVICIOS | Teléfono y WhatsApp reales | READY | David | Números antes del despliegue | — | 2026-12-08 |
| WEB-0009 | WEB_SERVICIOS | Botón WhatsApp + Formspree | BACKLOG | Desarrollador | Funciona en móvil y escritorio | — | 2026-12-08 |
| WEB-0004 | WEB_SERVICIOS | Hosting gratuito | BACKLOG | Investigador | Tabla opciones coste 0 | — | 2026-12-08 |
| WEB-0005 | WEB_SERVICIOS | Tienda online (fase posterior) | BACKLOG | Coordinador | Plan tras cerrar V1 | — | 2026-12-08 |
| WEB-0006 | WEB_SERVICIOS | Plantilla replicable (monetizar) | BACKLOG | Coordinador | Extraída tras G6 | — | 2026-12-08 |
| SIS-0001 | SISTEMA | Lista plugins/skills acordados | BACKLOG | Coordinador | Lista aprobada | — | 2026-12-08 |
| SIS-0002 | SISTEMA | Mapa del repositorio | READY | Documentalista | Actualizado en cada sync | — | 2026-12-08 |
| SIS-0003 | SISTEMA | Unificar sistema en una sola fuente | BACKLOG | Coordinador | Reducir duplicación 4 docs → 1 | — | 2026-12-08 |
