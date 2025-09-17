# Radio Group

## Overview
- Accessible radio inputs with label, description, and optional cards layout matching Flux UI Radio component.
- Supports both traditional inline radios and segmented control presentations.

## Public API
- `<.radio_group>` in `LesComponentsWeb.Components.Radio`.
- Assigns:
  - `field` (form field) or `name` fallback, `options` list `%{label:, value:, description:, disabled?:}`.
  - `value`, `on_change` event push payload `%{"value" => value}`.
  - `variant` (`:default | :cards | :segmented`), `orientation` (`:vertical | :horizontal`).
  - Slots: `:option` slot to override per-option markup `%{option:, checked?:}`.

## Example usage
```heex
<.radio_group
  field={@form[:plan]}
  variant={:cards}
  options={[
    %{label: "Starter", value: "starter", description: "Up to 3 users"},
    %{label: "Growth", value: "growth", description: "Up to 25 users"},
    %{label: "Enterprise", value: "enterprise", description: "Unlimited"}
  ]}
/>
```

## Implementation notes
- Use visually hidden native radio inputs for accessibility; wrap each option in `<label>`.
- Provide segmentation styling via `inline-flex` with active state `bg-background`/`text-foreground`.
- Manage focus ring per radio using `focus-visible:outline` classes and ensure arrow key support via `phx-hook` to move focus.
- When `variant == :cards`, render as clickable card with icon slot and optional `badge` for "Popular".

## Open questions
- Should we expose `legend` assign to wrap group in `<fieldset>` automatically?
- Determine how to integrate with LiveView `phx-change` to avoid double events when using `field` assign.
