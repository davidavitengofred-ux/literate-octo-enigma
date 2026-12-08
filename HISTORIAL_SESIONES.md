# Historial de sesiones — [NOMBRE_PROYECTO]

> **Formato:** append-only. Una entrada por sesión. Incluye informe de continuidad.
> **Sincronización:** se replica en los 3 entornos (piwork, opencodeworkplace, dshworkplace).

---

## Sesiones

| Fecha | Entorno | Fase/Gate | Resumen (1 línea) | Informe continuidad | Sincronizado 3 env. |
|-------|---------|-----------|-------------------|---------------------|---------------------|
| [YYYY-MM-DD] | piwork / opencode / dsh | Fase 0 / G0 | [Qué se hizo] | Sí / No | Sí / No |

---

## Entradas detalladas

### [YYYY-MM-DD] — Sesión #[N]

**Entorno:** [piwork / opencodeworkplace / dshworkplace]
**Fase actual:** [Fase # · Nombre]
**Gate pendiente:** [G#]

#### Informe de continuidad
1. **Fase:** [Fase # · Nombre]
2. **Conseguido:** [Logros verificados]
3. **Comprobado:** [Evidencias reales]
4. **Abiertos:** [Incidencias/bloqueos]
5. **Decisiones pendientes:** [D-XXX → G#]
6. **Siguiente tarea:** [T-XXX — accionable]

#### Cambios en documentos
- `01_ESTADO_ACTUAL.md`: [qué cambió]
- `03_REGISTRO_DECISIONES.md`: [D-XXX]
- `04_REGISTRO_INCIDENCIAS.md`: [I-XXX]
- `05_REGISTRO_PRUEBAS.md`: [P-XXX]
- Otros: [lista]

#### Sincronización
- GitHub: [sí/no — commit/hash]
- Entornos alineados: [sí/no — divergencias resueltas]

---

## Registro de sincronizaciones entre entornos

| Fecha | Entornos sincronizados | Divergencias encontradas | Resolución | Responsable |
|-------|------------------------|--------------------------|------------|-------------|
| [YYYY-MM-DD] | piwork ↔ opencode ↔ dsh | [Descripción] | [Cómo se resolvió] | [Rol] |