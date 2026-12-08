# SKILL_DOCUMENTACION.md — Procedimiento de documentación y actualización de memoria

> **Nivel:** General (independiente de proveedor)
> **Rol que la ejecuta:** Documentalista
> **Cuándo se usa:** Continuo (cada tarea), Fase 6 (cierre), informe de continuidad.

---

## 1. Principio

> Mantener estado, decisiones, incidencias y pruebas **al día y consistentes**. La memoria documental es la referencia común. **No decide ni valida nada.**

---

## 2. Qué documenta y cuándo

| Documento | Cuándo actualizar | Quién (rol) |
|-----------|-------------------|-------------|
| `01_ESTADO_ACTUAL.md` | **Cada tarea** (hecho/verificado/falta) | Documentalista / Desarrollador |
| `03_REGISTRO_DECISIONES.md` | Al tomar/proponer decisión (D-XXX) | Coordinador / Documentalista |
| `04_REGISTRO_INCIDENCIAS.md` | Al detectar/cerrar incidencia (I-XXX) | Auditor / Documentalista |
| `05_REGISTRO_PRUEBAS.md` | Al ejecutar prueba (P-XXX) | Auditor |
| Ficha de fase (`FASES/FASE_XX.md`) | Al cambiar estado de fase/gate | Coordinador |
| `02_PLAN_DE_FASES.md` | Si cambia planificación/dependencias | Coordinador |
| `HISTORIAL_SESIONES.md` | **Fin de cada sesión** (informe continuidad) | Coordinador |
| `MANTENIMIENTO.md` | Fase 6 (cierre) | Documentalista |

---

## 3. Reglas de escritura

### Formato
- **Markdown** con tablas para datos estructurados.
- **Fechas ISO** (`YYYY-MM-DD`) en todo.
- **IDs consistentes:** D-XXX, I-XXX, P-XXX, T-XXX.
- **Estados controlados:** vocabularios definidos en cada archivo.

### Estilo
- **Hechos, no intenciones.** "Se completó X y se verificó con P-123" ✓ / "Se va a hacer X" ✗
- **Append-only:** no borrar, no reescribir entradas antiguas. Corrección = nueva entrada referenciando anterior.
- **Trazabilidad:** cada entrada cita IDs relacionados (R-XX, D-XXX, I-XXX, P-XXX, T-XXX).
- **Una línea de resumen** al inicio de cada sección nueva.

### Calidad
- Si no hay evidencia → no se marca como hecho (va a "En curso" o "Pendiente").
- Si hay discrepancia entre documentos → **incidencia I-XXX** y parada hasta resolver.
- Revisión cruzada semanal (sincronización 3 entornos): consistencia entre `piwork`, `opencodeworkplace`, `dshworkplace`.

---

## 4. Informe de continuidad (fin de sesión — obligatorio)

Se escribe en chat **y** se refleja en `01_ESTADO_ACTUAL.md` §8.

```markdown
## Informe de continuidad — [YYYY-MM-DD]

**1. ¿En qué fase estamos?**
Fase X · [Nombre] · Gate G[#] [pendiente/aprobado]

**2. ¿Qué se consiguió hoy?**
- [Logro 1 verificado con P-XXX]
- [Logro 2 verificado con P-YYY]

**3. ¿Qué se comprobó realmente?**
- [Evidencia concreta, no impresión]

**4. ¿Qué problemas siguen abiertos?**
- I-XXX: [descripción] — Severidad — Bloquea: [Fase/Tarea]
- [Bloqueo: nombre comercial, foto, DNS...]

**5. ¿Qué decisiones necesitan aprobación?**
- D-XXX: [descripción] — Gate G[#] — Desde: [YYYY-MM-DD]

**6. ¿Cuál es la siguiente tarea concreta?**
[T-XXX — Descripción accionable — Rol — Timebox]
```

---

## 5. Sincronización entre 3 entornos (cada 5 días dom-jue + bajo demanda)

**Protocolo:**
1. `git status` + `git fetch` en cada entorno → confirmar sincronizado con GitHub.
2. Comparar `01_ESTADO_ACTUAL.md`, `03_REGISTRO_DECISIONES.md`, `04_REGISTRO_INCIDENCIAS.md`, `05_REGISTRO_PRUEBAS.md` entre los 3.
3. Resolver divergencias (append-only: conservar ambas versiones con nota de fusión).
4. Actualizar `PLUGINS_SKILLS_ACTIVOS.md` (lista compartida).
5. Registrar sincronización en `HISTORIAL_SESIONES.md` de cada entorno.

**Entornos:**
1. `C:\Users\David\.pi\piwork` (pi/pi-web)
2. `C:\Users\David\.opencode\opencodeworkplace` (OpenCode + Ponytail)
3. `C:\Users\David\.dsh\dshworkplace` (DSH + plantillas + WEB_SERVICIOS)

---

## 6. Archivado y respaldos (Fase 6)

- Backup completo (código + docs + assets) → ZIP + tag git `v1.0-<proyecto>`.
- Verificación de restauración (probar descomprimir y abrir).
- Guardar en **2 ubicaciones** (local + nube / disco externo).
- `MANTENIMIENTO.md` con: qué vigilar, cómo actualizar, credenciales (referenciadas), contactos, calendario.
- Mover proyecto a `RESPALDOS/` o repo de archivo.
- Cerrar/migrar incidencias pendientes.

---

## 7. Checklist rápida por tarea (documentalista)

- [ ] `01_ESTADO_ACTUAL.md` actualizado (hecho/verificado/falta/bloqueos).
- [ ] Si decisión → `03_REGISTRO_DECISIONES.md` (D-XXX con fecha, gate, aprobador).
- [ ] Si incidencia → `04_REGISTRO_INCIDENCIAS.md` (I-XXX completa).
- [ ] Si prueba → `05_REGISTRO_PRUEBAS.md` (P-XXX con evidencia).
- [ ] Si cambia fase/gate → ficha `FASES/FASE_XX.md` + `02_PLAN_DE_FASES.md`.
- [ ] Fin de sesión → informe continuidad en chat + `01_ESTADO_ACTUAL.md` §8.
- [ ] Cada 5 días → sincronización 3 entornos + GitHub.