# Autocomplete

## Overview
- Search-as-you-type surface that mirrors Flux UI's autocomplete behaviour: typeahead input, keyboard navigation, and selectable results.
- Should work with static option lists or async loaders for remote data sets.
- Emphasize accessible markup (combobox with listbox semantics, aria-activedescendant pattern).

## Public API
- `<.autocomplete>` function component under `LesComponentsWeb.Components.Autocomplete`.
- Required assigns: `id`, `value`, `options` (list of option maps or `%{label:, value:}`), and `on_change` (`JS` or event name to push).
- Optional assigns:
  - `debounce` (ms) for `phx-debounce`.
  - `placeholder`, `empty_message`, `loading?`, `disabled?`.
  - `load_options` anonymous function for server-side fetching (`fn query -> {:ok, options} | {:error, reason}`) triggered on change via `Req` if remote.
  - `option_label` / `option_value` functions for custom option mapping.
  - Slots: `:option` for custom option rendering, receives assigns `%{option: ..., selected?: ...}`; `:empty_state` for custom empty UI.

## Example usage
```elixir
# live_view.ex
@impl true
def mount(_params, _session, socket) do
  {:ok,
   socket
   |> assign(:city_query, "")
   |> assign(:cities, [])
   |> assign(:loading_cities?, false)}
end

@impl true
def handle_event("search_cities", %{"query" => query}, socket) do
  {:noreply,
   socket
   |> assign(:city_query, query)
   |> assign(:loading_cities?, true)
   |> start_async(:fetch_cities, fn -> fetch_cities(query) end)}
end

@impl true
def handle_async(:fetch_cities, {:ok, results}, socket) do
  {:noreply,
   socket
   |> assign(:cities, results)
   |> assign(:loading_cities?, false)}
end
```

```heex
<.autocomplete
  id="city-search"
  value={@city_query}
  options={@cities}
  loading?={@loading_cities?}
  on_change={JS.push("search_cities")}
  placeholder="Search cities"
  empty_message="No cities found"
>
  <:option :let={city}>
    <div class="flex items-center gap-2">
      <.icon name="hero-building-office" class="h-4 w-4" />
      {city[:label]}
    </div>
  </:option>
</.autocomplete>
```

## Implementation notes
- Wrap input and popover within the existing `<.sheet>` overlay primitives for mobile fallback.
- Use LiveView hooks or phx-targeted events to manage open/close state; prefer server-side state via assigns (`open?`).
- Manage keyboard navigation with LiveView JS commands (`JS.focus`, `phx-keyup`) and expose `highlighted_index` assign.
- Ensure option list is virtualizable for large data sets (accept `max_visible` and use scroll container).
- Provide `phx-window-keydown` handler for escape/enter.

## Open questions
- Should async loading be standardized with `Task.async_stream` helper or expect the LiveView to own concurrency?
- Decide whether to support grouped results similar to Flux UI sections.
