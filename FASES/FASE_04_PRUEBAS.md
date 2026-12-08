# Fase 4 · Pruebas y corrección

> **Objetivo:** Comprobar resultados, detectar errores, investigar causas y corregir.
> **Gate:** G4 · Sin fallos críticos
> **Entrada:** G3 aprobado + entregables en `sitio/` / `src/`
> **Salida:** `05_REGISTRO_PRUEBAS.md` completo + incidencias resueltas

---

## 1. Qué se hace

- Ejecutar **todas** las pruebas definidas en `05_REGISTRO_PRUEBAS.md` (fase 4).
- Pruebas funcionales, de carga, accesibilidad, SEO, compatibilidad, seguridad.
- **Auditor con contexto fresco** (otra sesión/subagente) para validaciones críticas.
- Cada fallo → incidencia (protocolo completo: detectar → investigar → proponer → verificar → autorizar → ejecutar → documentar).
- No se avanza con fallos CRÍTICA/ALTA sin resolver.

---

## 2. Entregables

| Archivo | Estado |
|---------|--------|
| `05_REGISTRO_PRUEBAS.md` | Completo con resultados PASS/FAIL |
| `04_REGISTRO_INCIDENCIAS.md` | I-XXX resueltas o con plan |
| `01_ESTADO_ACTUAL.md` | Actualizado |
| Entregables corregidos | Listos para validación |

---

## 3. Criterios de aprobación (G4)

- [ ] 100% pruebas planificadas ejecutadas.
- [ ] 0 fallos CRÍTICA abiertos.
- [ ] 0 fallos ALTA abiertos sin plan de resolución aprobado.
- [ ] Fallos MEDIA/BAJA documentados y aceptados o en plan.
- [ ] Auditor firma veredicto (contexto fresco).
- [ ] David aprueba → G4 registrado.

---

## 4. Tipos de prueba mínimas

| Categoría | Qué se verifica | Herramienta típica |
|-----------|-----------------|-------------------|
| Funcional | Requisitos R-XX cumplidos | Manual / Script |
| Carga / Rendimiento | < 2s, < 500KB, 3G simulado | Lighthouse / WebPageTest |
| Accesibilidad | Contraste, teclado, semántica | axe / WAVE / Manual |
| SEO local | Título, meta, datos estructurados | Lighthouse / Manual |
| Compatibilidad | Móvil, escritorio, navegadores | BrowserStack / Manual |
| Seguridad | HTTPS, headers, formularios | Manual / OWASP checklist |

---

## 5. Registro

| Fecha | Evento | Detalle |
|-------|--------|---------|
| [YYYY-MM-DD] | Fase iniciada | G3 aprobado |
| [YYYY-MM-DD] | P-XXX ejecutada | PASS / FAIL → I-XXX si FAIL |
| [YYYY-MM-DD] | G4 solicitado | Sin fallos críticos |
| [YYYY-MM-DD] | G4 aprobado / rechazado | Decisión registrada |