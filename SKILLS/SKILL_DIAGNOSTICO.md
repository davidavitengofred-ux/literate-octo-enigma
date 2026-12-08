# SKILL_DIAGNOSTICO.md — Procedimiento de diagnóstico de incidencias

> **Nivel:** General (independiente de proveedor)
> **Rol que la ejecuta:** Auditor / Desarrollador (según fase)
> **Cuándo se usa:** Fase 4 (pruebas), cualquier incidencia (I-XXX) abierta.

---

## 1. Principio

> Investigar causas raíz, no síntomas. Proponer soluciones con verificación definida. **No arreglar sin autorización si afecta a diseño/decisiones aprobadas.**

---

## 2. Protocolo completo (incidencia I-XXX)

### 1. Detectar y registrar
- Qué ocurrió (factual, reproducible).
- Cuándo, dónde, quién lo vio.
- Severidad: **Crítica / Alta / Media / Baja** (ver matriz).

### 2. Clasificar tipo
| Tipo | Ejemplos |
|------|----------|
| **Información** | Dato erróneo, fuente obsoleta, requisito mal interpretado |
| **Diseño** | Arquitectura no cubre requisito, decisión técnica errónea |
| **Ejecución** | Bug de código, error de implementación, configuración |
| **Herramienta** | Fallo de dependencia, API, navegador, entorno |

### 3. Investigar causas (5 porqués / Ishikawa)
- Preguntar "¿por qué?" hasta causa raíz (no síntoma).
- Revisar: cambios recientes, dependencias, entorno, datos, suposiciones.
- **Registrar hipótesis descartadas** (evita bucles).

### 4. Proponer soluciones
- Mínimo 2 opciones si es posible.
- Para cada una: pros, contras, coste, riesgo, tiempo, **verificación definida**.
- Marcar si afecta a diseño/decisiones aprobadas (→ requiere gate).

### 5. Definir verificación
- Cómo se comprobará que la solución funciona (prueba P-XXX).
- Qué evidencia se generará.
- Prueba de regresión para asegurar que no rompe nada.

### 6. Autorizar
- Si **no** afecta diseño/aprobaciones → ejecutar con aviso.
- Si **sí** afecta → **detener y solicitar aprobación** (gate G#).
- Registrar en `03_REGISTRO_DECISIONES.md` (D-XXX).

### 7. Ejecutar y verificar
- Aplicar solución en pasos reversibles.
- Ejecutar prueba de verificación (P-XXX).
- Ejecutar prueba de regresión (smoke test).

### 8. Documentar y cerrar
- Actualizar `04_REGISTRO_INCIDENCIAS.md` (estado → RESUELTA).
- Actualizar `01_ESTADO_ACTUAL.md` y `05_REGISTRO_PRUEBAS.md`.
- **Lección aprendida:** ¿cómo evitar recurrencia? (proceso, checklist, test).

---

## 3. Matriz de severidad

| Severidad | Definición | SLA respuesta | Ejemplo |
|-----------|------------|---------------|---------|
| **Crítica** | Bloquea gate, pérdida de datos, seguridad, irreversible | Inmediato | Borrado docs, vulnerabilidad, build roto |
| **Alta** | Funcionalidad principal rota, criterio de aceptación no cumple | < 4h | Contacto no funciona, carga > 5s |
| **Media** | Funcionalidad secundaria, UX degradada, deuda técnica | < 24h | Contraste bajo, typo, warning consola |
| **Baja** | Cosmético, mejora, documentación menor | Próxima iteración | Pixel off, comentario faltante |

---

## 4. Regla de integridad

> **Si se detecta que una decisión anterior era incorrecta:**
> 1. No ocultar, no modificar retroactivamente.
> 2. Registrar incidencia señalando el error.
> 3. Conservar historial (append-only).
> 3. Proponer corrección con verificación.
> 4. Solicitar autorización (afecta a decisión aprobada).

---

## 5. Plantilla (ya en `04_REGISTRO_INCIDENCIAS.md`)

```markdown
## I-XXX — [Título]

**Fecha:** [YYYY-MM-DD] | **Detectada por:** [Rol] | **Fase/Tarea:** [Contexto]
**Severidad:** Crítica/Alta/Media/Baja | **Tipo:** Info/Diseño/Ejecución/Herramienta

### 1. Qué ocurrió
[Factual, reproducible]

### 2. Investigación (5 porqués)
1. ¿Por qué? → [Respuesta]
2. ¿Por qué? → [Respuesta]
...
**Causa raíz:** [Conclusión]

### 3. Soluciones propuestas
| Opción | Pros | Contras | Coste | Riesgo | Verificación | Afecta gate? |
|--------|------|---------|-------|--------|--------------|--------------|
| A | ... | ... | ... | ... | P-XXX | Sí/No |
| B | ... | ... | ... | ... | P-YYY | Sí/No |

### 4. Autorización
- Gate afectado: G# / Ninguno
- Aprobación: [Pendiente / David - YYYY-MM-DD]

### 5. Ejecución y verificación
- Solución aplicada: [Opción X]
- Prueba P-XXX: PASS/FAIL
- Regresión: PASS/FAIL

### 6. Cierre
- **Estado final:** RESUELTA / NO_REPRODUCIBLE / WONTFIX
- **Fecha:** [YYYY-MM-DD]
- **Lección aprendida:** [Para evitar recurrencia]
```