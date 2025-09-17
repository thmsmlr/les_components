# Command

## Overview
- Spotlight-style command palette with fuzzy search, keyboard shortcuts, and grouped actions, similar to Flux UI Command.
- Launches from `⌘K` shortcut on desktop, slides in on mobile using `Sheet` overlay.

## Public API
- `<.command>` root component in `LesComponentsWeb.Components.Command`.
- Assigns:
  - `id`, `open?`, `query`, and `on_query` event for updating search string.
  - `on_select` callback invoked with selected command id.
  - `commands` collection of `%{id:, name:, shortcut:, group:, meta:}` maps.
  - `placeholder`, `empty_message`, `show_recent?`, `shortcuts?`.
  - Slots: `:section` to customize grouping, `:item` for row rendering, `:empty`, `:footer` for keyboard hints.

## Example usage
```heex
<.command
  id="app-command"
  open?={@command_open?}
  query={@command_query}
  commands={@commands}
  on_query={JS.push("command_search")}
  on_select={JS.push("command_run")}
  placeholder="Search actions"
/>
```

```elixir
@impl true
def handle_event("command_run", %{"id" => id}, socket) do
  {:noreply, perform_command(socket, id)}
end
```

## Implementation notes
- Use `<.sheet>` internally for mobile; desktop uses centered dialog with `phx-window-keydown` for closing.
- Provide built-in fuzzy matching via `String.jaro_distance` or integrate with `Fzf` library server-side.
- Manage highlight index on client with LiveView hook for smooth keyboard navigation.
- Emit `push_event` for command executed to allow telemetry instrumentation.

## Open questions
- Should we ship default command groups (navigation, actions) or leave to caller data structure?
- Determine strategy for streaming large command sets (paginate vs incremental load).
