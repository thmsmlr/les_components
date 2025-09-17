# Calendar

## Overview
- Displays an interactive month grid with keyboard navigation and accessible semantics, similar to Flux UI's calendar building block.
- Supports single date selection, date range selection, and disabled days.

## Public API
- Function component `<.calendar>` in `LesComponentsWeb.Components.Calendar`.
- Assigns:
  - `id` (required), `month` (`Date` representing current visible month), `selected` (`Date` or `{start_date, end_date}` tuple), and `on_change` event name or `JS` command pushed with `%{"date" => ...}` payload.
  - `min_date`, `max_date`, and `disabled` (list of dates or predicate function).
  - `show_week_numbers?`, `first_day_of_week` (1..7).
  - Slots: `:day` for custom cell rendering `%{date:, in_month?:, selected?:, disabled?:, today?:}`; `:header` to override month/year header.

## Example usage
```heex
<.calendar
  id="booking-calendar"
  month={@visible_month}
  selected={@selected_range}
  min_date={Date.utc_today()}
  on_change={JS.push("select_date")}
  first_day_of_week={1}
>
  <:day :let={day}>
    <button
      type="button"
      class={calendar_day_classes(day)}
      disabled={day.disabled?}
      phx-click={JS.push("select_date", value: %{date: Date.to_iso8601(day.date)})}
    >
      {Calendar.strftime(day.date, "%e")}
    </button>
  </:day>
</.calendar>
```

## Implementation notes
- Backing module should expose helpers: `calendar_day_classes/1`, `next_month/1`, `prev_month/1`.
- Manage keyboard focus with `phx-keydown` handlers on the root element; maintain `focused_date` assign.
- Provide `handle_event("navigate", %{"month" => +1})` convenience for header controls.
- Use `:timer.send_interval` for optional auto-advance (carousel) behaviour if required.

## Open questions
- Should we bundle range preview hover (as Flux does) or leave to consumers via `:day` slot and events?
- Determine if multi-month display (two months side-by-side) should be built-in or a composition pattern.
