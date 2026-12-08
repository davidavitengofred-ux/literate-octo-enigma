#!/usr/bin/env bash
# =============================================================================
# SCRIPT DE INICIO DE SESIÓN — Proyecto: Página web de servicios de reparación
# Ejecutar al abrir Git Bash antes de trabajar con Pi en este proyecto.
# Ruta: C:/Users/David/.pi/piwork/pagina web servicios/iniciar-sesion-proyecto.sh
# =============================================================================

set -u

PROJECT_DIR="/c/Users/David/.pi/piwork/pagina web servicios"
AGENTS_DIR="/c/Users/David/agents"
PI_MEMORIA_DIR="/c/Users/David/.pi/piwork/memoria"
PI_CHARLAS_DIR="/c/Users/David/.pi/piwork/charlas"
PI_SKILLS_DIR="/c/Users/David/.pi/agent/skills"

echo "============================================================"
echo "  INICIO DE SESIÓN — PÁGINA WEB SERVICIOS (REPARACIÓN)"
echo "============================================================"

# --- Paso A: Git y ssh-agent ---
echo ""
echo "[1/4] Comprobando Git y ssh-agent..."
if command -v git >/dev/null 2>&1; then
    echo "  Git instalado: $(git --version)"
else
    echo "  ADVERTENCIA: Git no está en el PATH."
fi

if command -v ssh-add >/dev/null 2>&1; then
    echo "  Claves SSH en ssh-agent:"
    ssh-add -l 2>/dev/null || echo "  (ninguna clave cargada)"
    echo "  Para iniciar: eval \$(ssh-agent -s) && ssh-add ~/.ssh/id_ed25519"
else
    echo "  ssh-add no disponible."
fi

# --- Paso B: Skills instaladas en Pi relevantes para este proyecto ---
echo ""
echo "[2/4] Skills de Pi activas para este proyecto:"
SKILLS_PROYECTO=(
    "brand-landingpage/brand-landingpage"
    "ui-design/responsive-design"
    "ui-design/visual-design-foundations"
    "ui-design/design-system-patterns"
    "ui-design/web-component-design"
    "ui-design/interaction-design"
    "ui-design/accessibility-compliance"
    "cicd-automation/github-actions-templates"
    "cicd-automation/deployment-pipeline-design"
    "cicd-automation/gitlab-ci-patterns"
    "cicd-automation/secrets-management"
    "content-marketing/social-evidence-research"
    "developer-essentials/git-advanced-workflows"
    "developer-essentials/code-review-excellence"
    "developer-essentials/debugging-strategies"
    "developer-essentials/error-handling-patterns"
)

instaladas=0
faltantes=0
for skill in "${SKILLS_PROYECTO[@]}"; do
    if [ -d "$PI_SKILLS_DIR/$skill" ]; then
        echo "  [OK] $skill"
        instaladas=$((instaladas + 1))
    else
        echo "  [FALTA] $skill  (generar e instalar en agents/)"
        faltantes=$((faltantes + 1))
    fi
done
echo ""
echo "  Instaladas: $instaladas | Faltantes: $faltantes"

if [ "$faltantes" -gt 0 ]; then
    echo ""
    echo "  Para instalar las faltantes:"
    echo "    cd /c/Users/David/agents"
    echo "    python tools/generate.py --harness pi --all"
    echo "    python tools/install_pi.py install"
fi

# --- Paso C: Plugins disponibles en agents/ ---
echo ""
echo "[3/4] Plugins relevantes en C:/Users/David/agents/plugins:"
for p in brand-landingpage ui-design seo-analysis-monitoring seo-content-creation cicd-automation deployment-strategies developer-essentials git-pr-workflows content-marketing; do
    if [ -d "$AGENTS_DIR/plugins/$p" ]; then
        skillcount=$(find "$AGENTS_DIR/plugins/$p/skills" -name "SKILL.md" 2>/dev/null | wc -l)
        echo "  [OK] $p ($skillcount skill(s))"
    else
        echo "  [FALTA] $p (no existe en plugins/)"
    fi
done

# --- Paso D: Memoria de Pi ---
echo ""
echo "[4/4] Memoria persistente de Pi:"
echo "  Memoria: $PI_MEMORIA_DIR"
echo "  Charlas: $PI_CHARLAS_DIR"
if [ -f "$PI_MEMORIA_DIR/INDICE_MEMORIA.txt" ]; then
    echo "  Índice de memoria: EXISTE"
else
    echo "  Índice de memoria: NO ENCONTRADO"
fi

echo ""
echo "============================================================"
echo "  Reglas antes de crear algo nuevo:"
echo "  1. Buscar en agents/plugins/ si ya existe la skill."
echo "  2. Si existe, leer su SKILL.md e integrarla en Pi."
echo "  3. Si no existe, crear skill nueva y ejecutar:"
echo "     python tools/generate.py --harness pi --all"
echo "     python tools/install_pi.py install"
echo "============================================================"
