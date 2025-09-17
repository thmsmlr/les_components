# Button Loading: Controlled and Uncontrolled Design Plan

This document proposes a clear API and implementation path for handling both controlled and uncontrolled loading states in `LesComponentsWeb.Components.Button`.

## TL;DR
- Loading is opt‑in by default: `loading` defaults to `nil` (no loading UI/behavior).
- Controlled mode: set `loading` to `true` (force spinner/disabled) or `false` (force not loading).
- Uncontrolled mode: set `loading` to `:auto` to wire the spinner and interactivity to LiveView’s `phx-click-loading` / `phx-submit-loading`.
- Keep the API minimal (no extra opts for ARIA labels or “disabled while loading”).

---

## Goals
- Preserve ergonomic, zero-config behavior for LiveView events and forms.
- Allow explicit, programmatic control when a long‑running task outlives a single `phx-*` event or isn’t tied to one.
- Keep the API small, predictable, and accessible.

## Non-Goals
- Do not add text‑swap helpers (that’s `phx-disable-with`, which we’ll leave as caller opt‑in via `rest`).
- Do not introduce JS hooks for loading; rely on LiveView bindings and assigns.

---

## API Surface

Attrs (new/changed):
- `loading :: true | false | :auto | nil` (default `nil`)
  - `true`  → controlled ON (force spinner visible, disable interactivity as appropriate).
  - `false` → controlled OFF (force not loading; no spinner, normal interactivity unless caller passes `disabled`).
  - `:auto` → uncontrolled (spinner and interactivity tied to `phx-click-loading` / `phx-submit-loading`).
  - `nil`   → no loading behavior at all (spinner not rendered; no special classes) — opt‑in by design.
- `slot :spinner` (optional)
  - Overrides the default spinner SVG.

---

## Behavior

Terminology: “container” means the rendered element (`<button>`, `<a>`, or `<div>`) and its computed classes.

- Uncontrolled (`loading = :auto`)
  - Spinner: present but hidden by default; revealed with Tailwind variants `phx-click-loading:inline phx-submit-loading:inline`.
  - Interaction: automatically gated during the loading window via container classes `phx-click-loading:pointer-events-none phx-submit-loading:pointer-events-none`.
  - Accessibility: rely on visual feedback; do not add `aria-busy` (the window is short and event-scoped).
- Controlled ON (`loading = true`)
  - Spinner: forced visible (`inline`, no `phx-*-loading` gating).
  - Interaction: disabled explicitly.
    - `<button>`: set `disabled` attribute; add `aria-busy="true"`.
    - `<a>`/`navigate`/`patch`: set `aria-disabled="true"`, `tabindex="-1"`, and add `pointer-events-none`.
- Controlled OFF (`loading = false`)
  - Spinner hidden; no automatic gating. Caller’s explicit `disabled` still applies.
- No loading (`loading = nil`)
  - Spinner not rendered; no gating; behaves like a plain button/link.

Content visibility (optional nicety; can land in a follow‑up):
- We may wrap the label and leading/trailing slots in a `span` with classes:
  - Uncontrolled: `phx-click-loading:invisible phx-submit-loading:invisible` (prevents layout shift when spinner appears).
  - Controlled ON: apply `invisible` directly.
  - Controlled OFF: no change.
- This is an opt‑in detail we can control internally without new props; if we prefer to expose it, add `content_hide_while_loading :: boolean` (default `false`).

Precedence rules:
- Caller‑provided `disabled` always disables, regardless of `loading`.
- In controlled ON, we add disabled/ARIA even if the caller didn’t.
- For anchors, we cannot add native `disabled`; use `aria-disabled`, `tabindex`, and `pointer-events-none`.

---

## Markup/Classes Changes (high level)

Spinner element classes:
- Base: `size-4 shrink-0 animate-spin`.
- Visibility by mode:
  - `:auto` → `hidden phx-click-loading:inline phx-submit-loading:inline`.
  - `true` → `inline`.
  - `false` → `hidden`.

