# Igniter-Based Component Installer Plan

## Goals
- Ship a `mix` workflow that lets consumers install individual components (e.g. `les.button`) or pull component bundles directly from a GitHub URL, similar to shadcn/ui.
- Reuse Igniter's template/patch engine so installations can update existing projects safely (merge config, CSS, JS, LiveView hooks) and stay idempotent.
- Produce a manifest describing components, their dependencies, and any follow-up instructions so we can validate requests before we touch the filesystem.

## Background + Research Takeaways
- Igniter mix tasks can compose other generators and patch existing files via helpers like `Igniter.compose_task/3`, `Igniter.create_new_elixir_file/3`, and Phoenix-aware utilities such as `Igniter.Libs.Phoenix.add_pipeline/4`. These let us weave new modules, router scopes, configs, and asset changes into downstream apps without hand-editing files.
- Libraries such as Mishka Chelekom structure their Igniter assets under `priv/...` and call `Igniter.copy_template/4` so reusable component templates can be applied into target projects while respecting Phoenix naming/layout conventions.
- Igniter installers are just mix tasks (e.g. `<pkg>.install`), so we can hide complexity behind a single `mix les.install ...` command while still supporting dry-run output, grouping, and composition with other Igniter-powered installers.

## Proposed Architecture
- **Component manifest**: Create `priv/components/manifest.json` (or `.exs`) listing canonical component names, target files, dependencies, and optional setup callbacks. Include metadata for docs/snippets and remote source (defaulting to local template).
- **Igniter templates**: For each component, create assets under `priv/igniter/components/<component>/` containing HEEx modules, docs, CSS fragments, and optional preview wiring. Use Igniter placeholders to inject the host app name, web namespace, and other project-specific data at install time.
- **Installer Mix task**: Implement `Mix.Tasks.Les.Install` that accepts component names or `--from GitHubURL`. The task should:
  1. Parse args and resolve requested components (following dependency graph).
  2. Download/prepare template source. For remote URLs, use `Req` to fetch archive/manifest, cache in `Mix.Project.build_path/igniter_cache`, and unzip.
  3. Build an Igniter plan: add new component modules, patch `core_components.ex`, inject doc links, add CSS breakdowns, etc.
  4. Execute Igniter steps with dry-run support (`--dry-run`) and verbose logging for users.
- **Dependency orchestration**: Resolve transitive dependencies before running Igniter. Validate that existing files are compatible (version info in manifest). Offer `--force` to override conflicts.
- **Docs + Preview updates**: Extend internal docs/previews so newly installed components can be surfaced. Provide optional `--include-preview` flag to drop LiveStorybook entries.
- **GitHub source support**: Accept `mix les.install --from https://github.com/org/repo/path?ref=...`. Expect the remote repo to expose a `les_components_manifest.json`. Fetch manifest with `Req`, select requested components, then run the same pipeline.

## Template Source Strategy
- **Adopted approach (template-first)**: Treat the Igniter directory as the canonical home for component code. Author each component directly under `priv/igniter/components/<component>/` and load those modules into the Phoenix docs site via runtime compilation so docs/previews and installers always share the same files.
  - Provide a loader that watches template directories and compiles HEEx/Elixir files into the dev endpoint (e.g. `LesComponents.TemplateLoader`).
  - During development, Phoenix reloads will pick up edits to the Igniter source thanks to the loader, giving instant feedback for designers.
  - When running `mix les.install`, the installer simply copies/patches from the same files users see in docs—no export step needed.
  - Offer a `mix les.template.check` task to ensure template files compile and to surface missing metadata before publishing.
- **Template anatomy**: Maintain per-component folders with the runtime module (`component.ex`), optional HEEx fragments, shared helper imports, and patch snippets for host integration (e.g. Tailwind, `core_components.ex`). Shared assets live under `priv/igniter/components/_common/` and are referenced via Igniter helpers.
- **Docs integration**: Update the docs/preview pipeline to reference the Igniter templates and component metadata directly (e.g. reading manifests, executing preview stories from template source). Add guardrails so previews fail fast if a template is missing required slots/assigns.
- **Release workflow**: Tag templates with semantic version metadata inside the manifest. When cutting releases, run automated checks that render docs, execute preview tests, and dry-run `mix les.install` across fixture apps.

[^alt]: Earlier drafts considered component-first exports or a shared DSL that generates both runtime and template files. Those remain viable fallbacks if the template-first loader proves too burdensome or conflicts with future tooling.
## Implementation Steps
1. **Manifest + utilities**
   - Define `%LesComponents.Installer.Component{}` struct and helpers for loading local/remote manifests.
   - Implement dependency resolver and validation (unknown component, cycles, version mismatch).
2. **Template curation**
   - Audit each component (e.g. `LesComponentsWeb.Components.Button`) and create matching template directories with HEEx + docs + test assets.
   - Add shared partials (e.g. styles, icons) to a `common` template folder so we can reuse across installers.
3. **Igniter pipeline**
   - Build modules wrapping Igniter DSL (`LesComponents.Installer.Igniter`). Provide helpers like `add_component_module/2`, `patch_core_component/3`, `append_preview/3`.
   - Ensure tasks update `lib/my_app_web/components/core_components.ex`, `assets/tailwind.config.js`, `assets/css/app.css`, etc., only when deltas are needed.
4. **Mix task UX**
   - Implement `Mix.Tasks.Les.Install` with `OptionParser`. Support: `--dry-run`, `--force`, `--from`, `--profile`, `--list`.
   - `--list` prints available components (local + remote). For remote lists, show version and description from manifest.
5. **Remote GitHub ingestion**
   - Use `Req.get/1` to fetch archives or raw manifests. Handle `.zip` or `.tar.gz`. Cache archives locally. Verify checksum/version.
   - Allow direct install from GitHub repo path by downloading `manifest.json` + template contents (may require hitting GitHub API `archive.zip` URLs).
6. **Developer experience**
   - Provide README updates and `mix help les.install` docs.
   - Ship sample `priv/igniter/components/example` so we can iterate; document how outside contributors can add new components.

## Testing Strategy
- **Resolver unit tests**: Ensure manifest parsing, dependency resolution, and error reporting (unknown component, version mismatch) work via pure ExUnit tests.
- **Mix task integration tests**: Use `MixTest.Case` to run `mix les.install` inside a temporary project. Assert generated files match snapshots (e.g. use `ExUnitTmp` / `tmp_dir`).
- **Igniter execution tests**: Leverage Igniter test helpers or run against stub project fixtures to assert patches apply cleanly and rerunning is idempotent.
- **Remote fetch tests**: Use `Bypass` to simulate GitHub responses; validate HTTP errors, checksum validation, and caching logic.
- **Docs coverage**: Add tests that `--list` prints manifest contents and that help docs render expected usage text.
- **CI hooks**: Extend existing `mix precommit` pipeline to run installer tests and ensure generated artifacts stay formatted.

## Developer Experience Notes
- Implement a dev-only loader that compiles modules directly from `priv/igniter/components` so code reloading reflects template edits instantly.
- Expose `mix les.diff COMPONENT` and `mix les.template.check` helpers for previewing installer changes and validating template metadata before release.
- Document contributor workflow: build components under the template tree, add manifest entries, run the check task, and ensure docs previews render from the same files.
