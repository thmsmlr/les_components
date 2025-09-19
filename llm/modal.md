# Modal Component Proposal

## Goals
- Mirror the ergonomic flow of Phoenix's legacy `live_modal`: LiveView chooses when to render the modal, a `show` flag controls the initial reveal, and once mounted the client drives open/close transitions entirely via `Phoenix.LiveView.JS` commands.
- Support both inline trigger controls and distant buttons through shared JS helpers without requiring round-trips for every open/close action.
- Ensure enter/exit animations always play and the browser restores focus appropriately while keeping the implementation straightforward to audit.

## Public API
```elixir
attr :id, :string, required: true
attr :show, :boolean, default: true             # toggle initial visibility after mount
attr :dismissible?, :boolean, default: true
attr :class, :string, default: ""
attr :transition, :map,
  default: %{
    enter: %{
      outer: {"opacity-0", "opacity-100"},
      inner: {"opacity-0 scale-95", "opacity-100 scale-100"},
      easing: "ease-out",
      duration: 150
    },
    leave: %{
      outer: {"opacity-100", "opacity-0"},
      inner: {"opacity-100 scale-100", "opacity-0 scale-95"},
      easing: "ease-in",
      duration: 150
    }
  }

slot :title
slot :subtitle
slot :body, required: true
slot :footer
slot :close, doc: "Optional custom close button placed in the corner"
```

### Usage
```heex
<%= if @show_plan_modal do %>
  <.modal id="plan-modal" show={false}>
    <:title>Upgrade Plan</:title>
    <:body>
      <!-- content -->
    </:body>
    <:footer>
      <.button variant="ghost" phx-click={LesComponentsWeb.Components.Modal.hide("plan-modal")}>Cancel</.button>
      <.button>Confirm</.button>
    </:footer>
  </.modal>
<% end %>
```
- Conditional render (`if @show_plan_modal`) decides whether the modal exists.
- `show={false}` skips the initial auto-open; we can flip it to `true` if we want the modal to appear immediately after mount.
- Any button can call `Modal.show/2` or `Modal.hide/2` (defined in the same module) to manipulate visibility without a server round trip.

## Implementation Outline
1. **Static markup**
   - Render wrapper `<div id={@id} class="fixed inset-0 ..." phx-mounted phx-remove ...>` only when the LiveView asks for it.
   - Inner container `id="#{@id}-panel"` holds slots.
   - When `dismissible?` is true, the component wires `phx-click-away` and a global Escape handler so backdrop and ESC both call `Modal.hide/3` automatically.

2. **Initial visibility**
   - `phx-mounted={@show && show(@id, @transition)}` triggers the enter animation when `show` is true on mount.
   - When `show` is false, we leave the modal hidden; developers can call `Modal.show(@id)` later.

3. **Exit animation**
   - `phx-remove={hide(@id, @transition)}` ensures that when the server removes the modal from the DOM, LiveView plays the leave animation before detaching the node.
   - Because click-away and Escape handlers are built in, those dismissal paths reuse `Modal.hide/3` and share the same animation without extra wiring.

4. **JS helpers inside the component module**
   ```elixir
   def show(js \\ %JS{}, id, transition \\ default_transition()) do
     js
     |> JS.show(to: "##{id}", transition: transition_for(:outer, transition.enter))
     |> JS.show(to: "##{id}-panel", transition: transition_for(:inner, transition.enter))
   end

   def hide(js \\ %JS{}, id, transition \\ default_transition()) do
     js
     |> JS.hide(to: "##{id}-panel", transition: transition_for(:inner, transition.leave))
     |> JS.hide(to: "##{id}", transition: transition_for(:outer, transition.leave))
   end
   ```
   - Helpers live in the same module (`LesComponentsWeb.Components.Modal`) for easy discovery.
   - `transition_for/2` builds the tuple Phoenix expects: `{:transition, "ease-out duration-150", "opacity-0", "opacity-100"}`.

5. **Client-side hook (minimal)**
   - Ship a co-located hook (`<script :type={Phoenix.LiveView.ColocatedHook} name=".ModalPanel">`) inside the component so consumers don’t touch `assets/js/app.js`.
   - The hook runs after every mount/update, finds `[autofocus]` (or the first focusable element), and focuses it unless the panel already contains the active element.
   - Backdrop clicks and Escape still use the built-in `Modal.hide/2` helpers so dismissal paths share the same animation.

6. **Focus handling**
   - Encourage callers to place `[autofocus]` or `data-autofocus` on their preferred target; the hook will respect it and fall back to the first focusable control.

7. **Documentation**
   - Provide guidance for: auto-open, hooking into `phx-remove`, wiring click-away, and using the JS helpers.
   - Note that keeping the modal rendered while it may be reused avoids re-mount overhead and maintains animation consistency.

## Open Questions
- Should we provide preset transitions (`:dialog`, `:sheet`) instead of expecting users to override the transition map?
- Do we want variants (`placement`, `size`) baked into the component or prefer composing utility classes via `@class`?
- Can we rely entirely on `[autofocus]` plus the client hook, or should we still expose an assign for explicit focus targets?
