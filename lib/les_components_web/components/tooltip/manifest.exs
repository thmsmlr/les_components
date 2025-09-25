%{
  name: "tooltip",
  label: "Tooltip",
  module: "LesComponentsWeb.Components.Tooltip",
  version: "0.1.0",
  description:
    "Popover-based tooltip with hover/focus triggers, arrow styling, and co-located hook.",
  dependencies: [],
  files: [
    %{path: "lib/les_components_web/components/tooltip.ex", type: :elixir, source: :project}
  ],
  previews: [
    %{live_view: "LesComponentsWeb.Docs.Components.TooltipLive"}
  ],
  tags: ["overlay", "ui"],
  license: "MIT"
}
