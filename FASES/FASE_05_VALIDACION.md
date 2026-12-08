# Fase 5 · Validación

> **Objetivo:** Verificar que se cumplen los requisitos originales y que el resultado funciona.
> **Gate:** G5 · Aceptación humana
> **Entrada:** G4 aprobado + `05_REGISTRO_PRUEBAS.md` completo
> **Salida:** Informe de validación + G5 registrada

---

## 1. Qué se hace

- Contraste exhaustivo: cada requisito (R-XX) vs realidad comprobada.
- Pruebas de usuario real (David + usuarios piloto si aplica).
- Verificar criterios de éxito medibles del documento maestro (sección 9).
- Validar en entorno real (dominio, hosting, red real, dispositivos reales).
- Documentar desviaciones: si algo no cumple, ¿es aceptable? ¿requiere corrección?

---

## 2. Entregables

| Archivo | Estado |
|---------|--------|
| Informe de validación (en `FASES/` o raíz) | Aprobado |
| `01_ESTADO_ACTUAL.md` | Fase 5 completada |
| `03_REGISTRO_DECISIONES.md` | D-XXX de aceptación/concesiones |
| `05_REGISTRO_PRUEBAS.md` | Cerrado con firma final |

---

## 3. Criterios de aprobación (G5)

- [ ] Todos los criterios de éxito del `00_DOCUMENTO_MAESTRO.md` (sección 9) cumplidos.
- [ ] Pruebas de usuario real superadas.
- [ ] Desviaciones documentadas y aceptadas explícitamente por David.
- [ ] No hay sorpresas: todo lo que se prometió está y funciona.
- [ ] David dice **"aceptado"** → G5 registrada con fecha y firma.

---

## 4. Tareas típicas

| ID | Tarea | Rol |
|----|-------|-----|
| T-501 | Contraste requisito a requisito (R-XX vs P-XX) | Auditor |
| T-502 | Prueba en entorno real (dominio, red, dispositivos) | Auditor + David |
| T-503 | Prueba con usuario piloto (si aplica) | Investigador |
| T-504 | Redacción informe de validación | Auditor |
| T-505 | Presentación y solicitud G5 | Coordinador |

---

## 5. Registro

| Fecha | Evento | Detalle |
|-------|--------|---------|
| [YYYY-MM-DD] | Fase iniciada | G4 aprobado |
| [YYYY-MM-DD] | Validación completada | Informe listo |
| [YYYY-MM-DD] | G5 solicitado | Presentado a David |
| [YYYY-MM-DD] | G5 aceptado / rechazado | Decisión final registrada |