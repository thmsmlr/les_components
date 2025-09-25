# Component Migration Plan

This document outlines the repeatable steps for moving Igniter component templates out of
`priv/igniter/components/<component>` and co-locating them with their runtime Phoenix
modules under `lib/les_components_web/components/<component>/`.

The initial Avatar migration established the new layout and accompanying automated tests;
future component migrations should follow the process below to remain consistent and to
keep the installer working end-to-end.

## Prerequisites

- Ensure you have `mix` tooling available and that `mix deps.get` has been run.
- Familiarize yourself with `LesComponents.Installer` and the new test in
  `test/installer/installer_test.exs` so you understand how manifests are discovered and
  validated.
- Confirm you are working from a clean git state before starting a new component
  migration.

## Migration Steps (per component)

1. **Identify the legacy files**
   - Legacy structure lives at `priv/igniter/components/<component>/`.
   - Typical files include:
     - `component.exs` manifest
     - `README.md`
     - Runtime source files under `lib/les_components_web/components/...`

2. **Create the new component directory**
   - Create `lib/les_components_web/components/<component>/` if it does not exist.
   - This directory will contain:
     - `manifest.exs` (renamed manifest)
     - `README.md` (updated documentation)
     - Any auxiliary files you want packaged with the component (optional).

3. **Move the runtime module into `lib/`**
   - If the component module only existed under `priv/`, move it to
     `lib/les_components_web/components/<component>.ex` (same location used by the app at
     runtime).
   - Update module references to ensure the code still compiles after the move.

4. **Update the manifest**
   - Rename `component.exs` to `manifest.exs` as you copy it into the new directory.
   - Ensure each file entry includes `source: :project` (or another explicit source if
     required). Example:
     - `%{path: "lib/les_components_web/components/button.ex", type: :elixir, source: :project}`
   - Adjust any paths or metadata as necessary.

5. **Refresh the README**
   - Rewrite `README.md` to mention the new location (`lib/les_components_web/components/...`).
   - Document any manual follow-up steps an installer user should perform.

6. **Clean up the legacy directory**
   - Remove the now-empty `priv/igniter/components/<component>/` directory once files have
     been moved and references updated.

7. **Verify installer output manually (optional but recommended)**
   - From the project root, create a scratch Phoenix app to exercise the installer:
     ```bash
     mix phx.new tmp/<component>_install_app --no-ecto --install
     ```
   - Inside the scratch app, add `{ :les_components, path: "../..", runtime: false }` to
     `mix.exs`, run `mix deps.get`, then execute:
     ```bash
     mix les.install <component> --yes
     ```
   - Confirm generated files and imports look correct. Remove the scratch app when done.

8. **Run automation**
   - `mix format`
   - `mix test`
   - `mix precommit`
   - The parameterized installer test will automatically pick up the new manifest and
     ensure it installs cleanly.

9. **Review and commit**
   - Check `git status` to ensure only the expected files changed.
   - Commit with a message like `"Co-locate <component> manifest"`.

## Post-Migration Clean-up (after all components are moved)

- Once every component has been migrated and legacy directories are empty, consider
  removing the `priv/igniter/components/` root and the fallback path inside
  `LesComponents.Installer.@component_roots`.
- Update documentation (`README.md`, `AGENTS.md`, etc.) to reflect that all components now
  live under `lib/les_components_web/components/`.

## Notes for Automation

- The installer test is safe to run concurrently across agents because each test spins up
  an isolated Igniter project; no shared filesystem state is modified.
- When multiple agents work on different components simultaneously, ensure they create
  uniquely named scratch Phoenix apps under `tmp/` to avoid collisions (e.g., include the
  component name in the directory).
- If a component uses additional assets (CSS, JS, etc.), include those files in the new
  component directory and add corresponding `files` entries with the correct `source`
  specification.

By following these steps for each component, we keep the project structure consistent and
maintain confidence that the installer continues to generate working code for all
available components.
