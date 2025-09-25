# Component Migration Playbook

This playbook breaks down the exact work required to migrate each existing component to
our new Igniter manifest layout. Follow the **Global Migration Steps** once for every
component listed in **Component Checklists**. Avatar has already been migrated and serves
as the canonical example (`lib/les_components_web/components/avatar/`). Core support files
such as `core_components.ex`, `preview.ex`, and everything inside `components/layouts/`
stay where they are and do **not** receive manifests.

## Global Migration Steps (repeat for each component)

1. **Create the co-located directory**
   - Path: `lib/les_components_web/components/<component>/`
   - Contents:
     - `manifest.exs`
     - `README.md`
     - Any component-specific assets (optional, e.g., JS/CSS templates)

2. **Author `manifest.exs`**
   - Base structure:
     ```elixir
     %{
       name: "<component>",
       label: "<Human Label>",
       module: "LesComponentsWeb.Components.<ComponentModule>",
       version: "0.1.0",
       description: "One-line description of the component",
       dependencies: [],
       files: [
         %{path: "lib/les_components_web/components/<component>.ex", type: :elixir, source: :project}
       ],
       previews: [
         %{live_view: "LesComponentsWeb.Docs.Components.<Component>Live"}
       ],
       tags: ["ui"],
       license: "MIT"
     }
     ```
   - Add additional `files` entries for any supporting code (HEEx partials, CSS, etc.).
   - Use `source: :project` so the installer copies the canonical file from the repo.

3. **Write `README.md`**
   - Mention that the runtime module lives at
     `lib/les_components_web/components/<component>.ex`.
   - Outline any manual follow-up required after installation.
   - Include the standard scratch-installation verification snippet:
     ```
     mix les.install <component> --dry-run
     ```

4. **Remove legacy template directory** (if it exists)
   - Delete `priv/igniter/components/<component>/` once files have been moved.

5. **Run validation**
   - `mix format`
   - `mix test`
   - `mix precommit`
   - The parameterized installer regression (`test/installer/installer_test.exs`) will
     automatically pick up the new manifest.

6. **Manual smoke test (recommended)**
   - Generate a scratch Phoenix app under `tmp/<component>_install_app`.
   - Add `{ :les_components, path: "../..", runtime: false }` to its `mix.exs`.
   - Run `mix deps.get` and `mix les.install <component> --yes`.
   - Inspect generated files, then remove the scratch project.

7. **Commit**
   - Use a message like `"Co-locate <component> manifest"`.

## Component Checklists

Mark items complete as you migrate each component. `Runtime Module` and `Docs LiveView`
are provided to save lookup time while authoring manifests.

### Accordion
- [ ] Directory: `lib/les_components_web/components/accordion/`
- [ ] Manifest points to `lib/les_components_web/components/accordion.ex`
- [ ] README created/updated
- [ ] Scratch install (`mix les.install accordion --yes`) verified
- Runtime Module: `lib/les_components_web/components/accordion.ex`
- Docs LiveView: `lib/les_components_web/live/docs/components/accordion_live.ex`

### Badge
- [ ] Directory: `lib/les_components_web/components/badge/`
- [ ] Manifest points to `lib/les_components_web/components/badge.ex`
- [ ] README created/updated
- [ ] Scratch install verified (`mix les.install badge --yes`)
- Runtime Module: `lib/les_components_web/components/badge.ex`
- Docs LiveView: `lib/les_components_web/live/docs/components/badge_live.ex`

### Breadcrumb
- [ ] Directory: `lib/les_components_web/components/breadcrumb/`
- [ ] Manifest points to `lib/les_components_web/components/breadcrumb.ex`
- [ ] README created/updated
- [ ] Scratch install verified (`mix les.install breadcrumb --yes`)
- Runtime Module: `lib/les_components_web/components/breadcrumb.ex`
- Docs LiveView: `lib/les_components_web/live/docs/components/breadcrumb_live.ex`

### Button
- [ ] Directory: `lib/les_components_web/components/button/`
- [ ] Manifest points to `lib/les_components_web/components/button.ex`
- [ ] README created/updated
- [ ] Scratch install verified (`mix les.install button --yes`)
- Runtime Module: `lib/les_components_web/components/button.ex`
- Docs LiveView: `lib/les_components_web/live/docs/components/button_live.ex`

### Callout
- [ ] Directory: `lib/les_components_web/components/callout/`
- [ ] Manifest points to `lib/les_components_web/components/callout.ex`
- [ ] README created/updated
- [ ] Scratch install verified (`mix les.install callout --yes`)
- Runtime Module: `lib/les_components_web/components/callout.ex`
- Docs LiveView: `lib/les_components_web/live/docs/components/callout_live.ex`

