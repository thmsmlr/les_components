# Icon

## Overview
- Unified icon helper wrapping Heroicons/Phosphor icons with size, stroke, and tone controls as showcased on Flux UI Icon page.
- Builds on existing `<.icon>` from `CoreComponents`, expanding variations and alignment utilities.

## Public API
- Move/extend to `LesComponentsWeb.Components.Icon` that delegates to `CoreComponents.icon/1`.
- Assigns:
  - `name` (atoms like `"hero-user"`, `"lucide-settings"`), `variant` (`:default | :muted | :brand`), `size` (`:xs..:xl`).
  - `decorative?` default `true`; when `false`, require `:title` slot for accessibility.
  - Slots: `:title` for `<title>` text, `:badge` for small count bubble (Flux style).

## Example usage
```heex
<.icon name="hero-bell" size={:lg} variant={:brand}>
  <:badge>3</:badge>
  <:title>Notifications</:title>
</.icon>
```

## Implementation notes
- Provide size map to Tailwind classes: `xs -> h-3 w-3`, `sm -> h-4 w-4`, etc.
- Use CSS variables for color tokens so variant switching stays consistent (`text-[color]`).
- When `badge` slot provided, render absolute-positioned span with `translate` to overlay top-right corner.
- Support inline alignment via `inline-flex` and `aria-hidden` toggling when decorative.

## Open questions
- Determine icon registry strategy: do we ship limited icons (Heroicons) or allow custom modules via `:catalog` assign?
- Should we include animation helpers (spin, pulse) as variants?
