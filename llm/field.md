# Field

## Overview
- Form control wrapper delivering unified label, description, error messaging, and required marker similar to Flux UI Field.
- Wraps existing inputs (`<.input>`, `<.select>`, `<.checkbox>`, etc.) to provide consistent spacing.

## Public API
- `<.field>` component in `LesComponentsWeb.Components.Field`.
- Assigns:
  - `field` (`Phoenix.Component.FormField`), `label`, `description`, `hint`, `required?`.
  - `orientation` (`:vertical | :horizontal`), `size` (`:sm | :md | :lg`).
  - `for_id` to point to contained control when using custom markup.
  - Slots: default slot for control markup, `:actions` for inline buttons/help.

## Example usage
```heex
<.field field={@form[:email]} label="Email" description="We'll never share your email." required?>
  <.input field={@form[:email]} type="email" autocomplete="email" />
  <:actions>
    <.button variant="ghost" size="xs">Resend confirmation</.button>
  </:actions>
</.field>
```

## Implementation notes
- Use `<label>` bound to `input_id(@field)` when field assign provided; otherwise rely on `for_id`.
- Render errors via `to_form` metadata (`@field.errors`) and display beneath description.
- Provide CSS grid when `orientation == :horizontal` to align label and control columns.
- Allow `compact?` to minimize spacing for dense tables/forms.

## Open questions
- Should hint text appear inline with label (`label -- hint`) or stacked below? Might need additional assign.
- Determine interplay with `:actions` slot for horizontal layout to prevent wrapping.
