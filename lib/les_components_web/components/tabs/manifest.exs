%{
  name: "tabs",
  label: "Tabs",
  module: "LesComponentsWeb.Components.Tabs",
  version: "0.1.0",
  description: "Accessible tab interface with keyboard navigation and separate panel slots.",
  dependencies: [],
  files: [
    %{path: "lib/les_components_web/components/tabs.ex", type: :elixir, source: :project}
  ],
  previews: [
    %{live_view: "LesComponentsWeb.Docs.Components.TabsLive"}
  ],
  tags: ["navigation", "ui"],
  license: "MIT"
}
