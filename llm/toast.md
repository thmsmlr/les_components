# Toast

## Overview
- Toast notifications for ephemeral feedback, stacked bottom-right/top-right similar to Flux UI Toast.
- Supports different variants, auto-dismiss timers, and actions.

## Public API
- `<.toast_center>` LiveView helper managing toast stack plus `<.toast>` component for individual notifications.
- Assigns for center:
  - `id` (default "toast-center"), `position` (`:top_right | :top_left | :bottom_right | :bottom_left`), `toasts` stream or list of maps `%{id:, title:, description:, variant:, timeout_ms:, action:}`.
  - `on_dismiss` event triggered with `%{"id" => id}` when toast closes.
- `<.toast>` assigns include `title`, `description`, `variant`, `timeout_ms`, `icon`, slots for `:action` and `:icon`.

## Example usage
```elixir
# live_view.ex
@impl true
def mount(_, _, socket) do
  {:ok, socket |> stream(:toasts, [])}
end

@impl true
def handle_event("save", params, socket) do
  # ... save logic ...
  toast = %{id: Ecto.UUID.generate(), title: "Saved", description: "Project updated", variant: :success, timeout_ms: 4000}
  {:noreply, stream_insert(socket, :toasts, toast)}
end
```

```heex
<.toast_center id="toast-center" position={:bottom_right} toasts={@streams.toasts} on_dismiss={JS.push("dismiss_toast")}/>
```

## Implementation notes
- Use LiveView streams for efficient updates; wrapper div should have `phx-update="stream"`.
- Auto-dismiss using LiveView hook that starts timer per toast and sends `pushEvent` when elapsed.
- Allow `timeout_ms: :infinity` for persistent toasts; show close button when not auto-dismissed.
- Provide motion transitions using Tailwind `transition` classes + `data-enter`, `data-exit` attributes toggled via JS.

## Open questions
- Should we offer built-in stacking logic for mobile (top center) vs desktop (right side)?
- Determine whether to integrate with telemetry for instrumentation of toast events.
