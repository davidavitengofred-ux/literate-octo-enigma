# Registro de sincronización

> Append-only. Una entrada por revisión, de la más reciente a la más antigua.
> Formato y reglas: [`SINCRONIZACION_ENTORNOS.md`](SINCRONIZACION_ENTORNOS.md).

## 2026-12-08 · Revisión inicial (lectura)

**Entornos leídos**
- `C:\Users\David\.opencode\opencodeworkplace` (solo lectura).
- `C:\Users\David\.pi\piwork` (solo lectura).

**Divergencias detectadas**
- `[DECISIÓN]` Dos verdades del mismo proyecto web: el brief y el HTML están en Pi; en OpenCode el
  estado dice «pendiente definir la web». Ya resuelto aquí creando `PROYECTOS/WEB_SERVICIOS` con el
  brief copiado (D-002 del proyecto).
- `[PROPUESTA]` `piwork/AGENTS.md` habla de cuatro funciones y «especialista técnico»; el método
  vigente usa cinco roles (con documentalista y desarrollador).
- `[PROPUESTA]` OpenCode duplica el sistema en cuatro documentos (`PROTOCOLO_MAESTRO`, dos resúmenes
  y `agents.md`). Conviene una sola fuente.
- `[SIN CAMBIOS]` Reglas, fases, memorias, autonomía y versiones coinciden con el método de DSH.

**Acciones en DSH**
- Creado `METODO/SINCRONIZACION_ENTORNOS.md` y este registro.
- Adoptadas prácticas: checklist de arranque, revisión del auditor, «skill-first» e historial de
  sesiones.

**Decisiones pendientes**
- Rol de cada entorno y modo (serie o paralelo).
- Si se unifica el método de OpenCode o se deja como histórico.

**No se modificó** ninguna carpeta de OpenCode ni de Pi.
