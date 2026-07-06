# Art of War Skill — cross-tool installation

This skill uses the [Agent Skills](https://agentskills.io/specification) format (`SKILL.md` + optional `references/`). Any host that discovers skills from a directory tree can load it.

## Quick install (all tools)

```powershell
# Windows — installs to Cursor, Claude Code, and Antigravity paths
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

Default target is **all**. Skill folder name is always `art-of-war-skill` (matches frontmatter `name:`).

---

## Per-tool paths

| Tool | Global path | Workspace path | One-liner |
|------|-------------|----------------|-----------|
| **Cursor** | `~/.cursor/skills/art-of-war-skill/` | `.cursor/skills/art-of-war-skill/` | `git clone https://github.com/lobrzut/ArtOfWarSkill ~/.cursor/skills/art-of-war-skill` |
| **Claude Code** | `~/.claude/skills/art-of-war-skill/` | `.claude/skills/art-of-war-skill/` | `git clone https://github.com/lobrzut/ArtOfWarSkill ~/.claude/skills/art-of-war-skill` |
| **Antigravity IDE** | `~/.gemini/config/skills/art-of-war-skill/` | `.agents/skills/art-of-war-skill/` | `./install.sh antigravity` |
| **OpenCode / universal** | `~/.agents/skills/art-of-war-skill/` | `.agents/skills/art-of-war-skill/` | same as Antigravity workspace |
| **Gemini CLI** | `~/.gemini/skills/art-of-war-skill/` | — | manual clone (see below) |
| **OpenAI Codex CLI** | `~/.codex/skills/art-of-war-skill/` | — | manual clone (see below) |
| **Kiro CLI / IDE** | `~/.kiro/skills/art-of-war-skill/` | `.kiro/skills/art-of-war-skill/` | manual clone |
| **VS Code + Copilot** | — | — | paste `SKILL.md` (no native skills dir) |
| **Brain MCP** | via `~/.claude/skills/` | — | `get_skill("art-of-war-skill")` |

Restart the host after installing a **new** skill directory. Edits to an existing `SKILL.md` often hot-reload.

---

## Cursor

Native agent skills. Optional shortcut rule ships in this repo: `.cursor/rules/art-of-war-skill.mdc` (copy to project `.cursor/rules/` if you want a trigger hint without global install).

```powershell
git clone https://github.com/lobrzut/ArtOfWarSkill "$env:USERPROFILE\.cursor\skills\art-of-war-skill"
```

Triggers on strategic prompts (*strategia*, *negocjacje*, *art of war*, *strategic move*, …).

---

## Claude Code

Claude Code discovers skills from `~/.claude/skills/<folder>/SKILL.md` at session start.

```bash
git clone https://github.com/lobrzut/ArtOfWarSkill ~/.claude/skills/art-of-war-skill
claude   # restart session
```

- Slash command: `/art-of-war-skill` (folder name)
- Auto-trigger: frontmatter `description` keywords
- Docs: [Claude Code skills](https://code.claude.com/docs/en/skills)

---

## Antigravity IDE

Official docs ([antigravity.google/docs/skills](https://antigravity.google/docs/skills)):

| Scope | Path |
|-------|------|
| Global | `~/.gemini/config/skills/<skill>/` |
| Workspace | `<project>/.agents/skills/<skill>/` |

Backward-compatible workspace alias: `.agent/skills/` (singular).

### Legacy / community paths

Some installers and community repos also use:

- `~/.gemini/antigravity/skills/` — older global path; still works for real directories
- `~/.agents/skills/` — shared with OpenCode and other Agent Skills hosts

The `install.sh antigravity` / `install.ps1 -Target antigravity` script installs to all three global variants so discovery works regardless of which path your build watches.

### Known Antigravity caveats

1. **Symlinks are not followed** — use `git clone` or `cp -R`, not symlinks into `~/.gemini/antigravity/skills/`.
2. **Custom paths** — Settings → Customizations → Skill Custom Paths → add the **absolute** path (e.g. `C:\Users\you\.agents\skills`, not `~/.agents/skills`).
3. **Antigravity CLI (`agy`)** — may read `~/.gemini/antigravity-cli/skills/<name>/SKILL.md`; copy there if slash commands in CLI do not appear.

---

## Brain MCP (`brain-rag`)

If you run the Brain MCP server (`user-brain-rag`), CLI skills are loaded from `~/.claude/skills/`:

```
brain-rag.list_cli_skills
brain-rag.get_skill("art-of-war-skill")
```

Install the **claude** target (or **all**) on the machine where Brain runs. No separate Brain copy is required — `get_skill` reads the same `SKILL.md` Claude Code uses.

See also: `CONNECT.md` in the Brain repo.

---

## VS Code + GitHub Copilot

Copilot has **no native skills directory**. Options:

1. Paste `SKILL.md` body into a Copilot instruction / custom prompt file.
2. Add `.github/copilot-instructions.md` in your repo with a short trigger + link to this skill.
3. Use **Continue.dev** or **Cline** with MCP Brain and `get_skill("art-of-war-skill")`.

---

## OpenAI Codex / Gemini CLI / other

Any tool that implements the Agent Skills layout:

```bash
git clone https://github.com/lobrzut/ArtOfWarSkill ~/.codex/skills/art-of-war-skill
git clone https://github.com/lobrzut/ArtOfWarSkill ~/.gemini/skills/art-of-war-skill
```

Check your tool's docs for the exact skills root. Folder name must stay `art-of-war-skill`.

---

## Manual fallback

No git? Copy the repo (or at minimum `SKILL.md` + `references/`) into the target folder:

```
art-of-war-skill/
├── SKILL.md          # required
├── references/       # optional depth
├── examples/
└── scenarios/
```

Or paste **only** `SKILL.md` as a system prompt — the thirteen axes in the file are self-contained for hosts without progressive disclosure.

---

## PL — szybka ściąga

| Narzędzie | Ścieżka | Instalacja |
|-----------|---------|------------|
| Cursor | `~/.cursor/skills/art-of-war-skill/` | `.\install.ps1 -Target cursor` |
| Claude Code | `~/.claude/skills/art-of-war-skill/` | `./install.sh claude` |
| Antigravity | `~/.gemini/config/skills/` + `~/.agents/skills/` | `./install.sh antigravity` |
| Brain MCP | przez `~/.claude/skills/` | `get_skill("art-of-war-skill")` |
| Copilot | brak natywnego katalogu | wklej `SKILL.md` ręcznie |

Po instalacji zrestartuj hosta. Test: *„Mam negocjację z dostawcą — jak podejść strategicznie?”*
