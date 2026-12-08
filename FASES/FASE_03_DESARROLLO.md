# Fase 3 · Desarrollo / Construcción

> **Objetivo:** Ejecutar el trabajo en tareas pequeñas, documentando cada avance.
> **Gate:** G3 · Revisión de entregables
> **Entrada:** G2 aprobado + `DISENO.md` + `02_PLAN_DE_FASES.md` completo
> **Salida:** Entregables parciales verificados listos para pruebas

---

## 1. Qué se hace

- Implementar según diseño aprobado, **sin desviaciones**.
- Trabajar en tareas atómicas (una cosa a la vez).
- Cada tarea: proponer → autorizar → ejecutar → verificar → documentar.
- Commits frecuentes con mensajes claros.
- Registrar decisiones técnicas en `03_REGISTRO_DECISIONES.md`.
- Registrar incidencias en `04_REGISTRO_INCIDENCIAS.md`.

---

## 2. Entregables

| Archivo | Estado |
|---------|--------|
| Entregables técnicos en `sitio/` / `src/` / según proyecto | Verificados (G3) |
| `01_ESTADO_ACTUAL.md` | Actualizado tarea a tarea |
| `03_REGISTRO_DECISIONES.md` | D-XXX técnicas |
| `04_REGISTRO_INCIDENCIAS.md` | I-XXX si surgen |
| `05_REGISTRO_PRUEBAS.md` | P-XXX de verificación interna |

---

## 3. Criterios de aprobación (G3)

- [ ] Todas las tareas del plan de fase 3 completadas y verificadas.
- [ ] Cada entregable tiene su prueba registrada (PASS).
- [ ] No hay incidencias CRÍTICA/ALTA abiertas sin plan de resolución.
- [ ] Código/documentación sigue estándares acordados.
- [ ] David revisa y aprueba → G3 registrado.

---

## 4. Tareas típicas (ejemplo web)

| ID | Tarea | Rol |
|----|-------|-----|
| T-301 | Maquetar base (HTML/CSS/estructura) | Desarrollador |
| T-302 | Integrar contenidos reales (textos, imágenes) | Desarrollador |
| T-303 | Implementar funcionalidades (contacto, calendario) | Desarrollador |
| T-304 | Optimizar peso, imágenes, rendimiento | Desarrollador |
| T-305 | Verificación interna de cada entregable | Auditor (contexto fresco) |

---

## 5. Regla clave

> **Una tarea principal activa, máx. dos secundarias.** Ideas nuevas → aparcamiento.
> Si aparece bloqueo → `BLOCKED` en estado, incidencia registrada, no se improvisa.

---

## 6. Registro

| Fecha | Evento | Detalle |
|-------|--------|---------|
| [YYYY-MM-DD] | Fase iniciada | G2 aprobado |
| [YYYY-MM-DD] | T-XXX completada | Verificada P-XXX |
| [YYYY-MM-DD] | G3 solicitado | Todos los entregables listos |
| [YYYY-MM-DD] | G3 aprobado / rechazado | Decisión registrada |