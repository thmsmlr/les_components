%{
  name: "sheet",
  label: "Sheet",
  module: "LesComponentsWeb.Components.Sheet",
  version: "0.1.0",
  description: "Responsive slide-over sheet with placements, backdrop controls, and JS helpers.",
  dependencies: [],
  files: [
    %{path: "lib/les_components_web/components/sheet.ex", type: :elixir, source: :project}
  ],
  previews: [
    %{live_view: "LesComponentsWeb.Docs.Components.SheetLive"}
  ],
  tags: ["overlay", "ui"],
  license: "MIT"
}
