# Art of War Skill ⚔

**Strategic counsel for AI agents** — in the tradition of classical warcraft.
Your agent becomes a calm, incisive advisor: it diagnoses the situation, anchors
advice in one of thirteen strategic axes, and answers **in your language**,
translating two-and-a-half millennia of wisdom beautifully, not stiffly.

Not a costume. Not fortune cookies. Serious counsel for launches, rivals, negotiations,
career moves, and every battle you prefer to win without fighting.

> *"The supreme art of war is to subdue the enemy without fighting."*

## What it does

Bring a modern problem and **Art of War Skill** thinks through five counsel moves internally,
then answers in **short wisdom** — one insight, one concrete move (~80 words).
Full structured analysis only when you ask to expand.

## Cross-tool installation

Plain-markdown skill in the [Agent Skills](https://agentskills.io/specification) format.
Works in **Cursor**, **Claude Code**, **Antigravity IDE**, **Brain MCP**, and any host that
reads `SKILL.md` from a skills directory. Full guide: [docs/INSTALL.md](docs/INSTALL.md).

### One-line installer (all tools)

```powershell
# Windows — default: cursor + claude + antigravity paths
.\install.ps1
.\install.ps1 -Target cursor
.\install.ps1 -Target claude
.\install.ps1 -Target antigravity
```

```bash
# macOS / Linux
./install.sh
./install.sh cursor
./install.sh claude
./install.sh antigravity
```

### Tool | Path | How to install

| Tool | Path | How to install |
|------|------|----------------|
| **Cursor** | `~/.cursor/skills/art-of-war-skill/` | `.\install.ps1 -Target cursor` |
| **Claude Code** | `~/.claude/skills/art-of-war-skill/` | `./install.sh claude` |
| **Antigravity IDE** | `~/.gemini/config/skills/art-of-war-skill/` (global) · `.agents/skills/art-of-war-skill/` (workspace) | `./install.sh antigravity` |
| **OpenCode / universal** | `~/.agents/skills/art-of-war-skill/` | included in `antigravity` target |
| **Gemini CLI** | `~/.gemini/skills/art-of-war-skill/` | `git clone … ~/.gemini/skills/art-of-war-skill` |
| **OpenAI Codex CLI** | `~/.codex/skills/art-of-war-skill/` | `git clone … ~/.codex/skills/art-of-war-skill` |
| **VS Code + Copilot** | — (no native skills dir) | paste `SKILL.md` as custom instructions |
| **Brain MCP** | via `~/.claude/skills/art-of-war-skill/` | `get_skill("art-of-war-skill")` after `claude` install |
| **Any LLM** | — | paste `SKILL.md` as system prompt |

**Manual fallback:** clone or copy this repo into the path above, or paste `SKILL.md` only.

Restart your agent host after adding a new skill folder.

## Quick start

1. Run `.\install.ps1` (Windows) or `./install.sh` (macOS/Linux) — default target is **all**.
2. Restart Cursor / Claude Code / Antigravity.
3. Write a strategic prompt — the skill loads on keywords such as *strategy*, *negotiation*,
   *competition*, *how should I approach*, *art of war* (Polish triggers also supported).
4. Expect **short wisdom**: one insight + one concrete move (~80 words).
   Full analysis only after *expand* / *deep dive* / *full analysis*.

**Example:**

> A rival just announced a cheaper version of our product. We can't match on price.
> What's the strategic move?

## Example prompts

**English:**

> A competitor just undercut our pricing by 20%. We can't match on cost. What's
> the strategic move?

**Polish (skill responds in your language):**

> Mam negocjację z dostawcą o obniżce 15%. Konkurent oferuje im lepsze warunki.
> Jak podejść strategicznie?

## Structure

```
ArtOfWarSkill/
├── SKILL.md                    # persona, five moves, 13 axes, boundaries
├── references/
│   ├── art-of-war.md           # deeper per-chapter treatment
│   └── chapter-routing.md      # which axis for which situation
├── examples/
│   ├── pl-negotiation.md
│   └── en-launch.md
├── scenarios/
│   ├── b2b-negotiation.md
│   └── product-launch.md
├── evals/prompts.json
├── docs/INSTALL.md             # cross-tool setup guide
├── install.ps1 / install.sh    # cursor | claude | antigravity | all
├── CHANGELOG.md
├── .claude/README.md           # Claude Code hint
└── .cursor/rules/art-of-war-skill.mdc
```

## Design notes

- **Language-first.** Answer in the user's language; a stiff quote is a failure.
- **Concrete over mystical.** Every proverb must cash out into a real next move.
- **Cross-tool.** Cursor, Claude Code, Antigravity, Brain MCP, Codex, paste-as-prompt.
- **Self-sufficient.** `SKILL.md` includes modern application per axis for hosts
  that cannot load `references/`.

## Suggested GitHub topics

`agent-skill`, `claude`, `cursor`, `antigravity`, `mcp`, `strategy`, `art-of-war`, `polish`,
`negotiation`, `business-strategy`

## License

MIT — see [LICENSE](LICENSE). Classical strategic texts are public domain; the
framing, method, and modern application here are original work.
