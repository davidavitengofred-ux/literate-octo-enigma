# 05 · Registro de pruebas — [NOMBRE_PROYECTO]

> **Formato:** append-only. Cada comprobación relevante se registra aquí con resultado real.
> **Estados:** `PENDIENTE` → `EN_CURSO` → `PASS` / `FAIL` / `BLOQUEADA`.
> **Regla:** en validaciones críticas, el auditor usa contexto fresco (otra sesión/subagente).

---

## Pruebas registradas

| ID | Fecha | Qué se prueba | Requisito | Método | Resultado | Evidencia | Auditor |
|----|-------|---------------|-----------|--------|-----------|-----------|---------|
| P-001 | [YYYY-MM-DD] | [Descripción] | R-XX | [Manual/Automatizado/Herramienta] | PASS / FAIL / BLOQUEADA | [Captura/Log/Archivo] | [Rol/IA] |

---

## Pruebas pendientes por fase

### Fase 0 — Definición (G0)
| ID | Prueba | Requisito | Responsable | Estado |
|----|--------|-----------|-------------|--------|
| P-0XX | [Verificar que objetivo es medible] | — | Auditor | PENDIENTE |

### Fase 1 — Investigación (G1)
| ID | Prueba | Requisito | Responsable | Estado |
|----|--------|-----------|-------------|--------|
| P-1XX | [Validar fuentes de viabilidad] | — | Auditor | PENDIENTE |

### Fase 2 — Diseño (G2)
| ID | Prueba | Requisito | Responsable | Estado |
|----|--------|-----------|-------------|--------|
| P-2XX | [Contrastar diseño con requisitos] | R-XX | Auditor | PENDIENTE |

### Fase 3 — Desarrollo (G3)
| ID | Prueba | Requisito | Responsable | Estado |
|----|--------|-----------|-------------|--------|
| P-3XX | [Prueba unitaria / funcional] | R-XX | Auditor | PENDIENTE |

### Fase 4 — Pruebas (G4)
| ID | Prueba | Requisito | Responsable | Estado |
|----|--------|-----------|-------------|--------|
| P-4XX | [Prueba de carga / accesibilidad / SEO] | R-XX | Auditor | PENDIENTE |

### Fase 5 — Validación (G5)
| ID | Prueba | Requisito | Responsable | Estado |
|----|--------|-----------|-------------|--------|
| P-5XX | [Validación completa vs documento maestro] | Todos | Auditor + David | PENDIENTE |

### Fase 6 — Cierre (G6)
| ID | Prueba | Requisito | Responsable | Estado |
|----|--------|-----------|-------------|--------|
| P-6XX | [Backup restaurable / Instrucciones claras] | — | Documentalista | PENDIENTE |

---

## Resumen de resultados por gate

| Gate | Pruebas totales | PASS | FAIL | BLOQUEADA | % Éxito | Estado gate |
|------|-----------------|------|------|-----------|---------|-------------|
| G0 | 0 | 0 | 0 | 0 | — | Pendiente |
| G1 | 0 | 0 | 0 | 0 | — | Pendiente |
| G2 | 0 | 0 | 0 | 0 | — | Pendiente |
| G3 | 0 | 0 | 0 | 0 | — | Pendiente |
| G4 | 0 | 0 | 0 | 0 | — | Pendiente |
| G5 | 0 | 0 | 0 | 0 | — | Pendiente |
| G6 | 0 | 0 | 0 | 0 | — | Pendiente |

---

## Plantilla para nueva prueba

```markdown
## P-XXX — [Nombre de la prueba]

**Fecha:** [YYYY-MM-DD]
**Requisito asociado:** R-XX
**Fase/Gate:** [Fase # / G#]
**Ejecutada por:** [Auditor - Rol/IA]
**Contexto fresco:** Sí / No (si no, justificar)

### Qué se prueba
[Descripción concreta y medible]

### Método
- Herramienta: [Navegador / Script / Herramienta externa / Manual]
- Pasos: [1. ... 2. ... 3. ...]
- Criterio de aceptación: [Valor umbral]

### Resultado
- **Estado:** PASS / FAIL / BLOQUEADA
- **Evidencia:** [Ruta a captura, log, archivo, métrica]
- **Observaciones:** [Detalles si FAIL o BLOQUEADA]

### Seguimiento si FAIL
- Incidencia asociada: I-XXX
- Prueba de regresión tras corrección: P-XXXb
```