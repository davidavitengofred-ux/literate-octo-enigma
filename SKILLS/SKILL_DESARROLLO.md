# SKILL_DESARROLLO.md — Procedimiento de desarrollo / construcción

> **Nivel:** General (independiente de proveedor)
> **Rol que la ejecuta:** Desarrollador
> **Cuándo se usa:** Fase 3 (desarrollo), cualquier tarea de construcción/implementación.

---

## 1. Principio

> Construir, ejecutar y documentar **dentro de lo autorizado**. Entregable verificable. **No cambia alcance ni diseño aprobado.**

---

## 2. Pasos del procedimiento

### 1. Leer especificación autorizada
- `DISENO.md` + `02_PLAN_DE_FASES.md` (tareas T-3XX).
- Requisitos trazados (R-XX).
- Qué **no** tocar (límites explícitos).

### 2. Planificar tarea atómica
- Una cosa a la vez (regla: 1 principal, máx. 2 secundarias).
- Definir criterio de "hecho" para esta tarea (qué se verifica).
- Estimar tiempo (timebox).

### 3. Implementar en pasos reversibles
- Commits frecuentes, mensajes semánticos (`feat:`, `fix:`, `refactor:`).
- No "mejoras" no pedidas (scope creep → aparcamiento).
- Si surge duda/límite/oportunidad → **parar y proponer** (vuelve a protocolo paso 2).

### 4. Auto-verificación inmediata
- Ejecutar prueba asociada (P-XXX) antes de declarar listo.
- Si FAIL → corregir en la misma tarea, no dejar para después.
- Registrar en `05_REGISTRO_PRUEBAS.md`.

### 5. Documentar lo hecho
- Actualizar `01_ESTADO_ACTUAL.md` (hecho y verificado).
- Si decisión técnica → `03_REGISTRO_DECISIONES.md` (D-XXX).
- Si incidencia → `04_REGISTRO_INCIDENCIAS.md` (I-XXX).
- Código/docs: comentarios solo donde aporte valor (por qué, no qué).

### 6. Entregar al auditor
- Código/documento en ubicación acordada.
- Evidencia de auto-verificación (P-XXX PASS).
- Qué falta / riesgos conocidos.

---

## 3. Estándares de código / entrega (mínimos)

| Aspecto | Estándar |
|---------|----------|
| Commits | Convencional (`tipo: descripción`) |
| Ramas | `main` siempre deployable; features en ramas cortas |
| Nombrado | Inglés, descriptivo, consistente |
| Comentarios | Solo "por qué" complejo; nada obvio |
| Dependencias | Justificadas en `03_REGISTRO_DECISIONES.md` |
| Peso/performance | Validado contra R-XX antes de commit |

---

## 4. Plantilla de tarea de desarrollo

```markdown
## T-XXX — [Nombre tarea]

**Fecha:** [YYYY-MM-DD] | **Rol:** Desarrollador
**Especificación:** [Ref. DISENO.md / T-3XX del plan]
**Requisitos:** R-XX, R-YY

### Qué voy a hacer
1. [Paso concreto]
2. [Paso concreto]

### Qué NO voy a tocar
- [Archivos/funcionalidades fuera de scope]

### Criterio de "hecho" (auto-verificación)
- [Prueba P-XXX PASS]
- [Evidencia: captura/log/métrica]

### Riesgos / Incertidumbres
- [Qué podría salir mal]
```

---

## 5. Reglas innegociables

- **No código sin prueba asociada** (aunque sea manual documentada).
- **No commit sin actualizar `01_ESTADO_ACTUAL.md`** si cambia lo "hecho".
- **No decisiones de arquitectura** sin pasar por coordinador + `03_REGISTRO_DECISIONES.md`.
- **No dependencias nuevas** sin ficha de plugin/herramienta (ver AGENTS.md §11).
- Si la tarea crece → dividir, no apilar.