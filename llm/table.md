# Table

## Overview
- Responsive data table component inspired by Flux UI Table: sortable headers, selectable rows, zebra striping, empty states.
- Provides optional compact mode and mobile card fallback.

## Public API
- `<.table>` root component in `LesComponentsWeb.Components.Table`.
- Assigns:
  - `id`, `rows` list, `columns` list `%{id:, label:, width:, align:, sortable?:, formatter:}`.
  - `row_id` function (`fn row -> term`) for DOM ids, `selected_ids` list, `on_sort` event, `on_select` event.
  - `dense?`, `striped?`, `sticky_header?`, `mobile_breakpoint`.
  - Slots: `:col` for custom header cell, `:row` for row layout `%{row:, selected?:}`, `:empty`, `:footer` for totals.

## Example usage
```heex
<.table
  id="billing-table"
  columns={[
    %{id: :invoice, label: "Invoice"},
    %{id: :amount, label: "Amount", align: :right, sortable?: true},
    %{id: :status, label: "Status"}
  ]}
  rows={@invoices}
  row_id={& &1.id}
  selected_ids={@selected_invoices}
  on_select={JS.push("toggle_invoice")}
  on_sort={JS.push("sort_invoices")}
>
  <:row :let={row}>
    <td>{row.invoice}</td>
    <td class="text-right">{Number.Currency.format(row.amount)}</td>
    <td>
      <.badge variant={row.status_variant}>{row.status_label}</.badge>
    </td>
  </:row>
  <:empty>
    <div class="p-6 text-center text-muted-foreground">No invoices yet.</div>
  </:empty>
</.table>
```

## Implementation notes
- Use CSS grid for responsive stacking: hide header on mobile, render each row as card with `data-label` attributes.
- Provide `sortable` state by rendering button in header with `aria-sort`; use `JS.push` to toggle sort direction.
- Support selection by including checkbox column; integrate with `<.checkbox>` component.
- Expose `table_classes(assigns)` helper for customizing density/borders.

## Open questions
- Should we include column resizing/responsiveness out of the box?
- Determine virtualization strategy for very large datasets (maybe separate `<.table.virtual>` helper).
