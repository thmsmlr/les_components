# Context Menu

## Overview
- Right-click / long-press menu offering contextual actions, following Flux UI Context component.
- Supports nested sub-menus and keyboard navigation.

## Public API
- `<.context_menu>` wrapper in `LesComponentsWeb.Components.ContextMenu`.
- Assigns:
  - `id`, `items` (hierarchical list of `%{label:, value:, shortcut:, disabled?:, children: [...]}`).
  - `on_select` event triggered with `%{"value" => value}`.
  - `target` (DOM id or slot) describing element that triggers the menu.
  - `alignment` (`:start | :end`), `offset` for popover positioning.
  - Slots: default slot to render target, `:item` for custom rows, `:separator` to customize divider.

## Example usage
```heex
<.context_menu id="file-menu" items={@file_actions} on_select={JS.push("file_action")}> 
  <:target>
    <div id="file-row-{@file.id}" class="group flex items-center gap-3">
      <.icon name="hero-document" class="h-5 w-5 text-muted-foreground" />
      {@file.name}
    </div>
  </:target>
</.context_menu>
```

## Implementation notes
- Use `phx-hook=".ContextMenu"` to bind `contextmenu` and long-press events; rely on LiveView `JS.show` / `JS.hide` for toggling.
- Compose menu list with existing dropdown item styling for consistency.
- Manage sub-menus using nested popovers anchored to parent item; track open path sequence in assigns.
- Ensure focus trapping within menu and `Escape` closes entire stack.

## Open questions
- Should we allow the menu to stay open on command selection for multi-select operations?
- Determine if dynamic item enabling/disabling should be handled server-side or via hook-provided callbacks.
