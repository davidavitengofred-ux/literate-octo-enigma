# 🎯 Skills Activas — Proyecto: Página web de servicios de reparación

> Ruta del proyecto: `C:/Users/David/.pi/piwork/pagina web servicios`
> Entorno: Pi (memoria persistente en `C:/Users/David/.pi/piwork/memoria/`)
> Plugins fuente: `C:/Users/David/agents/plugins/`
> Skills instaladas en Pi: `C:/Users/David/.pi/agent/skills/`

---

## 1. Skills ya instaladas en Pi (listas para usar)

Estas skills ya están disponibles en tu entorno Pi y son directamente aplicables al proyecto:

| Skill | Plugin | Para qué sirve en este proyecto | Cuándo usarla |
|-------|--------|--------------------------------|---------------|
| `brand-landingpage` | brand-landingpage | Crear la landing page desde cero con identidad de marca, sin mockup previo | Inicio del diseño, generación de HTML |
| `responsive-design` | ui-design | Que la página se vea bien en móvil (clave en zona rural) | Maquetado CSS, breakpoints |
| `visual-design-foundations` | ui-design | Colores, tipografía, espaciado, jerarquía visual | Definir diseño tokens y estilo |
| `design-system-patterns` | ui-design | Sistema de diseño coherente y escalable | Estructura de componentes |
| `web-component-design` | ui-design | Componentes web reutilizables (botón WhatsApp, formulario, calendario) | Creación de componentes UI |
| `interaction-design` | ui-design | Microinteracciones, feedback visual, estados de carga | Botones, formularios, calendario |
| `accessibility-compliance` | ui-design | WCAG 2.2, lectores de pantalla, navegación por teclado | Auditoría de accesibilidad final |
| `github-actions-templates` | cicd-automation | CI/CD para pruebas y despliegue automático | Repositorio Git del proyecto |
| `deployment-pipeline-design` | cicd-automation | Pipeline de despliegue multi-entorno | Despliegue a producción |
| `gitlab-ci-patterns` | cicd-automation | Alternativa si se usa GitLab CI | Si el repo está en GitLab |
| `secrets-management` | cicd-automation | Gestión segura de claves/API keys | Variables de entorno del despliegue |
| `social-evidence-research` | content-marketing | Testimonios, pruebas sociales, copia local | Copy de la web, sección de confianza |
| `git-advanced-workflows` | developer-essentials | Rebase, cherry-pick, limpieza de historial | Gestión del repositorio Git |
| `code-review-excellence` | developer-essentials | Revisión de código antes de merge | Pull requests |
| `debugging-strategies` | developer-essentials | Depuración sistemática de problemas | Cuando haya bugs en la web |
| `error-handling-patterns` | developer-essentials | Manejo graceful de errores en frontend/backend | Formularios, contacto, citas |

---

## 2. Skills que existen en plugins PERO NO están instaladas en Pi

Estas skills existen en `C:/Users/David/agents/plugins/` pero aún no se han generado e instalado en Pi. Para activarlas, ejecutar:

```bash
cd /c/Users/David/agents
python tools/generate.py --harness pi --all
python tools/install_pi.py install
```

| Skill | Plugin | Estado | Prioridad para este proyecto |
|-------|--------|--------|------------------------------|
| (varias) | seo-analysis-monitoring | Existe en plugins, sin SKILL.md | SEO local (Morata de Jalón) — Media |
| (varias) | seo-content-creation | Existe en plugins, sin SKILL.md | Contenido local para web — Media |
| git-workflow | git-pr-workflows | Existe en plugins, sin skills (tiene agents/commands) | Flujos de Git y PR — Alta |
| deployment-engineer | deployment-strategies | Existe en plugins, sin skills (tiene agents) | Estrategia de despliegue — Media |

---

## 3. Flujo de trabajo por fase con las skills

### Fase 1: Definición de marca y estructura (Semana 1)
1. Activar `brand-landingpage` → entrevista de marca, diseño visual
2. Activar `visual-design-foundations` → paleta de colores, tipografía, espaciado
3. Activar `design-system-patterns` → sistema de componentes
4. Resultado: `DESIGN.md` + maquetas HTML base

### Fase 2: Desarrollo frontend (Semana 2)
1. Activar `responsive-design` → mobile-first, breakpoints, fluid typography
2. Activar `web-component-design` → botón WhatsApp, formulario contacto, calendario citas
3. Activar `interaction-design` → feedback visual, estados de carga
4. Activar `accessibility-compliance` → auditoría WCAG antes de lanzar

### Fase 3: Contenido y SEO local (Semana 3)
1. Activar `social-evidence-research` → testimonios, copia de confianza
2. Activar `content-marketing` → copy local, SEO para Morata de Jalón
3. Resultado: contenidos finales + metaetiquetas SEO

### Fase 4: CI/CD y despliegue (Semana 4)
1. Activar `github-actions-templates` → workflow de pruebas y build
2. Activar `deployment-pipeline-design` → pipeline de despliegue
3. Activar `secrets-management` → claves de producción seguras
4. Activar `git-advanced-workflows` → gestión de ramas y PRs

---

## 4. Reglas de oro (del FLUJO_TRABAJO_AGENTS.md)

1. **Antes de crear nada nuevo**, buscar en `C:/Users/David/agents/plugins/` si ya existe una skill que sirva.
2. Si existe, leer su `SKILL.md` e integrarla en la sesión actual de Pi.
3. Si NO existe, crear nueva skill bajo `plugins/<nombre>/skills/<n>/` y luego instalar en Pi con `make generate HARNESS=pi --all` + `python tools/install_pi.py install`.
4. Guardar progreso en `IDEAS_Y_BRIEF.md` y en la memoria de Pi (`charla_YYYYMMDD.txt`).

---

## 5. Cómo activar las skills en cada sesión de Pi

Ejecutar al inicio de cada sesión:

```bash
cd /c/Users/David/agents
bash tools/pi-session-start.sh
```

Luego, dentro de Pi, invocar las skills necesarias por nombre (ej. `/brand-landingpage`, `/responsive-design`, etc., según el formato de comandos de Pi).

---