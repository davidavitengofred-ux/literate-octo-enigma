# 03 · Registro de decisiones — [NOMBRE_PROYECTO]

> **Formato:** append-only. No se borra ni reescribe historia. Si se corrige, se añade entrada nueva referenciando la anterior.
> **Estado:** `PROPUESTA` → `APROBADA` → (si se revierte) `SUPERADA` con referencia.

---

## Decisiones registradas

| ID | Fecha | Decisión | Estado | Gate | Contexto / Justificación | Aprobado por |
|----|-------|----------|--------|------|--------------------------|--------------|
| D-001 | [YYYY-MM-DD] | [Descripción de la decisión] | PROPUESTA / APROBADA / SUPERADA | G[#] | [Por qué se tomó, qué alternativas se consideraron] | David / Pendiente |

---

## Decisiones pendientes de aprobación

| ID | Descripción | Gate | Bloquea | Desde |
|----|-------------|------|---------|-------|
| D-### | [Qué se necesita decidir] | G[#] | [Fase/Tarea] | [YYYY-MM-DD] |

---

## Historial de cambios de decisiones

| ID original | Fecha cambio | Nueva decisión | Motivo | Referencia |
|-------------|--------------|----------------|--------|------------|
| D-XXX | [YYYY-MM-DD] | [Nueva decisión] | [Por qué cambió] | Ver D-XXX original |