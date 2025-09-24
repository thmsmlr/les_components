# Avatar Component Template

This directory is the canonical source for the avatar component. The files here serve two purposes:

- During development the Phoenix application compiles modules directly from `priv/igniter/components/avatar/lib`, so docs and playgrounds always reflect the latest template source.
- During installation the Igniter pipeline copies these same files into a host project and applies any follow-up patches defined for the component.

## Files

- `lib/les_components_web/components/avatar.ex` – core component implementation.
- `component.exs` – manifest metadata describing installer expectations and previews.

Additional setup steps (e.g. Tailwind utilities, JS hooks) should live alongside the template files so they can be consumed by both the docs environment and the installer. You can dry-run the Igniter flow locally with:

```
mix les.install avatar --dry-run
```

and apply it to test fixture apps to confirm idempotency once the component is ready.
