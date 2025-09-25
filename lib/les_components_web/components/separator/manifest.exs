%{
  name: "separator",
  label: "Separator",
  module: "LesComponentsWeb.Components.Separator",
  version: "0.1.0",
  description:
    "Stylized separators for dividing sections with optional labels and orientation control.",
  dependencies: [],
  files: [
    %{path: "lib/les_components_web/components/separator.ex", type: :elixir, source: :project}
  ],
  previews: [
    %{live_view: "LesComponentsWeb.Docs.Components.SeparatorLive"}
  ],
  tags: ["layout", "ui"],
  license: "MIT"
}
