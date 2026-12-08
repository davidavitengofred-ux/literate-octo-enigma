# SKILL_INVESTIGACION.md — Procedimiento de investigación técnica

> **Nivel:** General (independiente de proveedor)
> **Rol que la ejecuta:** Investigador
> **Cuándo se usa:** Fase 1 (viabilidad), cualquier tarea que requiera buscar y contrastar información.

---

## 1. Principio

> Buscar, comparar fuentes, estimar alternativas, costes y riesgos. Entregar informe con fuentes citadas. **No diseña ni da por buena la solución.**

---

## 2. Pasos del procedimiento

### 1. Definir pregunta de investigación
- Qué se necesita saber exactamente.
- Qué criterio decide si la respuesta es suficiente.
- Tiempo máximo asignado (timebox).

### 2. Identificar fuentes
- Oficiales (docs, specs, RFCs, normas).
- Comparativas independientes (benchmarks, reviews técnicos).
- Casos reales (GitHub issues, StackOverflow, foros especializados).
- Competencia / referencias de mercado.
- **Registrar cada fuente con URL, fecha acceso, relevancia.**

### 3. Extraer y contrastar
- Leer ≥ 3 fuentes por punto clave si es posible.
- Detectar contradicciones y sesgos (marketing vs realidad).
- Anotar versión/fecha de la información (¿está obsoleta?).

### 4. Sintetizar
- Respuesta directa a la pregunta inicial.
- Tabla de alternativas con pros/contras/coste/riesgo.
- Nivel de confianza: Alto / Medio / Bajo (justificado).
- **Fuentes citadas en formato:** `[Título](URL) — Accedido YYYY-MM-DD — Relevancia: X/5`

### 5. Entregar
- Informe en Markdown (en `FUENTES_Y_DOCUMENTACION/` o `FASES/`).
- Presentar al coordinador con: hallazgos, recomendación, incertidumbres.
- Registrar decisiones derivadas en `03_REGISTRO_DECISIONES.md`.

---

## 3. Plantilla de informe

```markdown
# Informe de investigación — [Tema]

**Fecha:** [YYYY-MM-DD]
**Investigador:** [IA/Rol]
**Pregunta:** [Qué se necesitaba saber]
**Timebox:** [Horas/días asignados]

## Hallazgos
[Respuesta directa y sintetizada]

## Alternativas comparadas
| Opción | Pros | Contras | Coste | Riesgo | Confianza |
|--------|------|---------|-------|--------|-----------|
| A | ... | ... | € | ... | Alta/Media/Baja |
| B | ... | ... | € | ... | ... |

## Fuentes
1. [Título](URL) — YYYY-MM-DD — Relevancia: 5/5
2. [Título](URL) — YYYY-MM-DD — Relevancia: 4/5
...

## Incertidumbres / Gaps
- [Qué no se pudo confirmar y por qué]

## Recomendación
[Opción recomendada + justificación breve]
```

---

## 4. Reglas de calidad

- No copiar-pegar sin citar.
- No presentar opinión como hecho.
- Si una fuente es de parte (vendor), buscar confirmación independiente.
- Información > 12 meses sin confirmar reciente → marcar como "posiblemente obsoleta".
- Si no hay evidencia → **Hipótesis**, no Confirmado.