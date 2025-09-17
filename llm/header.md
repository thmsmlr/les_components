# Header Layout

## Overview
- Responsive documentation layout header inspired by Flux UI Header layout: includes breadcrumbs, search, primary actions, and theme toggle.
- Intended as top-level layout partial that pairs with `Sheet` navigation for mobile.

## Public API
- `LesComponentsWeb.Layouts.header(assigns)` function returning HEEx snippet for docs/app pages.
- Assigns:
  - `current_scope`, `title`, `breadcrumbs` (list `%{label:, href:}`), `actions` (list of button configs), `show_theme_toggle?`, `search_component` (function or slot).
  - `mobile_menu_id` to link to `<.sheet>` controller.
  - Slots: `:breadcrumbs`, `:actions`, `:secondary` for right-aligned utilities (notifications, avatar).

## Example usage
```heex
<Layouts.header
  flash={@flash}
  current_scope={@current_scope}
  title="Buttons"
  breadcrumbs={[%{label: "Components", href: ~p"/docs/components"}, %{label: "Button"}]}
  actions={[
    %{label: "Edit page", variant: "ghost", phx_click: JS.push("edit_page")},
    %{label: "Copy link", variant: "outline", phx_click: JS.push("copy_link")}
  ]}
/>
```

## Implementation notes
- Compose with `<Layouts.app>`: header sits at top, includes brand left, breadcrumb center, actions right.
- Use `flex flex-wrap items-center gap-2` to ensure breadcrumbs and actions wrap on small screens.
- Provide mobile menu button (ghost variant) that triggers `JS.dispatch("sheet:toggle", detail: %{id: mobile_menu_id})`.
- Expose slot for search input to embed `<.command>` or `<.input>`.

## Open questions
- Should header expose optional tabs row (secondary navigation) similar to Flux? Could be slots.
- Determine how to share theme toggle state with rest of app (maybe via assign or LiveSession data?).
