# Heading

## Overview
- Typographic component delivering consistent heading scales (H1–H6) with responsive sizes and weight tokens, matching Flux UI typography guidance.
- Provides utilities for eyebrow text, leading icon, and description copy.

## Public API
- `<.heading>` in `LesComponentsWeb.Components.Heading`.
- Assigns:
  - `level` (`1..6`) default 2, `weight` (`:regular | :medium | :semibold | :bold`), `align` (`:left | :center | :right`).
  - `eyebrow` string or slot, `description` string/slot, `icon` hero icon name.
  - `tag` override for semantic element (e.g. `:p` when visually heading but semantically paragraph).

## Example usage
```heex
<.heading level={2} eyebrow="Changelog" icon="hero-sparkles">
  Spring 2025 release
  <:description>Highlights across the design system.</:description>
</.heading>
```

## Implementation notes
- Map heading levels to Tailwind classes using `clamp` for responsive sizing.
- Render eyebrow text with uppercase tracking and accent color (`text-muted-foreground`).
- Place icon via flex container before heading text; hide icon if not provided.
- Provide `slot :subtitle` alternative? Evaluate actual need after first integration.

## Open questions
- Should we expose `leading`/`tracking` overrides or expect design tokens to set them globally?
- Determine if headings within cards should automatically adjust size (e.g. `size="xs"`).
