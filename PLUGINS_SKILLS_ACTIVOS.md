# Plugins y Skills activos — Registro compartido

> **Actualizado:** [YYYY-MM-DD] · **Regla:** se revisa en cada sincronización (5 días) y al inicio de sesión.
> **Formato:** append-only para historial. Tabla actual = estado vigente.

---

## 1. Plugins / Servidores MCP / Herramientas externas

| Nombre | Tipo | Qué resuelve | Coste | Alternativa gratuita | Datos a los que accede | Permisos | Riesgos | Estado | Desde | Ficha completa |
|--------|------|--------------|-------|---------------------|------------------------|----------|---------|--------|-------|----------------|
| `@playwright/mcp` | MCP Server | Automatización navegador (25 tools) | 0 € | Playwright standalone | Navegador, red, archivos locales | Lectura/escritura navegador | Ninguno conocido | ✅ Activo | 2026-12-08 | Ver `mcp.json` pi |
| `browse` | MCP Server | Navegación web real (Chrome) | 0 € | Playwright / Puppeteer | Pestañas Chrome, DOM, red | Ejecución en Chrome | Requiere Chrome instalado | ✅ Activo | 2026-12-08 | Ver `mcp.json` pi |
| `Ponytail` | Plugin OpenCode | Lazy senior dev (revisión, auditoría) | 0 € | Revisión manual | Repositorio git, diffs | Lectura repo | Ninguno | ✅ Activo (opencode) | 2026-12-08 | Ver `opencode.json` |
| `Git` | CLI | Versionado, sync GitHub | 0 € | — | Repositorio local + remoto | Lectura/escritura repo | Pérdida datos si mal uso | ✅ Activo | Siempre | `git --version` |

---

## 2. Skills (procedimientos generalistas)

| Skill | Nivel | Archivo | Probada | Última validación | Estado |
|-------|-------|---------|---------|-------------------|--------|
| Investigación | General | `SKILLS/SKILL_INVESTIGACION.md` | No | — | ✅ Definida |
| Verificación | General | `SKILLS/SKILL_VERIFICACION.md` | No | — | ✅ Definida |
| Desarrollo | General | `SKILLS/SKILL_DESARROLLO.md` | No | — | ✅ Definida |
| Diagnóstico | General | `SKILLS/SKILL_DIAGNOSTICO.md` | No | — | ✅ Definida |
| Documentación | General | `SKILLS/SKILL_DOCUMENTACION.md` | No | — | ✅ Definida |
| Charlas (memoria cruda) | General | `SKILLS/SKILL_CHARLAS.md` | No | — | ✅ Definida |

> **Nota:** las skills se convierten en "específicas por IA" (Claude skill, Codex instructions, ChatGPT custom instructions) solo tras validación real en proyecto.

---

## 3. Skills específicas por IA (adaptaciones)

| IA objetivo | Skill base | Archivo adaptado | Estado |
|-------------|------------|------------------|--------|
| Claude Code | Investigación | `CLAUDE_INVESTIGACION.md` | Pendiente |
| Codex | Verificación | `AGENTS_VERIFICACION.md` | Pendiente |
| ChatGPT | Desarrollo | `INSTRUCCIONES_DESARROLLO.md` | Pendiente |
| Gemini | Diagnóstico | `INSTRUCCIONES_DIAGNOSTICO.md` | Pendiente |

---

## 4. Historial de cambios

| Fecha | Cambio | Motivo | Autorizado por |
|-------|--------|--------|----------------|
| 2026-12-08 | Alta inicial `@playwright/mcp`, `browse`, `Ponytail`, `Git` | Configuración base entorno piwork | David |
| 2026-12-08 | Definición 5 skills generalistas | Metodología V3 | David |

---

## 5. Checklist de revisión (inicio de sesión + sincronización)

- [ ] `pi mcp list` → `playwright` y `browse` conectados.
- [ ] `pi list` → plugins OpenCode (Ponytail) activos.
- [ ] `git status` + `git remote -v` → limpios y sincronizados.
- [ ] Skills generalistas existen en `SKILLS/`.
- [ ] No hay herramientas "fantasma" (instaladas pero sin ficha).
- [ ] Coste total mensual ≤ 10 € (verificar).