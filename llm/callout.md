# Callout

## Overview
- Informational panel used to highlight contextual content within documentation or dashboards, mirrors Flux UI callout with optional icon and action slot.
- Distinct from `Alert` by being non-dismissable and richer layout (title, body, action, footnote).

## Public API
- `<.callout>` component in `LesComponentsWeb.Components.Callout`.
- Assigns:
  - `variant` (`:default | :success | :warning | :danger | :muted`).
  - `title` (string) and `icon` (hero icon atom) convenience assigns.
  - Slots: default slot for body, `:actions` for button row, `:icon` to override icon markup, `:footer` for supplemental text.
  - `bordered?`, `tone` for color accent, `orientation` (`:horizontal | :vertical`).

## Example usage
```heex
<.callout variant={:warning} title="Environment notice">
  We're running in staging. Data refreshes nightly.
  <:actions>
    <.button variant="outline" size="sm">View logs</.button>
  </:actions>
  <:footer>
    Use <code>mix phx.server</code> locally for faster feedback.
  </:footer>
</.callout>
```

## Implementation notes
- Compose from existing `Card` primitives: `rounded-lg border-l-4` with color accent on left.
- Provide CSS grid layout so actions align beside body on larger screens, stack on small screens with `gap-y-3`.
- Integrate `<.icon>` default if `icon` assign is provided; fallback to variant-specific icons.
- Should not emit close button; contrast with `Alert` to avoid duplication.

## Open questions
- Do we want a `tone` token map to align with marketing palettes, or rely on Tailwind class map inside component?
- Should the `title` default slot be optional for footnote-only callouts?
