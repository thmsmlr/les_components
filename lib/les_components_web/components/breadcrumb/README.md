# Breadcrumb Component Template

This directory describes how the breadcrumb component is shipped through the installer. The implementation lives with the rest of the Phoenix components under `lib/les_components_web/components/breadcrumb.ex` and is re-used by the installer at generation time.

## Files

- `manifest.exs` – manifest metadata describing installer expectations and previews.

Run the Igniter flow locally with:

```
mix les.install breadcrumb --dry-run
```

No additional manual follow-up is required after installation; the component relies on the canonical source file in `lib/`.

Apply the installer against a scratch Phoenix app to confirm the component integrates as expected.
