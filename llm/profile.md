# Profile

## Overview
- Compact user profile summary with avatar, name, role, and action buttons, mirroring Flux UI Profile component.
- Used in settings sidebars, share dialogs, and dropdowns.

## Public API
- `<.profile>` component under `LesComponentsWeb.Components.Profile`.
- Assigns:
  - `avatar` options (`src`, `fallback`), `name`, `subtitle`, `meta` (list of pill tags).
  - `layout` (`:horizontal | :vertical`), `dense?` for condensed variant.
  - Slots: default slot for body, `:actions` for buttons, `:meta` for badges, `:footer` for extra info.

## Example usage
```heex
<.profile
  name={@user.full_name}
  subtitle={@user.role}
  avatar={%{src: @user.avatar_url, initials: @user.initials}}
  layout={:horizontal}
>
  <:actions>
    <.button variant="ghost" size="sm" phx-click={JS.push("view_profile")}>View</.button>
    <.button size="sm" phx-click={JS.push("message")}>Message</.button>
  </:actions>
  <:meta>
    <.badge variant="success">Active</.badge>
  </:meta>
</.profile>
```

## Implementation notes
- Compose using CSS grid: avatar column + content column with gap, stack on mobile via `grid-cols-1`.
  
- Provide default avatar fallback using `<.avatar>` component.
- Expose `presence` status dot when `status` assign set (`:online | :away | :offline`).
- Support `:footer` slot for metrics like "Member since..." displayed in smaller text.

## Open questions
- Should we support nested list of quick stats (projects, followers) or leave to consumer via default slot?
- Determine if `layout` should include `:compact` variant for use inside dropdown menus.
