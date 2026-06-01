# Guía rápida — Claude Code Setup

> Por [Aumentra](https://aumentra.com) · Desarrollado por Luis Zamaniego

## Instalar (una vez)
```
# 1. Sube esta carpeta a GitHub: Zamaniego/claude-code-setup
# 2. En Claude Code:
/plugin marketplace add Zamaniego/claude-code-setup
/plugin install foundation@claude-foundation
```
Probar en local sin GitHub:
```
claude --plugin-dir ./claude-code-setup/plugins/foundation
```
En **Cowork**: instala `onboard.skill` con "Save skill", o copia `plugins/foundation/skills/onboard/`.

## En cada proyecto
```
cd ~/clientes/proyecto-x
/onboard      # entrevista -> genera CLAUDE.md, .claude/settings.json, rules/, .mcp.json
# ...trabajas...
/refine       # cada pocas sesiones: auto-mejora con lo aprendido
```

## Comandos del día a día
| Comando | Hace |
|---|---|
| `/onboard` | Entrevista e instala la estructura en el proyecto actual |
| `/refine` | Promueve aprendizajes, recorta lo viejo, endurece reglas |
| `/ship [env]` | build → lint → test → deploy (se detiene si algo falla) |
| `/commit` | Conventional Commit limpio, sin secretos |
| `/config` | Activar el output style `terse` |
| `/model opus` \| `sonnet` | Cambiar modelo (Opus 4.8 plan / Sonnet 4.6 código) |

## Subagentes (los llama Claude cuando aplica, o pídelos)
- `planner` (Opus 4.8) — planear cambios complejos
- `code-reviewer` (Sonnet 4.6) — revisar diffs, solo lectura
- `researcher` (Haiku 4.5) — investigación web aislada
- `log-analyzer` (Haiku 4.5) — root-cause de logs

## Hooks activos (automáticos)
- Inicio de sesión → rama + último commit
- Bloquea `rm -rf`, force-push a main, leer `.env`/secretos
- Pre-deploy → corre tests y bloquea el deploy si fallan
- Post-edit → formatea el archivo tocado

## Reglas de oro
- `CLAUDE.md` < 200 líneas (hechos, no procedimientos).
- Procedimientos → skills. Reglas por ruta → `.claude/rules/`. Notas de tu máquina → `CLAUDE.local.md`.
- Secretos solo en variables de entorno. Nunca en archivos versionados.

---
¿Te complica la tecnología? **[Agenda una llamada gratis con Aumentra](https://www.aumentra.com/agendar)** · [luis@aumentra.com](mailto:luis@aumentra.com) · WhatsApp [+52 800 351 1011](https://wa.me/528003511011) · [aumentra.com](https://aumentra.com)
