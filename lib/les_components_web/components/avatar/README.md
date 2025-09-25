# Avatar Component Template

This directory describes how the avatar component is shipped through the installer. The implementation lives with the rest of the Phoenix components under `lib/les_components_web/components/avatar.ex` and is re-used by the installer at generation time.

## Files

- `manifest.exs` – manifest metadata describing installer expectations and previews.

Because the source file sits inside `lib/`, the docs and playground always exercise the exact code that will be generated. The installer reads from the project source tree so there is a single canonical implementation to maintain.

Run the Igniter flow locally with:

```
mix les.install avatar --dry-run
```

Apply the installer against a scratch Phoenix app to confirm the component integrates as expected.