Container classes for interaction gating:
- `:auto` → `phx-click-loading:pointer-events-none phx-submit-loading:pointer-events-none`.
- `true`  → add `pointer-events-none`; also set `disabled` for `<button>` or `aria-disabled`/`tabindex` for `<a>`.

Accessibility:
- Controlled ON → `aria-busy="true"`.

---

## Implementation Steps

1) Attrs and normalization
- Change/define `attr :loading, :any, default: nil` (accepted values: `true | false | :auto | nil`).
- Add `slot :spinner` (optional).
- Normalize to `mode :: :auto | :on | :off | :none`:
  - `:auto` → `:auto`
  - `true`  → `:on`
  - `false` → `:off`
  - `nil`   → `:none`

2) Class computation
- Extend `get_loading_classes/1` (or equivalent) to accept `:auto | :on | :off | :none` and return pointer‑event utilities for `:auto` and `:on`.

3) Container attributes
- When `mode == :on`:
  - If tag is `<button>`, set `disabled` and `aria-busy`.
  - If tag is `<a>`/`navigate`/`patch`, set `aria-disabled`, `tabindex="-1"`, and merge `pointer-events-none` into classes.

4) Spinner rendering
- Prefer the `:spinner` slot if given; else render default SVG.
- Apply mode-specific visibility classes.

5) Optional: content invisibility
- Wrap inner content in a `span` and toggle visibility per mode (see “Content visibility”).

6) Docs and examples
- Update `@doc` examples to show all four states and a custom spinner.

7) Tests (LiveViewTest)
- Render tests for each tag (`<button>`, external `<a>`, `navigate`, `patch`).
- Verify spinner visibility by mode via selectors.
- Verify disabled/aria combinations.
- Verify uncontrolled behavior toggles with a `phx-click`/`phx-submit` simulation.

---

## Examples

Default (no loading):
```heex
<.button>Save</.button>
```

Uncontrolled (opt‑in):
```heex
<.button loading={:auto} phx-click="save">Save</.button>
<.button loading={:auto} type="submit">Save</.button>
```

Controlled ON:
```heex
<.button loading={true}>Save</.button>
<.button navigate={~p"/users"} loading={true} aria_loading_label="Navigating">Users</.button>
```

Controlled OFF:
```heex
<.button loading={false}>Static</.button>
```

Custom spinner:
```heex
<.button phx-click="save">
  <:spinner><.icon name="hero-arrow-path" class="size-4 animate-spin" /></:spinner>
  Save
  </.button>
```

Explicitly disabled by caller (wins):
```heex
<.button disabled>Save</.button>
```

---

## Backward Compatibility & Migration
Not applicable. We will not preserve the previous behavior. Call sites must opt‑in by setting `loading`.

---

## Accessibility Notes
- Controlled ON sets `aria-busy="true"` and disables/marks links appropriately.

---

## Open Questions for Tweaks
- Do we want to hide the label/icons while the spinner is visible?
  - Option A: keep content visible (current behavior) → least surprising.
  - Option B: hide content with `invisible` to avoid visual duplication; add `content_hide_while_loading` (default `false`).
- Do we want an explicit `loading_icon` attr as a shorthand alternative to the `:spinner` slot?
- For `navigate`/`patch`, should we also add a tiny `delay-75` class to make the spinner noticeable on fast routes?

---

## Acceptance Checklist
- New attrs/slot compiled and dialyzed.
- Button renders correctly for all tag variants.
- Spinner visibility matches the mode.
- Disabled/ARIA semantics validated across tags.
- No breaking changes for existing `loading` usage.
- Module docs updated with examples.

---

## Rollout
- Implement behind a single PR.
- Update docs/live examples under `lib/les_components_web/live/docs/components/button_live.ex`.
- Run `mix precommit` and fix any pending issues.
