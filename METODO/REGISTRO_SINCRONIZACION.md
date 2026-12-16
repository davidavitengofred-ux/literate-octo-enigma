# Registro de sincronización

> Append-only. Una entrada por revisión, de la más reciente a la más antigua.
> Formato y reglas: [`SINCRONIZACION_ENTORNOS.md`](SINCRONIZACION_ENTORNOS.md).

## 2026-12-16 · Revisión semanal (ventana domingo–jueves)

**GitHub**
- `main` sincronizada con `origin/main`; sin divergencia; árbol limpio.

**Espacios leídos (solo lectura)**
- OpenCode y Pi: sin archivos nuevos o modificados desde el 2026-12-08 23:13.
- Charlas: sin charlas nuevas; la última es `charla_20261208_2245.txt` (ya integrada).

**Hallazgos**
- `[SIN CAMBIOS]` Los tres entornos llevan una semana sin actividad.
- `[PROPUESTA]` Los `01_ESTADO_ACTUAL.md` de Pi y OpenCode siguen siendo plantillas vacías
  (`[NOMBRE_PROYECTO]`, fase 0). El estado real está en `PROYECTOS/WEB_SERVICIOS/` (DSH). No se
  tocan: cada entorno completa los suyos.
- `[DECISIÓN]` Ninguna pendiente.

**Acciones en DSH**
- Corregido un formato roto en `01_ESTADO_ACTUAL.md` de `WEB_SERVICIOS`.
- Corregida la lectura de la marca de fecha del script (`InvariantCulture`).

**No se modificó** ninguna carpeta de OpenCode ni de Pi.

## 2026-12-08 · Sincronización completa (GitHub + OpenCode + Pi)

**GitHub**
- `pull --no-rebase`: ya al día (`e240c1b`); árbol limpio; remoto `literate-octo-enigma`.

**Espacios leídos (solo lectura)**
- OpenCode: 51 archivos con fecha 22:59 (consolidación copiada desde el repo).
- Pi: 52 archivos con fecha 22:58, más `charla_20261208_2245.txt`.

**Hallazgos**
- `[DECISIÓN]` La charla 22:45 aprueba el nombre comercial **Ebrozar** y deja pendientes teléfono,
  botón de WhatsApp, formulario (Formspree), foto, DNS y SEO. Integrado como D-005.
- `[SIN CAMBIOS]` El resto son copias de la consolidación, sin cambios de fondo.

**Acciones en DSH**
- Creado `METODO/SINCRONIZAR_ENTORNOS.ps1` y su marca de lectura.
- Actualizados `MAPA_REPOSITORIO.md`, `01_ESTADO_ACTUAL.md`, `03` (D-005) y `TAREAS.md`.

**No se modificó** ninguna carpeta de OpenCode ni de Pi.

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