### Card
- [ ] Directory: `lib/les_components_web/components/card/`
- [ ] Manifest points to `lib/les_components_web/components/card.ex`
- [ ] README created/updated
- [ ] Scratch install verified (`mix les.install card --yes`)
- Runtime Module: `lib/les_components_web/components/card.ex`
- Docs LiveView: `lib/les_components_web/live/docs/components/card_live.ex`

### Dropdown
- [ ] Directory: `lib/les_components_web/components/dropdown/`
- [ ] Manifest points to `lib/les_components_web/components/dropdown.ex`
- [ ] README created/updated
- [ ] Scratch install verified (`mix les.install dropdown --yes`)
- Runtime Module: `lib/les_components_web/components/dropdown.ex`
- Docs LiveView: `lib/les_components_web/live/docs/components/dropdown_live.ex`

### Input
- [ ] Directory: `lib/les_components_web/components/input/`
- [ ] Manifest points to `lib/les_components_web/components/input.ex`
- [ ] README created/updated
- [ ] Scratch install verified (`mix les.install input --yes`)
- Runtime Module: `lib/les_components_web/components/input.ex`
- Docs LiveView: `lib/les_components_web/live/docs/components/input_live.ex`

### Loading
- [ ] Directory: `lib/les_components_web/components/loading/`
- [ ] Manifest points to `lib/les_components_web/components/loading.ex`
- [ ] README created/updated
- [ ] Scratch install verified (`mix les.install loading --yes`)
- Runtime Module: `lib/les_components_web/components/loading.ex`
- Docs LiveView: `lib/les_components_web/live/docs/components/loading_live.ex`

### Modal
- [ ] Directory: `lib/les_components_web/components/modal/`
- [ ] Manifest points to `lib/les_components_web/components/modal.ex`
- [ ] README created/updated
- [ ] Scratch install verified (`mix les.install modal --yes`)
- Runtime Module: `lib/les_components_web/components/modal.ex`
- Docs LiveView: `lib/les_components_web/live/docs/components/modal_live.ex`

### Popover
- [ ] Directory: `lib/les_components_web/components/popover/`
- [ ] Manifest points to `lib/les_components_web/components/popover.ex`
- [ ] README created/updated
- [ ] Scratch install verified (`mix les.install popover --yes`)
- Runtime Module: `lib/les_components_web/components/popover.ex`
- Docs LiveView: `lib/les_components_web/live/docs/components/popover_live.ex`

### Separator
- [ ] Directory: `lib/les_components_web/components/separator/`
- [ ] Manifest points to `lib/les_components_web/components/separator.ex`
- [ ] README created/updated
- [ ] Scratch install verified (`mix les.install separator --yes`)
- Runtime Module: `lib/les_components_web/components/separator.ex`
- Docs LiveView: `lib/les_components_web/live/docs/components/separator_live.ex`

### Sheet
- [ ] Directory: `lib/les_components_web/components/sheet/`
- [ ] Manifest points to `lib/les_components_web/components/sheet.ex`
- [ ] README created/updated
- [ ] Scratch install verified (`mix les.install sheet --yes`)
- Runtime Module: `lib/les_components_web/components/sheet.ex`
- Docs LiveView: `lib/les_components_web/live/docs/components/sheet_live.ex`

### Tabs
- [ ] Directory: `lib/les_components_web/components/tabs/`
- [ ] Manifest points to `lib/les_components_web/components/tabs.ex`
- [ ] README created/updated
- [ ] Scratch install verified (`mix les.install tabs --yes`)
- Runtime Module: `lib/les_components_web/components/tabs.ex`
- Docs LiveView: `lib/les_components_web/live/docs/components/tabs_live.ex`

### Tooltip
- [ ] Directory: `lib/les_components_web/components/tooltip/`
- [ ] Manifest points to `lib/les_components_web/components/tooltip.ex`
- [ ] README created/updated
- [ ] Scratch install verified (`mix les.install tooltip --yes`)
- Runtime Module: `lib/les_components_web/components/tooltip.ex`
- Docs LiveView: `lib/les_components_web/live/docs/components/tooltip_live.ex`

## After All Components Are Migrated

- Remove the legacy `priv/igniter/components/` directory and drop the fallback path from
  `LesComponents.Installer.@component_roots`.
- Update public docs (`README.md`, `AGENTS.md`, site docs) to mention the new structure.
- Consider adding additional automation (e.g. CI check) to ensure every component has a
  co-located `manifest.exs` and README present.

This playbook is designed so multiple agents can pick up different components in
parallel. Stick to the checklist, run the automation suite, and the installer regression
will keep us honest.
