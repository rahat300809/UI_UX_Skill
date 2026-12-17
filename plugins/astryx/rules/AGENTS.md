# Astryx Design System — Global Plugin Guidance

The `astryx` skill and global `@astryxdesign/cli` (`astryx`) are installed across all projects.

- When a project uses React 19+ or requests Meta's Astryx design system, consult the `astryx` skill (`skills/astryx/SKILL.md`) and use `astryx` CLI commands (`astryx init`, `astryx component --list`, `astryx docs`) instead of guessing component APIs or theme tokens.
- Prefer CSS custom property theme overrides over wrapping or forking Astryx components; use `astryx swizzle` only when deep source customization is explicitly needed.
