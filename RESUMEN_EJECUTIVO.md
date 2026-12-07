# RESUMEN EJECUTIVO — Sistema de trabajo con IA

**Fecha:** 08-09 dic 2026  
**Carpeta:** `C:\Users\David\.opencode\opencodeworkplace`  
**Repo:** `https://github.com/davidavitengofred-ux/literate-octo-enigma.git` (rama `main`)

---

## Entorno

| Elemento | Estado |
|----------|--------|
| Git | ✅ Instalado, usuario configurado, rama `main`, remoto GitHub vinculado |
| OpenCode | ✅ Activo, lee `agents.md` automáticamente |
| Ponytail | ✅ Plugin v5.3.3 instalado, nivel `full` |
| `opencode browse` | ✅ Funcional (Chrome, Google Maps, GitHub accesibles) |
| GitHub CLI (`gh`) | ❌ No instalado en el PC |
| EGM (elephant-goldfish) | ❌ No instalable directamente en OpenCode; aplicar manualmente con `.md` |
| Dominio `ebrozar.es` | ✅ Comprado en DonDominio; DNS pendiente |

---

## Archivos creados

- `agents.md` — Filosofía (5 reglas), protocolo 7 pasos, estados, comandos Ponytail
- `00_DOCUMENTO_MAESTRO.md` — Objetivo, alcance, criterios de éxito
- `01_ESTADO_ACTUAL.md` — Dónde estamos, qué falta
- `02_PLAN_DE_FASES.md` — 7 fases con stage gates
- `03_REGISTRO_DECISIONES.md` — Decisiones tomadas y pendientes
- `04_REGISTRO_INCIDENCIAS.md` — Errores y soluciones (vacío, listo)
- `05_REGISTRO_PRUEBAS.md` — Pruebas realizadas (7 registradas)
- `FASES/FASE_00_DEFINICION.md` + `FASES/README.md`
- `opencode.json`, `skills/ponytail/SKILL.md`, `.opencode/plugins/ponytail/README.md`
- `RESUMEN_SISTEMA_TRABAJO.md`, `HISTORIAL_SESIONES.md`, `RESUMEN_EJECUTIVO.md`

---

## Metodología acordada

**5 reglas:** 1 objetivo verificable; fases sin avanzar sin validar; documentación compartida en `.md`; errores/pruebas/decisiones registradas; tú conservas el control.

**7 etapas:** Definición → Investigación → Diseño → Desarrollo → Pruebas → Validación → Cierre.  
**Estado actual:** FASE_00_DEFINICION (pendiente tu aprobación para pasar a FASE_01).

**Protocolo por tarea:** Consultar → Proponer → Autorizar → Ejecutar → Verificar → Documentar → Entregar.

**Estados:** Confirmado / Hipótesis / Propuesta / Aprobado.

**Proyecto A (sistema de trabajo) vs Proyectos B,C,D (ideas reales):** Primero terminar y probar el sistema A (este), luego usarlo para la web de servicios y otros.

**Instrucciones maestras:** Crear `PROTOCOLO_MAESTRO_DE_TRABAJO_IA.md` (10 apartados: identidad, objetivos, metodología, autonomía, verificación, incidencias, memoria, colaboración, entregas, aprobaciones). Luego adaptadores por herramienta. Skills solo cuando se detecten procedimientos repetitivos.

---

## Pendiente inmediato

Responder 5 preguntas para definir la web de servicios:

1. ¿Qué servicios ofrecer?
2. ¿Para quién es la web?
3. ¿Cómo saber que está terminada?
4. ¿Qué herramientas de IA has usado?
5. ¿Cuánto tiempo por semana?

**Nada se crea hasta que tú lo apruebes.**

---

## Notas adicionales

- No hay extensión de memoria automática que aprenda de errores; la memoria está en los archivos `04_REGISTRO_INCIDENCIAS.md` y `05_REGISTRO_PRUEBAS.md`.
- Búsqueda Google Maps: ~8 empresas de reparación de motosierras/motocultores/desbrozadoras en área ~100 km; no hay total nacional ni filtro para excluir Zaragoza ciudad fácilmente.
- DNS de `ebrozar.es` se configurará después con `opencode browse` (tú logueado en Chrome).
