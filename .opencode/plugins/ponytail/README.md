# Ponytail plugin for OpenCode

Este directorio contiene la estructura para el plugin de Ponytail en OpenCode.

## Instalación completa

Para instalar el plugin oficial con todos sus comandos y hooks, ejecuta en tu terminal:

```bash
opencode plugin add @dietrichgebert/ponytail
```

O añade a tu `opencode.json` (ya configurado en este proyecto):

```json
{ "plugins": ["@dietrichgebert/ponytail"] }
```

## Sin el plugin

Si no puedes instalar el plugin, las reglas de Ponytail siguen activas mediante:
- `agents.md` (instrucciones siempre activas en cada sesión)
- `skills/ponytail/SKILL.md` (skill cargable por OpenCode)

Los comandos `/ponytail`, `/ponytail-review`, etc. requieren el plugin instalado vía `opencode plugin add`.
