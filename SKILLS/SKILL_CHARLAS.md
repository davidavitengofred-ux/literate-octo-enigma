# SKILL_CHARLAS.md — Protocolo de registro de charlas (ideas, porqués, cómos)

> **Nivel:** General (independiente de proveedor)
> **Cuándo se usa:** Cada vez que el usuario diga **"vamos a hacer un prompt de una charla"** o **"vamos a charlar"**.
> **Carpeta:** `C:\Users\David\.pi\piwork\charlas\`
> **Frecuencia de lectura:** Una vez por semana (domingo a jueves) + al inicio de sesión si hay archivos nuevos.

---

## 1. Principio

> Las charlas son el **porqué y el cómo** del proyecto. No son tareas ni entregables: son el pensamiento en bruto que luego se refina en documentos maestros. Se guardan crudas, con fecha/hora, para trazabilidad completa.

---

## 2. Disparador (trigger)

Cuando el usuario diga **exactamente** alguna de estas frases (o variación clara):
- `"vamos a hacer un prompt de una charla"`
- `"vamos a charlar"`
- `"guarda esta charla"`
- `"charla:"` (como prefijo)

**Todo lo que siga a esa frase se interpreta como el contenido de la charla** y se guarda automáticamente.

---

## 3. Formato de archivo

**Nombre:** `charla_YYYYMMDD_HHMMSS.txt`
- Ejemplo: `charla_20261208_143022.txt`

**Contenido mínimo:**
```
CHARLA - [TÍTULO O TEMA]
=========================
Fecha: YYYY-MM-DD HH:MM:SS
Usuario: David
Entorno: C:\Users\David\.pi\piwork
Proyecto: [NOMBRE_PROYECTO activo o "Ninguno"]

CONTEXTO
--------
[Qué motivó la charla: duda, idea, bloqueo, descubrimiento, decisión...]

CONTENIDO
---------
[Lo que dijo el usuario + lo que respondió la IA, tal cual. Sin editar.]

INSIGHTS / DECISIONES EMERGENTES
--------------------------------
- [Idea clave 1]
- [Decisión provisional 2]
- [Pregunta abierta 3]

ACCIONES SUGERIDAS
------------------
- [ ] [Tarea concreta para refinar esto en documentos maestros]
- [ ] [Investigación necesaria]
- [ ] [Actualizar 00_DOCUMENTO_MAESTRO.md / 02_PLAN_DE_FASES.md / etc.]
```

---

## 4. Procedimiento de guardado

1. **Detectar trigger** → usuario dice frase clave.
2. **Generar timestamp** actual (YYYYMMDD_HHMMSS).
3. **Crear archivo** en `C:\Users\David\.pi\piwork\charlas\charla_YYYYMMDD_HHMMSS.txt`.
4. **Escribir contenido** con el formato arriba.
5. **Confirmar al usuario:** `"Charla guardada: charla_YYYYMMDD_HHMMSS.txt"`
6. **NO procesar ni refinar ahora** — solo guardar. El refinamiento es tarea aparte (Fase 0/1).

---

## 5. Lectura semanal (obligatoria)

**Cuándo:** Una vez por semana, en la sesión de sincronización (domingo–jueves).
**Qué hacer:**
1. Leer **todos** los `.txt` de `charlas/` creados desde la última lectura.
2. Extraer:
   - Ideas recurrentes → candidatas a `00_DOCUMENTO_MAESTRO.md` (objetivo, alcance, requisitos).
   - Decisiones implícitas → candidatas a `03_REGISTRO_DECISIONES.md`.
   - Bloqueos/dudas → candidatas a `04_REGISTRO_INCIDENCIAS.md` o `01_ESTADO_ACTUAL.md` §4.
   - Preguntas abiertas → investigación (Fase 1) o aparcamiento.
3. Registrar en `HISTORIAL_SESIONES.md` qué charlas se procesaron y qué se extrajo.
4. **No borrar ni mover** las charlas originales — son inmutables (append-only).

---

## 6. Integración con DeepSeek Harness

Cuando DeepSeek Harness se sincronice:
- Tendrá acceso de **lectura** a `charlas/`.
- Podrá proponer refinamientos basados en patrones de las charlas.
- **No escribirá** en `charlas/` — solo el usuario (David) dispara charlas, y esta IA las guarda.

---

## 7. Ejemplo de uso

> **Usuario:** "vamos a charlar: se me ocurre que en vez de WhatsApp podríamos poner un formulario que guarde en Google Sheets, así no dependemos de que el cliente tenga WhatsApp"
>
> **IA:** *Guarda automáticamente `charla_20261208_152210.txt` con ese contenido.*
>
> **IA:** "Charla guardada: charla_20261208_152210.txt"
>
> *Semana siguiente, en sincronización:*
> - IA lee la charla.
> - Extrae: "Alternativa a WhatsApp: formulario → Google Sheets".
> - Propone: añadir a `00_DOCUMENTO_MAESTRO.md` §5 (Alcance) o §7 (Requisitos) como opción R-XX.
> - Registra en `03_REGISTRO_DECISIONES.md` como `PROPUESTA` pendiente de G0/G2.

---

## 8. Checklist para la IA (al detectar trigger)

- [ ] ¿El usuario dijo frase trigger? → Sí/No
- [ ] Generar timestamp `YYYYMMDD_HHMMSS`.
- [ ] Crear archivo `charla_YYYYMMDD_HHMMSS.txt` en `charlas/`.
- [ ] Escribir con formato estándar.
- [ ] Confirmar al usuario.
- [ ] **No** ejecutar nada más con ese contenido hasta la lectura semanal.

---

> **Regla de oro:** Las charlas son **solo memoria cruda**. El refinamiento ocurre en los documentos maestros siguiendo el protocolo de tareas (proponer → autorizar → ejecutar → verificar → documentar).