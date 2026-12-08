# SKILL_VERIFICACION.md — Procedimiento de verificación y pruebas

> **Nivel:** General (independiente de proveedor)
> **Rol que la ejecuta:** Auditor
> **Cuándo se usa:** Fase 4 (pruebas), Fase 5 (validación), cualquier comprobación crítica.

---

## 1. Principio

> Comprobar con evidencia real, no con impresiones. Buscar activamente fallos, no solo confirmar lo que se cree. **En validaciones críticas, usar contexto fresco (otra sesión/subagente).**

---

## 2. Pasos del procedimiento

### 1. Definir qué se verifica
- Requisito asociado (R-XX del documento maestro).
- Criterio de aceptación medible (umbral numérico o binario).
- Método: manual / script / herramienta / usuario real.

### 2. Preparar entorno de prueba
- Estado conocido (limpio, versionado).
- Datos de prueba representativos.
- Herramientas calibradas (Lighthouse, axe, WebPageTest, etc.).

### 3. Ejecutar prueba
- Seguir pasos documentados exactamente.
- Capturar evidencia: captura, log, métrica, vídeo.
- Registrar **inmediatamente** en `05_REGISTRO_PRUEBAS.md` (P-XXX).

### 4. Evaluar resultado
- **PASS:** cumple criterio, evidencia archivada.
- **FAIL:** no cumple → abrir incidencia (I-XXX) con protocolo completo.
- **BLOQUEADA:** no se pudo ejecutar → razón + plan para desbloquear.

### 5. Regresión (si hubo corrección)
- Tras resolver incidencia, repetir prueba (P-XXXb).
- Confirmar que no se rompió nada más (smoke test).

### 6. Firmar
- Auditor registra: ID, fecha, método, resultado, evidencia, observaciones.
- Si es validación crítica (G4/G5): **contexto fresco obligatorio**.

---

## 3. Tipos de prueba y herramientas sugeridas

| Categoría | Qué verifica | Herramientas | Umbral típico |
|-----------|--------------|--------------|---------------|
| Funcional | R-XX cumple | Manual, Playwright, script | 100% casos PASS |
| Rendimiento | Carga, peso, TTFB | Lighthouse, WebPageTest | < 2s 3G, < 500KB |
| Accesibilidad | WCAG 2.1 AA básico | axe, WAVE, teclado | 0 críticos, 0 graves |
| SEO local | Título, meta, structured data | Lighthouse, Rich Results Test | ≥ 90 |
| Compatibilidad | Móvil/escritorio, navegadores | BrowserStack, real devices | Sin roturas visuales |
| Seguridad | HTTPS, headers, formularios | Manual, OWASP checklist | A+ en SSL Labs |

---

## 4. Plantilla de registro (ya en `05_REGISTRO_PRUEBAS.md`)

```markdown
## P-XXX — [Nombre]

**Fecha:** [YYYY-MM-DD] | **Requisito:** R-XX | **Fase/Gate:** [#/G#]
**Ejecutada por:** [Auditor] | **Contexto fresco:** Sí/No

### Qué se prueba
[Descripción medible]

### Método
- Herramienta: [...]
- Pasos: [1. ... 2. ...]
- Criterio: [umbral]

### Resultado
- **Estado:** PASS / FAIL / BLOQUEADA
- **Evidencia:** [ruta/archivo]
- **Observaciones:** [si FAIL/BLOQUEADA]

### Seguimiento si FAIL
- Incidencia: I-XXX
- Regresión: P-XXXb
```

---

## 5. Reglas innegociables

- **No hay PASS sin evidencia archivada.**
- **No hay "creo que funciona" — solo "probado y evidenciado".**
- **Auditor ≠ Desarrollador** en validaciones críticas (contexto fresco).
- Si el auditor no puede verificar algo → **BLOQUEADA**, no PASS.
- Falso positivo (decir PASS y fallar después) → incidencia de proceso.