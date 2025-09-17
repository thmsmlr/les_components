# Textarea

## Overview
- Multi-line text input with auto-resize and character counter features patterned after Flux UI Textarea.
- Integrates with `Field` component for labels/errors.

## Public API
- `<.textarea>` in `LesComponentsWeb.Components.Textarea`.
- Assigns:
  - `field` or `name`/`value`, `placeholder`, `rows`, `auto_grow?`, `max_length`, `disabled?`.
  - `on_change`, `debounce`, `spellcheck?`, `resize` (`:none | :y | :both`).
  - Slots: `:footer` for counters or helper text.

## Example usage
```heex
<.field field={@form[:summary]} label="Summary">
  <.textarea field={@form[:summary]} max_length={280} auto_grow?>
    <:footer>
      <span class="text-xs text-muted-foreground">{String.length(@form[:summary].value)} / 280</span>
    </:footer>
  </.textarea>
</.field>
```

## Implementation notes
- Base styling should reuse `<.input>` tokens but adjust padding for multi-line.
- Use LiveView hook to auto-grow on input by updating `style.height` based on scrollHeight.
- Emit `phx-change` via parent form in sync with `debounce`; for stand-alone usage, allow `phx-hook` to trigger `on_change` directly.
- Provide optional `monospace?` assign to switch to code styling.

## Open questions
- Should we handle markdown preview toggles here or rely on `<.tabs>` composition?
- Determine best UX for `max_length` (blocking vs soft limit with counter).
