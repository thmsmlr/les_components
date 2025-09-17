# Pagination

## Overview
- Pagination controls for tables and list views, matching Flux UI patterns (numbered pages, next/previous, page size selector).
- Supports both finite page counts and cursor-based pagination.

## Public API
- `<.pagination>` in `LesComponentsWeb.Components.Pagination`.
- Assigns:
  - `id`, `page`, `total_pages`, `per_page`, `count` (optional total entries).
  - `on_navigate` event receiving `%{"page" => page, "per_page" => per_page}`.
  - `per_page_options` list `[10, 25, 50]`, `show_edge_links?`, `disabled?`.
  - `mode` (`:page_numbers | :cursor`) where cursor mode expects `before`/`after` cursors.
  - Slots: `:summary` to override "Showing X–Y of Z" text.

## Example usage
```heex
<.pagination
  id="users-pagination"
  page={@page}
  total_pages={@total_pages}
  per_page={@per_page}
  count={@total_count}
  on_navigate={JS.push("change_page")}
  per_page_options={[10, 25, 50, 100]}
/>
```

## Implementation notes
- Render page numbers as `<.button variant="ghost">` to align with button styles.
- When `total_pages` > 7, collapse middle numbers using ellipsis button with `aria-hidden` text.
- Cursor mode: render Previous/Next buttons using provided cursors via hidden inputs in event payload.
- Provide `@summary_text` helper for easy summary string formatting.

## Open questions
- Should we expose keyboard shortcuts (left/right arrow) to navigate pages automatically via `phx-window-keydown`?
- Determine whether to auto-scroll to top on page change or leave to consumer LiveView.
