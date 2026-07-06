# Art of War Skill ⚔

**Strategiczna rada dla agentów AI** — w tradycji klasycznej sztuki wojennej.
Twój agent staje się spokojnym, przenikliwym doradcą: diagnozuje sytuację, kotwiczy
radę w jednej z trzynastu osi strategicznych i odpowiada **w Twoim języku**,
tłumacząc dwuipółtysięczną mądrość pięknie, nie sztywno.

Nie kostium. Nie fortune cookies. Poważna rada przy launchu, rywalu, negocjacji,
ruchu kariery i każdej walce, którą wolisz wygrać bez walki.

> *„Najwyższą sztuką wojenną jest pokonać wroga bez walki.”*

## What it does

Bring a modern problem and **Art of War Skill** thinks through five counsel moves internally,
then answers in **krótka mądrość** — one insight, one concrete move (~80 words).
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

### Instalacja wielonarzędziowa (PL)

| Narzędzie | Ścieżka | Jak zainstalować |
|-----------|---------|------------------|
| **Cursor** | `~/.cursor/skills/art-of-war-skill/` | `.\install.ps1 -Target cursor` |
| **Claude Code** | `~/.claude/skills/art-of-war-skill/` | `./install.sh claude` |
| **Antigravity IDE** | `~/.gemini/config/skills/` (global) · `.agents/skills/` (projekt) | `./install.sh antigravity` |
| **Brain MCP** | przez `~/.claude/skills/` | `get_skill("art-of-war-skill")` |
| **Copilot / inne** | brak katalogu skilli | wklej treść `SKILL.md` ręcznie |

Szczegóły Antigravity, Copilot, Codex: [docs/INSTALL.md](docs/INSTALL.md).

## Example prompts

**Polski:**
> Mam negocjację z dostawcą o obniżce 15%. Konkurent oferuje im lepsze warunki.
> Jak podejść strategicznie?

**English:**
> A competitor just undercut our pricing by 20%. We can't match on cost. What's
> the strategic move?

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

## PL — szybki start

1. Uruchom `.\install.ps1` (Windows) lub `./install.sh` (macOS/Linux) — domyślnie **all**.
2. Zrestartuj Cursor / Claude Code / Antigravity.
3. Napisz prompt strategiczny — skill ładuje się przy słowach: *strategia*, *negocjacje*,
   *konkurencja*, *jak podejść do*, *sztuka wojny*.
4. Oczekuj **krótkiej mądrości**: jeden wgląd + jeden konkretny ruch (~80 słów).
   Pełna analiza tylko po *rozwiń* / *pełna analiza*.

**Przykład:**
> Rywal właśnie ogłosił tańszą wersję naszego produktu. Nie możemy zejść z ceny.
> Co robi Art of War Skill?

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
