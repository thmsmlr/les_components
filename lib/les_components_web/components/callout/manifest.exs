%{
  name: "callout",
  label: "Callout",
  module: "LesComponentsWeb.Components.Callout",
  version: "0.1.0",
  description:
    "Flexible callout panel with color palettes, icons, and action slots for highlighted content.",
  dependencies: [],
  files: [
    %{path: "lib/les_components_web/components/callout.ex", type: :elixir, source: :project}
  ],
  previews: [
    %{live_view: "LesComponentsWeb.Docs.Components.CalloutLive"}
  ],
  tags: ["feedback", "ui"],
  license: "MIT"
}
