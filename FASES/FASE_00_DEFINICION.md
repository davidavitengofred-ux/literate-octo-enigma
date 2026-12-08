# Fase 0 · Definición

> **Objetivo:** Definir qué se construye, por qué, para quién y qué significa "terminado".
> **Gate:** G0 · Aprobación del objetivo
> **Entrada:** Idea inicial / Brief
> **Salida:** `00_DOCUMENTO_MAESTRO.md` completo y aprobado

---

## 1. Qué se hace en esta fase

- Redactar el documento maestro (identidad, problema, objetivo, resultado verificable, alcance, usuarios, requisitos, restricciones, criterios de éxito, riesgos).
- Identificar bloqueos iniciales (nombres, datos, accesos, decisiones pendientes).
- Validar que el objetivo es **único, medible y verificable**.
- Presentar a David para aprobación (G0).

---

## 2. Entregables

| Archivo | Estado | Notas |
|---------|--------|-------|
| `00_DOCUMENTO_MAESTRO.md` | Borrador / En revisión / Aprobado | Principal |
| `01_ESTADO_ACTUAL.md` | Inicializado | Refleja fase 0 |
| `02_PLAN_DE_FASES.md` | Inicializado | Esqueleto |
| `03_REGISTRO_DECISIONES.md` | Inicializado | Vacío salvo D-001 si hay |
| `04_REGISTRO_INCIDENCIAS.md` | Inicializado | Vacío |
| `05_REGISTRO_PRUEBAS.md` | Inicializado | Vacío |
| `FASES/FASE_00_DEFINICION.md` | Este archivo | Registro de la fase |

---

## 3. Criterios de aprobación (G0)

- [ ] Objetivo principal cabe en una frase sin "y también".
- [ ] Resultado final descrito con criterios medibles (qué, dónde, cómo se prueba, umbrales).
- [ ] Alcance claro: dentro y fuera explícitos.
- [ ] Requisitos con ID, tipo, prioridad y criterio de aceptación.
- [ ] Restricciones realistas (equipo, presupuesto, legal, técnico).
- [ ] Riesgos iniciales identificados con probabilidad/impacto/mitigación.
- [ ] Bloqueos listados con acción concreta para cada uno.
- [ ] David dice **"aprobado"** → registrado en `03_REGISTRO_DECISIONES.md` (D-001) con fecha.

---

## 4. Tareas típicas

| ID | Tarea | Rol | Estado |
|----|-------|-----|--------|
| T-001 | Redactar documento maestro v0.1 | Coordinador | |
| T-002 | Revisar y refinar con David | Coordinador + David | |
| T-003 | Registrar decisión G0 | Documentalista | |

---

## 5. Preguntas de validación antes de pedir G0

- ¿El objetivo resuelve el problema real declarado?
- ¿Se puede comprobar objetivamente si está terminado?
- ¿Hay algo en "Fuera" que debería estar en "Dentro"?
- ¿Los requisitos cubren todo el alcance?
- ¿Los bloqueos son accionables o son excusas?

---

## 6. Registro de esta fase

| Fecha | Evento | Detalle |
|-------|--------|---------|
| [YYYY-MM-DD] | Fase iniciada | Brief recibido, documentos inicializados |
| [YYYY-MM-DD] | G0 solicitado | Documento maestro v0.X presentado |
| [YYYY-MM-DD] | G0 aprobado / rechazado | Decisión D-001 registrada |