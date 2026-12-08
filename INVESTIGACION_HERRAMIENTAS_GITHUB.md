# INVESTIGACIÓN — Herramientas GitHub (09 dic 2026)

**Fecha:** 09 dic 2026
**Estado:** Investigado, pendiente de instalación condicional

---

## 1. `NVIDIA/auto-ontology` — ⭐ 19,648

**Qué es:** Framework de NVIDIA para crear ontologías semánticas sobre datos. Convierte esquemas, metadatos e historial de consultas en un grafo de conocimiento consultable por agentes IA.

**Capacidades:**
- Genera ontologías automáticamente desde metadata de bases de datos
- Da contexto confiable: qué significa cada concepto, dónde vive, cómo se calcula
- Se sirve por MCP, CLI y API
- Caso principal: text-to-SQL (consultas en lenguaje natural)

**¿Cuándo instalarlo?** Solo cuando estemos en el **proyecto de tienda online funcional** (catálogo de productos, precios, stock). No antes.

**Coste:** Gratis (Apache 2.0)
**Requisitos:** Docker Compose, Python

---

## 2. `loquilloll/opencode-ponytail` — v5.3.3 ✅ YA INSTALADO

**Qué es:** Plugin Ponytail (lazy senior dev). Ya está en uso.

**Novedades v5.3 detectadas:**
- **Band:** barra de coste/tokens/tiempo en Claude Code (no aplica en OpenCode)
- **Board:** histórico de tareas por proyecto (no aplica en OpenCode)
- **Review mejorado:** lee código completo, no solo diff
- **Audit mejorado:** mapea entry points antes de auditar

**Acción:** Ninguna. Ya actualizado.

---

## 3. `Graphify-Labs/graphify` — ⭐ 158,580

**Qué es:** Convierte codebases en grafos de conocimiento consultables. Usa tree-sitter AST (determinístico, sin LLM, todo local).

**Uso:**
```
/graphify .
```
Genera: `graph.html` (visual), `GRAPH_REPORT.md` (resumen), `graph.json` (grafo completo).

**¿Cuándo instalarlo?** Cuando **haya código real** en el proyecto web (HTML/CSS/JS estructurado). Ideal para que cualquier IA entienda rápido la estructura del proyecto.

**Coste:** Gratis
**Requisitos:** Python 3.11.5–3.14, `uv` o `pipx`
**Instalación:**
```bash
uv tool install graphifyy
graphify install
```

---

## 4. `agentskills/agentskills` — ⭐ 28,001

**Qué Especificación abierta de Agent Skills (Apache 2.0, originada en Anthropic).

**Formato de skill:**
```
mi-skill/
├── SKILL.md          # Obligatorio: metadatos + instrucciones
├── scripts/          # Opcortal: código ejecutable
├── references/       # Opcional: documentación
├── assets/           # Opcional: plantillas
```

**Funcionamiento:** Discovery (solo nombre) → Activation (lee SKILL.md) → Execution (sigue instrucciones).

**¿Cuándo usarlo?** Es el **formato que ya usamos** (Ponytail es una skill, las 16 skills de Pi usan este formato). Referencia cuando queramos crear skills propias (ej: "crear web de servicios", "generar landing page").

**Coste:** Gratis (Apache 2.0 / CC-BY-4.0)

---

## Tabla resumen

| Herramienta | Estado | Instalar cuando | Coste |
|-------------|--------|-----------------|-------|
| **auto-ontology** | Pendiente | Proyecto tienda online funcional | Gratis |
| **ponytail** v5.3.3 | ✅ Instalado | — | Gratis |
| **graphify** | Pendiente | Haya código real en la web | Gratis |
| **agentskills** | Referencia | Crear skills propias | Gratis |

---

## Regla de incorporación (del protocolo maestro)

Cada incorporación justifica:
1. Qué problema resuelve
2. Cuánto cuesta mantenerla
3. Qué alternativa gratuita existe

Ninguna de estas 4 herramientas se instala hasta que se justifique según esta regla.
