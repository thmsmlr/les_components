# Brand

## Overview
- Encapsulates the product logo lockup used in navigation bars, docs headers, and marketing cards.
- Provides consistent sizing, text treatment, and light/dark variants modeled after Flux UI's brand component.

## Public API
- `<.brand>` component in `LesComponentsWeb.Components.Brand`.
- Assigns:
  - `logo` (slot) defaulting to SVG mark stored under `priv/static`.
  - `wordmark` (slot) for product name typography.
  - `tagline` optional slot for small caption text.
  - `href` optional string to wrap in link (`<.link navigate={...}>`).
  - `size` (`:sm | :md | :lg`), `variant` (`:default | :muted | :inverse`).

## Example usage
```heex
<.brand href={~p"/"} size={:md} variant={:inverse}>
  <:logo>
    <.icon name="hero-cube-transparent" class="h-6 w-6" />
  </:logo>
  <:wordmark>Les Components</:wordmark>
  <:tagline>Composable LiveView UI</:tagline>
</.brand>
```

## Implementation notes
- Provide default mark via `<svg>` asset to keep component usable without configuration.
- Ensure text balances by using CSS clamp for responsive scaling.
- Use flex gap utilities so `logo`, `wordmark`, and `tagline` align horizontally on desktop, stack on mobile with `flex-col sm:flex-row`.
- Accept `phx-click` via `rest` assigns to integrate with LiveView navigation.

## Open questions
- Should we expose theme tokens for brand colors via assigns, or rely on Tailwind CSS variables?
- Do we need animated variants (e.g. marquees) similar to Flux marketing examples?
