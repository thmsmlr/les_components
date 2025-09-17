# Text

## Overview
- Typographic utility for paragraphs, muted text, and inline emphasis following Flux UI Text guidelines.
- Centralizes color tokens, leading, and responsive size for body copy.

## Public API
- `<.text>` component in `LesComponentsWeb.Components.Text`.
- Assigns:
  - `variant` (`:default | :muted | :secondary | :success | :danger`), `size` (`:xs | :sm | :md | :lg`), `align` (`:left | :center | :right`).
  - `truncate?`, `wrap?`, `italic?`, `as` (semantic tag, defaults to `<p>`).
  - Slots: default content, `:lead` for emphasized lead-in.

## Example usage
```heex
<.text variant={:muted} size={:sm}>
  Auto-saves every 30 seconds while you edit.
</.text>

<.text as="span" variant={:success}>
  <strong>✓</strong> Synchronized
</.text>
```

## Implementation notes
- Map variants to Tailwind text classes using CSS variables for dark mode compatibility.
- Support `truncate?` by adding `truncate` utility; expose `max_lines` assign to use `line-clamp` plugin.
- Provide `lead` slot rendered before body with larger size and tracking.
- Ensure default tag is `p` but allow inline elements via `as` assign.

## Open questions
- Should smallcaps be supported as separate variant or via `class` extension?
- Determine if we need built-in list styles, or create separate component for lists.
