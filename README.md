# UI_UX_Skill — Universal Humanized UI/UX & Architecture Skill Suite

A plug-and-play, **1–2 command global plugin & skill bundle** for **Google Antigravity**, **Claude Code**, **Cursor**, **OpenAI Codex**, **Gemini CLI**, and **Windsurf**.

Install once globally so **every project** automatically produces **humanized, aesthetic, craft-grade interfaces** (zero generic AI slop) with token-efficient codebase navigation.

---

## Included Plugins & Skills (6-in-1 Bundle)

| Plugin | Upstream Source | Role in the Auto-Routing Pipeline |
| :--- | :--- | :--- |
| **`hallmark`** | [nutlope/hallmark](https://github.com/nutlope/hallmark) | **Anti-AI-Slop Design Direction** — 50 curated material themes, job-first layouts, and Floor/Reflex/Finish craft gates. |
| **`unslop`** | [heydamir/unslop](https://github.com/heydamir/unslop) | **Designer Redline Polish** — Pass-by-pass UI audit that removes purple gradients, glows, emoji clutter, shouty copy, and uneven spacing. |
| **`ui-ux-pro-max-plugin`** | [nextlevelbuilder / UI/UX Pro Max](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | **Design Intelligence Engine** — 67 styles, 161 palettes, 57 humanized font pairings, 25 chart types, and Python design-system generators. |
| **`astryx`** | [meta/astryx](https://github.com/meta/astryx) | **Meta Astryx Design System** — 150+ accessible React 19+ / StyleX components, CSS token theming, and `@astryxdesign/cli` workflow. |
| **`hairline`** | [lucasmarkes/hairline](https://github.com/lucasmarkes/hairline) | **Isometric Interactive Figures** — 33 pointer-reactive isometric line illustrations (`hairline-adopt` & `hairline-create`) for React & vanilla DOM. |
| **`graphify-plugin`** | Graphify AST Knowledge Graph | **Token-Saving Codebase Navigation** — Local Tree-sitter knowledge graph (`query`, `path`, `explain`, `section`) so agents understand architecture without blind context dumps. |

---

## Automatic Humanized UI/UX Pipeline

Once installed, the global `rules/AGENTS.md` auto-routing pipeline guides your AI agent on **every project**:

```mermaid
flowchart LR
    REQ["User UI / Code Request"] --> G["1. graphify<br/>Map Architecture & Save Tokens"]
    G --> NEW{"New UI or<br/>Redesign?"}
    NEW -->|"New Screen / App"| H["2A. hallmark + ui-ux-pro-max<br/>Material Theme, Palette & Typography"]
    NEW -->|"Fix AI-Looking UI"| U["2B. unslop<br/>Redline Audit & De-Slop Pass"]
    H --> R{"React 19+ /<br/>Visuals?"}
    U --> R
    R -->|"React Components"| A["3A. astryx<br/>Accessible Components & CLI"]
    R -->|"Hero / Tech Art"| HL["3B. hairline<br/>Pointer-Reactive Isometric Figures"]
    A --> GATE["4. Craft Floor Gate<br/>WCAG AA, Focus, Motion, Mobile, Scroll"]
    HL --> GATE
```

Read the full routing rules in **[PIPELINE.md](PIPELINE.md)**.

---

## Quick Start (1–2 Commands)

### Windows (PowerShell)
```powershell
git clone https://github.com/rahat300809/UI_UX_Skill.git "$env:TEMP\UI_UX_Skill"
& "$env:TEMP\UI_UX_Skill\install.ps1" -WithCli
```

### macOS / Linux (Bash)
```bash
git clone https://github.com/rahat300809/UI_UX_Skill.git /tmp/UI_UX_Skill
bash /tmp/UI_UX_Skill/install.sh --with-cli
```

### Target a Specific Agent Platform
By default, the installer **auto-detects** every installed agent platform on your machine. You can also target one or all explicitly:

```bash
# Install for Google Antigravity only (~/.gemini/config/plugins/)
bash install.sh --target antigravity --with-cli

# Install for Claude Code (~/.claude/skills/ + ~/.claude/CLAUDE.md)
bash install.sh --target claude

# Install for Cursor (~/.cursor/skills/ + ~/.cursor/rules/)
bash install.sh --target cursor

# Install for OpenAI Codex (~/.codex/skills/ + ~/.codex/AGENTS.md)
bash install.sh --target codex

# Install for ALL supported platforms at once
bash install.sh --target all --with-cli
```

*(On Windows PowerShell, use `-Target antigravity|claude|cursor|codex|gemini|windsurf|all` and `-WithCli`.)*

---

## Optional Companion Tools

- **Astryx CLI** (installed automatically with `--with-cli` / `-WithCli`):
  ```bash
  npm install -g @astryxdesign/cli
  ```
- **Hairline React / DOM Package** (install inside any frontend project):
  ```bash
  npm install @lucasmarkes/hairline
  ```
- **Graphify CLI** (optional, for local AST knowledge graphs):
  ```bash
  pip install graphify
  ```

---

## Repository Structure

```text
UI_UX_Skill/
├── install.ps1                  # Windows universal installer
├── install.sh                   # macOS / Linux universal installer
├── PIPELINE.md                  # Humanized UI/UX auto-routing pipeline
├── rules/
│   └── HUMANIZED_UI_PIPELINE.md # Standalone global rule for any agent
└── plugins/
    ├── astryx/                  # Meta Astryx plugin (skill + global rule)
    ├── hallmark/                # Hallmark v2 anti-slop plugin (50 themes + gates)
    ├── unslop/                  # Unslop redline polish plugin (references + scripts)
    ├── hairline/                # Hairline isometric figures plugin (adopt + create)
    ├── ui-ux-pro-max-plugin/    # UI/UX Pro Max design intelligence + master pipeline rule
    └── graphify-plugin/         # Graphify knowledge graph plugin
```

## License & Attribution

MIT License for the installer scripts, manifests, and orchestration pipeline. Individual bundled skills retain their respective upstream open-source licenses (`meta/astryx`, `nutlope/hallmark`, `heydamir/unslop`, `lucasmarkes/hairline`, `ui-ux-pro-max`).
