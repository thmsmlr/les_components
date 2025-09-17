# Chart

## Overview
- Declarative wrapper around lightweight charting primitives (bar, line, area, donut) echoing Flux UI's chart examples.
- Should hydrate via LiveView hooks that use client-side library (e.g. Chart.js via ES module) but driven by server assigns for data updates.

## Public API
- `<.chart>` component under `LesComponentsWeb.Components.Chart`.
- Assigns:
  - `id` (required), `type` (`:line | :bar | :area | :pie | :donut`), `data` (map with `:labels`, `:datasets`).
  - `options` map forwarded to JS hook (serialized).
  - `legend?`, `responsive?`, `tooltip_formatter` (JS function name) for customizing UI.
  - Slots: `:empty_state` for no-data display, `:loading` for skeleton while data loads.

## Example usage
```heex
<.chart
  id="visitors-chart"
  type={:line}
  data={%{
    labels: Enum.map(1..7, &Calendar.day_name(&1)),
    datasets: [
      %{label: "Visitors", data: @visitors, color: "hsl(var(--chart-primary))"},
      %{label: "Signups", data: @signups, color: "hsl(var(--chart-secondary))"}
    ]
  }}
  options={%{tension: 0.4, fill: false}}
/>
```

## Implementation notes
- Component renders `<canvas>` wrapped in responsive container; LiveView hook (`phx-hook=".Chart"`) bootstraps chart instance.
- Provide `handle_event("update_chart", params, socket)` helper for streaming updates, e.g. pushing dataset via `push_event`.
- Consider server-driven fallback (simple SVG sparkline) when JS disabled.
- Keep payload small by diffing dataset updates; allow `phx-update="ignore"` on wrapper if hook fully manages DOM.

## Open questions
- Which charting library to standardize on? Evaluate licensing and bundle size.
- Should we ship Tailwind theming tokens (e.g. `--chart-primary`) from config to avoid hard-coded colors?
