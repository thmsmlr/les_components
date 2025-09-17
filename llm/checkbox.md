# Checkbox

## Overview
- Accessible checkbox component with label, description, and error states aligned with Flux UI styling.
- Works standalone or inside `<.field>` wrappers as part of forms.

## Public API
- `<.checkbox>` in `LesComponentsWeb.Components.Checkbox`.
- Assigns:
  - `field` (`Phoenix.HTML.FormField` from `@form[:field]`) or `name`/`value` fallback for free-form usage.
  - `id`, `checked?`, `disabled?`, `invalid?`, `description`.
  - `on_toggle` event name for manual control (emits `%{"checked" => bool}`).
  - Slots: default slot for label, `:description`, `:hint` for assistive text.

## Example usage
```heex
<.form for={@form} id="notifications-form" phx-submit="save">
  <.checkbox field={@form[:email_opt_in]}>
    Email me product updates
    <:description>We send one digest per week.</:description>
  </.checkbox>

  <.button type="submit">Save</.button>
</.form>
```

## Implementation notes
- Render `<input type="checkbox">` visually hidden with custom square indicator using pseudo-element.
- Provide `indeterminate?` assign to display partial state; set via JS `setProperty` after mount.
- Rely on `input_classes/1` from `CoreComponents` for consistent sizing, overriding if `inline?` true.
- Ensure focus ring and `aria-describedby` wires to description/hint slots.

## Open questions
- Should the component automatically call `Phoenix.HTML.Form.normalize_field/2` when only `name` provided?
- Determine how to expose group semantics (multiple checkboxes within same fieldset) without forcing extra wrapper.
