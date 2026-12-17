# Humanized UI/UX Auto-Routing Pipeline (Global)

Whenever you design, build, review, or refactor any user interface in any project, automatically combine the best matching skill from the installed global UI/UX suite so every screen looks **human-crafted, aesthetic, accessible, and free of AI slop**:

1. **Codebase Context First (`graphify`)**:
   - If `graphify-out/graph.json` exists, query the graph (`graphify query` / `shortest_path` / `get_node`) before reading raw files.
2. **Design System & Visual Direction (`hallmark` + `ui-ux-pro-max`)**:
   - For **new pages, dashboards, apps, or landing pages**: consult `hallmark` (`skills/hallmark/SKILL.md`) for an intentional material theme, job-first macrostructure, and Floor/Reflex/Finish craft gates, paired with `ui-ux-pro-max` (`scripts/design_system.py` / `scripts/search.py`) for domain-matched palettes, humanized typography pairings, and UX checklists.
   - Adopt or establish a `DESIGN.md` token contract using CSS custom properties—never hardcode mismatched hex values or raw `#000000`.
3. **Component Architecture (`astryx`)**:
   - For **React 19+ projects** using or requesting Meta's Astryx design system, consult `astryx` (`skills/astryx/SKILL.md`) and run `astryx` CLI (`astryx init`, `astryx component --list`, `astryx docs`) instead of guessing component APIs. Customize via CSS custom property theme tokens.
4. **Tactile Isometric Visuals (`hairline`)**:
   - When a hero, empty state, or technical showcase benefits from subtle, pointer-reactive isometric line illustrations (instead of heavy stock graphics or generic blobs), consult `hairline-adopt` or `hairline-create` (`@lucasmarkes/hairline`).
5. **Anti-Slop Redline Polish (`unslop`)**:
   - Whenever auditing or refining an existing UI that feels generic or AI-generated, run `unslop` (`skills/unslop/SKILL.md`) pass by pass to remove purple-blue gradients, gratuitous glows, emoji-stuffed labels, shouty copy, uneven spacing, low-contrast glass, and unscrollable modals.
