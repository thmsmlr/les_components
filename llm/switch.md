# Switch

## Overview
- Toggle switch component with on/off states, similar to Flux UI Switch design.
- Works both as standalone and inside `Field` helper, accessible with role="switch".

## Public API
- `<.switch>` component in `LesComponentsWeb.Components.Switch`.
- Assigns:
  - `field` or `name`/`checked?`/`value`, `disabled?`, `on_toggle` event returning `%{"checked" => bool}`.
  - `size` (`:sm | :md | :lg`), `color` (`:default | :success | :danger`), `label` string for aria support.
  - Slots: default slot for inline label, `:description` for subtext.

## Example usage
```heex
<.switch field={@form[:email_opt_in]} size={:md}>
  Enable marketing emails
  <:description>We'll occasionally send you product updates.</:description>
</.switch>
```

## Implementation notes
- Render hidden checkbox input tied to custom slider; use `transition-transform` for thumb animation.
- Support loading state by showing spinner inside thumb when `loading?` assign true.
- When used without `field`, ensure component emits `phx-change` via wrapper form or `phx-click` event.
- Provide `JS.toggle_class` helper for server-driven toggles (e.g. `toggle_remote/2`).

## Open questions
- Should we expose a `:thumb_content` slot for icons inside the thumb (checkmark, x)?
- Determine default width/height tokens to match design scale from Flux.
