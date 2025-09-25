%{
  name: "popover",
  label: "Popover",
  module: "LesComponentsWeb.Components.Popover",
  version: "0.1.0",
  description:
    "Native popover wrapper with automatic trigger wiring, placement options, and smooth animations.",
  dependencies: [],
  files: [
    %{path: "lib/les_components_web/components/popover.ex", type: :elixir, source: :project}
  ],
  previews: [
    %{live_view: "LesComponentsWeb.Docs.Components.PopoverLive"}
  ],
  tags: ["overlay", "ui"],
  license: "MIT"
}
