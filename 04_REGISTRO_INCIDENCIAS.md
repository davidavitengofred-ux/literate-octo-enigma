# 04 · Registro de incidencias — [NOMBRE_PROYECTO]

> **Formato:** append-only. Cada incidencia sigue el protocolo: Detectar → Clasificar → Investigar → Proponer → Verificar → Autorizar → Ejecutar → Documentar.
> **Estados:** `ABIERTA` → `EN_INVESTIGACION` → `SOLUCION_PROPUESTA` → `EN_PRUEBA` → `RESUELTA` / `NO_REPRODUCIBLE` / `WONTFIX`.

---

## Incidencias registradas

| ID | Fecha | Descripción | Tipo | Severidad | Estado | Causa raíz | Solución | Verificación | Gate afectado |
|----|-------|-------------|------|-----------|--------|------------|----------|--------------|---------------|
| I-001 | [YYYY-MM-DD] | [Qué ocurrió] | Info/Diseño/Ejecución/Herramienta | Crítica/Alta/Media/Baja | ABIERTA / ... | [Tras investigación] | [Qué se hizo] | [Prueba realizada] | G[#] / Ninguno |

---

## Incidencias abiertas

| ID | Descripción | Severidad | Desde | Qué bloquea | Próximo paso |
|----|-------------|-----------|-------|-------------|--------------|
| I-### | [Descripción] | [Crítica/Alta/Media/Baja] | [YYYY-MM-DD] | [Fase/Tarea] | [Acción concreta] |

---

## Plantilla para nueva incidencia

```markdown
## I-XXX — [Título breve]

**Fecha:** [YYYY-MM-DD]
**Detectada por:** [Rol/IA]
**Fase/Tarea:** [Contexto]

### 1. Qué ocurrió
[Descripción factual del error/problema]

### 2. Clasificación
- **Tipo:** Información / Diseño / Ejecución / Herramienta
- **Severidad:** Crítica / Alta / Media / Baja

### 3. Investigación de causas
[Análisis de posibles causas raíz]

### 4. Soluciones propuestas
1. [Opción 1] — Pros/Contras
2. [Opción 2] — Pros/Contras

### 5. Verificación definida
[Cómo se comprobará que la solución funciona]

### 6. Autorización
- ¿Afecta a diseño o decisión aprobada? Sí/No → [Si sí, gate G#]
- Aprobación: [Pendiente / David - YYYY-MM-DD]

### 7. Ejecución y resultado
[Qué se hizo y resultado de la verificación]

### 8. Cierre
- **Estado final:** RESUELTA / NO_REPRODUCIBLE / WONTFIX
- **Fecha cierre:** [YYYY-MM-DD]
- **Lecciones aprendidas:** [Para evitar recurrencia]
```