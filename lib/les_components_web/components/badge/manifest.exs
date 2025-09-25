%{
  name: "badge",
  label: "Badge",
  module: "LesComponentsWeb.Components.Badge",
  version: "0.1.0",
  description:
    "Configurable badge for statuses and tags with variants, dots, and removable actions.",
  dependencies: [],
  files: [
    %{path: "lib/les_components_web/components/badge.ex", type: :elixir, source: :project}
  ],
  previews: [
    %{live_view: "LesComponentsWeb.Docs.Components.BadgeLive"}
  ],
  tags: ["status", "ui"],
  license: "MIT"
}
