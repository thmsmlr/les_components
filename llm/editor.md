# Editor

## Overview
- Rich text editor patterned after Flux UI's Editor component with toolbar, slash commands, and markdown sync.
- Should wrap `TipTap` or similar client-side editor but expose LiveView friendly API for content persistence.

## Public API
- `<.editor>` component in `LesComponentsWeb.Components.Editor`.
- Assigns:
  - `id`, `value` (HTML or markdown), `format` (`:html | :markdown`), `placeholder`.
  - `on_change` (event pushed with `%{"value" => ...}` diffed on debounce), `debounce` (ms).
  - `toolbar` option list enabling groups: `[:headers, :bold, :italic, :code, :link, :bullet_list, :ordered_list, :quote, :divider]`.
  - `slash_commands` mapping keywords -> payload to render inline command menu.
  - Slots: `:toolbar` to fully override toolbar rendering, `:footer` for status bar.

## Example usage
```heex
<.editor
  id="changelog-editor"
  value={@body}
  format={:markdown}
  placeholder="Write something awesome..."
  toolbar={[:headers, :bold, :italic, :link, :code, :divider, :quote]}
  on_change={JS.push("body_changed")}
  debounce={300}
/>
```

## Implementation notes
- Render a wrapper div with `phx-hook=".Editor"`; hook bootstraps TipTap instance and relays updates via `pushEvent` with throttling.
- Maintain server assign `editor_version` to prevent outdated updates.
- Provide `sanitize` helper to clean HTML with `HtmlSanitizeEx` before storing.
- Support slash commands by pushing event `"editor_slash"` with command key for server-provided completions.

## Open questions
- Decide whether to ship markdown preview tab or expect caller to wrap `<.editor>` with `<.tabs>`.
- Determine if collaborative editing via Presence should be part of the spec.
