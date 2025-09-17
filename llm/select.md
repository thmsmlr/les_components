# Select

## Overview
- Custom select dropdown aligning with Flux UI Select: trigger button, option list, search/filter, keyboard navigation.
- Should support single and multi-select modes.

## Public API
- `<.select>` in `LesComponentsWeb.Components.Select`.
- Assigns:
  - `id`, `mode` (`:single | :multiple`), `options` list `%{label:, value:, icon:, description:}`.
  - `value` (single value or list), `placeholder`, `disabled?`, `search?` (toggle embedded search input).
  - `on_change` event; multi-select emits `%{"added" => value}` or `%{"removed" => value}` payloads.
  - `empty_message`, `trigger_class`, `menu_class` overrides.
  - Slots: `:trigger` to customize button, `:option` for row markup `%{option:, selected?:}`, `:empty`, `:footer` for actions like "Clear".

## Example usage
```heex
<.select
  id="status-select"
  mode={:single}
  options={@status_options}
  value={@status}
  placeholder="Select status"
  on_change={JS.push("status_change")}
  search?
>
  <:option :let={option}>
    <div class="flex items-center gap-2">
      <.icon name={option.icon} class="h-4 w-4" />
      <div>
        <p class="text-sm font-medium">{option.label}</p>
        <p class="text-xs text-muted-foreground">{option.description}</p>
      </div>
    </div>
  </:option>
</.select>
```

## Implementation notes
- Trigger button built from `<.button variant="outline">`; show selected labels and caret icon.
- Dropdown built on existing `<.popover>` but with listbox semantics; manage focus via LiveView hook.
- Multi-select mode should render checkboxes and optionally convert to pill summary via `<.pillbox>`.
- Provide virtualization option for large lists (use `IntersectionObserver` Hook to lazy-load more options).

## Open questions
- Should async option loading be handled here (similar to `<.autocomplete>`) or by composing with it?
- Determine default width behaviour (match trigger vs auto) and whether to expose `:width` assign.
