%{
  name: "dropdown",
  label: "Dropdown",
  module: "LesComponentsWeb.Components.Dropdown",
  version: "0.1.0",
  description:
    "Popover-powered dropdown menu with auto-generated IDs, keyboard support, and co-located hooks.",
  dependencies: [],
  files: [
    %{path: "lib/les_components_web/components/dropdown.ex", type: :elixir, source: :project}
  ],
  previews: [
    %{live_view: "LesComponentsWeb.Docs.Components.DropdownLive"}
  ],
  tags: ["navigation", "ui"],
  license: "MIT"
}
