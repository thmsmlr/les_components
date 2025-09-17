# Navbar

## Overview
- Responsive top navigation bar with brand, navigation links, utility actions, and mobile disclosure, reflecting Flux UI Navbar patterns.
- Integrates with `Sheet` for mobile menu and `Brand` component for logo section.

## Public API
- `<.navbar>` component in `LesComponentsWeb.Components.Navbar`.
- Assigns:
  - `id`, `brand` slot (defaults to `<.brand>`), `links` list of `%{label:, href:, active?:}`.
  - `secondary_links` for right-aligned links, `user_menu` (`:profile` slot), `on_toggle_mobile` event.
  - `sticky?`, `bordered?`, `position` (`:top | :floating`).
  - Slots: `:brand`, `:primary` (nav items), `:secondary`, `:cta`, `:profile`, `:mobile_footer`.

## Example usage
```heex
<.navbar id="main-nav" sticky?>
  <:brand>
    <.brand href={~p"/"} />
  </:brand>
  <:primary :let={link}>
    <.link navigate={link.href} class={navbar_link_classes(link.active?)}>
      {link.label}
    </.link>
  </:primary>
  <:secondary>
    <.button variant="ghost" size="sm">Docs</.button>
    <.button size="sm">Upgrade</.button>
  </:secondary>
  <:profile>
    <.avatar src={@current_user.avatar_url} size={:sm} />
  </:profile>
</.navbar>
```

## Implementation notes
- Desktop layout: CSS grid with columns for brand, nav links, utility actions.
- Mobile: hide primary links, show a menu button (ghost variant) that triggers `<.sheet>` for off-canvas menu.
- Provide `phx-hook` to collapse on scroll when `sticky?` false; allow `data-command="toggle-navbar"` for JS integration.
- Manage active link state either via `links` map or by matching `@current_path` assign.

## Open questions
- Should we supply built-in search slot (tying into `<.command>`)?
- Determine how to support multi-level nav (dropdowns) without overcomplicating API.
