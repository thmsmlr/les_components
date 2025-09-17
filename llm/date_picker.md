# Date Picker

## Overview
- Text input with calendar popover for single or range selection, matching Flux UI Date Picker patterns.
- Builds on `<.calendar>` for the calendar grid, wrapping it in `<.popover>` or `<.sheet>` for mobile.

## Public API
- `<.date_picker>` in `LesComponentsWeb.Components.DatePicker`.
- Assigns:
  - `id`, `value` (`Date` or range tuple), `placeholder`, `format` (default `"MMM d, yyyy"`).
  - `on_change` event; emits ISO8601 date(s).
  - `min_date`, `max_date`, `disabled`, `mode` (`:single | :range | :multiple`).
  - `show_time?` to optionally collect time; when true expose `time_value` and `on_time_change`.
  - Slots: `:trigger` for custom button/input, `:footer` for quick actions (Today, Clear).

## Example usage
```heex
<.date_picker
  id="booking-date"
  value={@booking_dates}
  mode={:range}
  placeholder="Choose dates"
  on_change={JS.push("dates_changed")}
  min_date={Date.utc_today()}
>
  <:footer>
    <div class="flex justify-between">
      <.button variant="ghost" size="xs" phx-click={JS.push("set_today")}>Today</.button>
      <.button variant="ghost" size="xs" phx-click={JS.push("clear_dates")}>Clear</.button>
    </div>
  </:footer>
</.date_picker>
```

## Implementation notes
- Use `<.input>` for the text field to reuse focus styles; clicking opens popover.
- Keep internal assigns `open?`, `display_month`, and re-use `<.calendar>` component with `phx-target={@myself}`.
- Provide mask formatting on the input with LiveView hook to enforce `format` pattern.
- For mobile, automatically switch to `Sheet` overlay occupying full width with done/cancel buttons.

## Open questions
- Determine if time picker integration should use separate `<.time_picker>` component instead.
- Consider built-in presets (Last 7 days, This month) and how to expose them (assign vs slot?).
