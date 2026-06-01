<p align="center">
  <img src="assets/banner.png" alt="Claude Code Setup por Aumentra — la estructura .claude lista para producción" width="100%">
</p>

<p align="center">
  <img alt="Licencia MIT" src="https://img.shields.io/badge/licencia-MIT-001e2b">
  <img alt="Para Claude Code y Cowork" src="https://img.shields.io/badge/Claude%20Code-%26%20Cowork-00ed64">
  <img alt="Modelos Opus 4.8 / Sonnet 4.6 / Haiku 4.5" src="https://img.shields.io/badge/modelos-Opus%204.8%20%C2%B7%20Sonnet%204.6%20%C2%B7%20Haiku%204.5-001e2b">
  <a href="https://aumentra.com"><img alt="Por Aumentra" src="https://img.shields.io/badge/por-Aumentra-00ed64"></a>
</p>

# Claude Code Setup — la estructura `.claude/` lista para producción

**La plantilla que le da a la IA el "manual de tu proyecto" para que deje de olvidar tu stack y trabaje como un desarrollador 10×.** Funciona en **Claude Code** y en **Claude Cowork**, con un onboarding por entrevista que configura cada proyecto por ti y se va auto-mejorando.

> **EN — TL;DR:** A production-ready `.claude/` setup for **Claude Code & Cowork**: `CLAUDE.md`, hooks, skills, subagents and an interview-driven onboarding that self-improves. Built on the Agent Skills open standard. Tuned for Opus 4.8 / Sonnet 4.6 / Haiku 4.5. Built by [Aumentra](https://aumentra.com).

> Hecho por **[Luis Zamaniego](https://aumentra.com)** · Aumentra — consultoría de integración digital. 👉 **[Agenda una llamada gratis](https://www.aumentra.com/agendar)**

---

## ¿Qué es esto? (en simple)

Cuando usas una IA para programar (Claude Code o Cowork), por defecto **se le olvida tu proyecto cada que abres una sesión**: tu stack, tus reglas, cómo se despliega, qué nunca debe tocar. Terminas repitiendo lo mismo una y otra vez.

La solución no es un prompt más largo. Es una **carpeta** — la carpeta `.claude/` — que funciona como el **manual de operaciones** que la IA lee siempre. Aquí dentro está esa carpeta, ya armada con las mejores prácticas, más una **entrevista** que la adapta a tu proyecto en minutos.

Piénsalo así: es como **dar de alta a un empleado nuevo con su inducción ya hecha**, en vez de explicarle todo desde cero cada mañana.

---

## ¿Por qué te conviene? (si diriges o emprendes)

- ⏱️ **Menos tiempo perdido**: dejas de re-explicar tu proyecto en cada sesión.
- 🛡️ **Menos errores caros**: reglas que se aplican *siempre* (no se le puede "olvidar" a la IA correr las pruebas antes de publicar, ni leer tus contraseñas).
- 🚀 **Más velocidad de salida**: la misma estructura con la que se construyen apps de verdad, lista para reusar en cada cliente o proyecto.
- 🔁 **Mejora sola**: cada proyecto que la usa la deja un poco más afinada.

---

## Antes de empezar (requisitos)

Necesitas **una** de estas dos formas de usar Claude:

| Herramienta | Qué es | Para quién |
|---|---|---|
| **Claude Code** | La IA de programación de Anthropic en tu terminal. | Si tú o tu equipo escriben código. |
| **Claude Cowork** | El modo de la app de escritorio de Claude que automatiza archivos y tareas (sin terminal). | Si prefieres algo más visual, sin línea de comandos. |

> ¿No sabes cuál tienes o cómo instalarlas? En la [documentación oficial de Anthropic](https://docs.claude.com) está el paso a paso. Si te complica, **[escríbenos](https://www.aumentra.com/agendar)** y te orientamos.

---

## Instalación paso a paso

### Opción A — Claude Code (recomendada)

1. **Descarga este repositorio** (botón verde `Code` ▸ `Download ZIP`, o clónalo) y, si quieres compartirlo en tu equipo, súbelo a tu propio GitHub.
2. Abre Claude Code en la carpeta de tu proyecto y **añade el marketplace**:
   ```
   /plugin marketplace add Zamaniego/claude-code-setup
   ```
3. **Instala el plugin**:
   ```
   /plugin install foundation@claude-foundation
   ```
4. Listo. Ya tienes los comandos `/onboard`, `/refine`, `/ship`, `/commit`, los subagentes y los hooks en **todos** tus proyectos.

> ¿Solo quieres probarlo sin GitHub? Desde la carpeta descargada:
> ```
> claude --plugin-dir ./claude-code-setup/plugins/foundation
> ```

### Opción B — Claude Cowork / apps

Las skills siguen el **estándar abierto Agent Skills**, así que también funcionan en Cowork. Instala la skill `onboard` (archivo `onboard.skill`) con el botón **"Save skill"**, o copia la carpeta `plugins/foundation/skills/onboard/` a tus skills. Luego pídele a Claude: *"haz el onboarding de este proyecto"*.

### Opción C — copiar la plantilla a mano

Si solo quieres los archivos base, copia el contenido de [`project-template/`](project-template) a la raíz de tu proyecto y rellena los `{{CAMPOS}}` de `CLAUDE.md`.

---

## Cómo usarlo (día a día)

```
cd ~/clientes/proyecto-x
/onboard      # entrevista: nombre, stack, comandos, deploy, reglas… y genera tu .claude
# …trabajas normal…
/refine       # cada pocas sesiones: aprende de tu trabajo y mejora la configuración
```

| Comando | Qué hace, en simple |
|---|---|
| **`/onboard`** | Te hace preguntas sobre el proyecto y crea `CLAUDE.md`, permisos, reglas y conexiones por ti. |
| **`/refine`** | Revisa lo aprendido, mejora las reglas y quita lo que ya no sirve. **Se auto-mejora.** |
| **`/ship`** | Compila, revisa y publica en un solo paso. Se detiene si algo falla. |
| **`/commit`** | Guarda tu avance con un mensaje limpio y sin filtrar contraseñas. |

---

## Qué incluye

| Pieza | Para qué sirve |
|---|---|
| 🧠 **CLAUDE.md** (plantilla) | El "cerebro" del proyecto: reglas, stack, comandos. Menos de 200 líneas, como recomienda Anthropic. |
| 🪝 **Hooks** | Reglas que se cumplen **siempre** (no se le pueden olvidar a la IA): bloquean comandos peligrosos, evitan leer secretos y corren las pruebas antes de publicar. |
| 🤖 **Subagentes** | Ayudantes con el modelo adecuado al costo: *planner* (Opus 4.8), *code-reviewer* (Sonnet 4.6), *researcher* y *log-analyzer* (Haiku 4.5). |
| 🧩 **Skills** | Flujos reutilizables: `onboard`, `refine`, `ship`, `commit`. |
| 📐 **Reglas por carpeta** | Reglas de API, base de datos y seguridad que se cargan solo cuando aplican. |
| ✍️ **Output style "terse"** | Respuestas directas, sin relleno. |

---

## Preguntas frecuentes (FAQ)

<details>
<summary><b>No soy programador. ¿Esto es para mí?</b></summary><br>
Sí. Está pensado para fundadores y directivos que usan Claude para construir o automatizar. El comando <code>/onboard</code> te hace preguntas en español y arma todo por ti. Si te atoras, <a href="https://www.aumentra.com/agendar">te ayudamos</a>.
</details>

<details>
<summary><b>¿Cuesta algo?</b></summary><br>
No. Es gratis y de código abierto (licencia MIT). Solo necesitas tu acceso a Claude Code o Cowork.
</details>

<details>
<summary><b>¿Funciona con Claude Cowork, no solo con Claude Code?</b></summary><br>
Sí. Las skills usan el estándar abierto <i>Agent Skills</i>, que funciona en Claude Code, Cowork y las apps. Algunas funciones avanzadas (hooks a nivel terminal) son exclusivas de Claude Code.
</details>

<details>
<summary><b>¿Tengo que saber qué modelo usar (Opus, Sonnet, Haiku)?</b></summary><br>
No. Ya viene configurado: Opus 4.8 para planear, Sonnet 4.6 para programar el día a día y Haiku 4.5 para tareas baratas. Puedes cambiarlo cuando quieras con <code>/model</code>.
</details>

<details>
<summary><b>¿Es seguro? ¿Va a tocar mis contraseñas o borrar cosas?</b></summary><br>
Trae candados de seguridad: bloquea leer archivos de secretos (<code>.env</code>), bloquea comandos destructivos como <code>rm -rf</code> y el <code>force-push</code> a tu rama principal. Tú mandas; la IA pide permiso para lo sensible.
</details>

<details>
<summary><b>Trabajo con varios clientes. ¿Lo instalo en cada proyecto?</b></summary><br>
Lo instalas <b>una vez</b> como plugin y aparece en todos tus proyectos. En cada repo corres <code>/onboard</code> para adaptarlo. Cuando mejoras el plugin, todos tus proyectos heredan la mejora.
</details>

<details>
<summary><b>¿Qué es eso de que "se auto-mejora"?</b></summary><br>
Cada pocas sesiones corres <code>/refine</code>: revisa tu trabajo reciente, agrega las reglas nuevas que aprendió, quita lo obsoleto y convierte en "candado" lo que deba cumplirse siempre.
</details>

<details>
<summary><b>¿Necesito GitHub?</b></summary><br>
No es obligatorio. Puedes usarlo localmente con <code>--plugin-dir</code>. GitHub solo ayuda si quieres compartirlo con tu equipo.
</details>

---

## Sobre Aumentra

<table>
<tr><td>

**[Aumentra](https://aumentra.com)** es una consultoría de **integración digital para empresas familiares mexicanas**. No vendemos software: **vendemos criterio.** Conectamos el ERP, CRM, WhatsApp y Excel que ya tienes para que por fin se hablen entre sí — y medimos lo que de verdad le importa al dueño.

**Lo que ya tienes, conectado. Lo que sobra, fuera. Lo que importa, medido.**

</td></tr>
</table>

### 👉 ¿La tecnología te complica más de lo que te ayuda? Hablemos.

- 📅 **Agenda una videollamada (30 min, sin venta):** [aumentra.com/agendar](https://www.aumentra.com/agendar)
- 💬 **WhatsApp / llamadas:** [+52 800 351 1011](https://wa.me/528003511011)
- ✉️ **Email:** [luis@aumentra.com](mailto:luis@aumentra.com)
- 🌐 **Web:** [aumentra.com](https://aumentra.com)
- 📱 **Redes:** [@aumentra](https://www.instagram.com/aumentra) (Instagram · TikTok · YouTube)

---

<p align="center">
  <sub>Desarrollado por <b>Luis Zamaniego</b> · <a href="https://aumentra.com">Aumentra</a> · Culiacán, México · Licencia MIT</sub><br>
  <sub><a href="https://aumentra.com">aumentra.com</a></sub>
</p>

<!--
Keywords: Claude Code, Claude Cowork, CLAUDE.md, configurar Claude Code, instalar Claude Code, plantilla Claude Code, estructura .claude, claude code setup, claude code en español, hooks claude code, skills claude code, subagentes claude code, plugin claude code, vibe coding, IA para programar, Anthropic, Opus 4.8, Sonnet 4.6, Haiku 4.5, Aumentra, Luis Zamaniego, transformación digital, automatización para empresas.
-->
