# Modal

## Overview
- Windowed overlay for blocking interactions, aligned with Flux UI Modal patterns (title bar, description, actions, optional sheet transition).
- Builds upon existing `Dialog` component but clarifies API and semantics for full-screen vs centered presentations.

## Public API
- `<.modal>` component in `LesComponentsWeb.Components.Modal`.
- Assigns:
  - `id`, `open?`, `on_close` (`JS`), `width` (`:sm | :md | :lg | :xl`), `placement` (`:center | :top | :fullscreen`).
  - `title`, `description`, `icon` convenience assigns.
  - Slots: default slot for body, `:header`, `:actions` (footer), `:close` to override close button, `:sidebar` for two-column layout.

## Example usage
```heex
<.modal id="plan-upgrade" open?={@upgrade_open?} on_close={JS.push("close_upgrade")}
        title="Upgrade plan" description="Unlock more features.">
  <p class="text-sm text-muted-foreground">
    Choose the plan that fits your team size.
  </p>
  <:actions>
    <.button variant="ghost" phx-click={JS.push("close_upgrade")}>Cancel</.button>
    <.button phx-click={JS.push("confirm_upgrade")}>Upgrade</.button>
  </:actions>
</.modal>
```

## Implementation notes
- Reuse overlay/backdrop from `Sheet`; trap focus with `focus_wrap` helper and close on `phx-window-keydown` Escape.
- Provide `render_modal(assigns)` helper for LiveViews similar to `Phoenix.Component.live_modal` but with our styling.
- Support optional `resizable?` assign hooking into LiveView JS commands for width adjustments.
- When `placement == :fullscreen`, render as `<.sheet>` variant with header/footer pinned.

## Open questions
- Should we deprecate `Dialog` in favor of `Modal`, or keep both with distinct semantics (non-blocking vs blocking)?
- Determine how to handle nested modals—should component automatically manage stacking context with z-index tokens?
