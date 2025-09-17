# Pillbox

## Overview
- Token input allowing users to add/remove pills representing selections (tags, recipients) similar to Flux UI Pillbox.
- Supports free-form entry and selection from suggestions (pairs well with `<.autocomplete>`).

## Public API
- `<.pillbox>` component in `LesComponentsWeb.Components.Pillbox`.
- Assigns:
  - `id`, `values` (list of `%{id:, label:, removable?:}`), `placeholder`, `disabled?`.
  - `on_add` event receiving `%{"value" => value}` when user confirms entry.
  - `on_remove` event receiving `%{"id" => id}` when pill removed.
  - `allow_duplicates?`, `max_items`, `input_name` for form integration.
  - Slots: `:pill` for custom pill rendering, `:empty` for placeholder text when no pills.

## Example usage
```heex
<.pillbox
  id="team-members"
  values={@member_tokens}
  placeholder="Add teammates"
  on_add={JS.push("add_member")}
  on_remove={JS.push("remove_member")}
>
  <:pill :let={pill}>
    <span class="inline-flex items-center gap-2 rounded-full bg-muted px-2 py-1">
      <.avatar name={pill.label} size={:2xs} />
      {pill.label}
      <button type="button" phx-click={JS.push("remove_member", value: %{id: pill.id})}>
        <.icon name="hero-x-mark" class="h-4 w-4" />
      </button>
    </span>
  </:pill>
</.pillbox>
```

## Implementation notes
- Input should auto-resize via content width; use hidden span measurement or CSS `min-w-[6rem]`.
- Support keyboard interactions: backspace removes last pill, left/right arrows navigate between pills.
- Provide LiveView hook for handling paste of comma-separated emails and splitting into tokens.
- Manage overflow with horizontal scrolling container; ensure pills wrap on small screens.

## Open questions
- Should we integrate with `<.autocomplete>` by default (expose `suggestions` assign) or keep composition-based approach?
- Determine validation strategy for free-form entries (client side vs server events).
