# Changelog

All notable changes to **Art of War Skill** are documented here.

## [1.1.0] — 2026-07-07

### Added

- **Cross-tool installation** — `install.ps1` / `install.sh` support `-Target` / arg:
  `cursor` · `claude` · `antigravity` · `all` (default: `all`)
- Installs to canonical folder `art-of-war-skill` (matches Agent Skills `name:` field)
- Antigravity paths: `~/.gemini/config/skills/`, `~/.agents/skills/`,
  `~/.gemini/antigravity/skills/` (legacy)
- `docs/INSTALL.md` — per-tool setup (Cursor, Claude Code, Antigravity, Brain MCP,
  Copilot paste, Codex, Gemini CLI)
- README cross-tool installation table
- `.claude/README.md` — Claude Code install hint

### Changed

- Install paths renamed from `ArtOfWarSkill` → `art-of-war-skill` for spec compliance
- `.cursor/rules/art-of-war-skill.mdc` path reference updated

## [1.0.0] — 2026-07-07

### Added

- Initial release of **Art of War Skill** (`art-of-war-skill`) strategic counsel skill
- Five-move counsel method (Recognition → Balance → Position → Circumvention → Command)
- Thirteen strategic axes with modern application per axis
- Brevity-first default output (*short wisdom* — ~80 words, one insight + one move)
- Expand mode on explicit trigger (*expand*, *deep dive*, *full analysis*; also PL: *rozwiń*, *pełna analiza*)
- Boundaries section (ethical limits, legal disclaimer)
- Follow-up sessions guidance
- MCP progressive disclosure note
- `references/chapter-routing.md` — situation-to-axis routing table
- `references/art-of-war.md` — deep per-chapter reference
- `examples/pl-negotiation.md`, `examples/en-launch.md`
- `scenarios/b2b-negotiation.md`, `scenarios/product-launch.md`
- `evals/prompts.json` — evaluation prompts
- `install.ps1`, `install.sh` — one-line installers
- `.github/workflows/validate.yml` — frontmatter and content validation
- `.cursor/rules/art-of-war-skill.mdc` — short Cursor rule alternative

### Changed

- **Rebrand to ArtOfWarSkill v1.0.0** — renamed from prior working names (`cichy-general`,
  `mentor-suntzu`) to **Art of War Skill** persona with slug `art-of-war-skill` and
  repo/install path `ArtOfWarSkill`
- Install paths updated to `~/.cursor/skills/ArtOfWarSkill` and `~/.claude/skills/ArtOfWarSkill`
- GitHub target: `github.com/lobrzut/ArtOfWarSkill`

### Design

- Language inference (no hardcoded default language)
- Polish + English trigger keywords in frontmatter
- Cross-tool install paths (Claude Code, Cursor, MCP, paste)
