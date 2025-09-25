%{
  name: "button",
  label: "Button",
  module: "LesComponentsWeb.Components.Button",
  version: "0.1.0",
  description: "Semantic button with variants, sizes, icon slots, and rich loading states.",
  dependencies: [],
  files: [
    %{path: "lib/les_components_web/components/button.ex", type: :elixir, source: :project}
  ],
  previews: [
    %{live_view: "LesComponentsWeb.Docs.Components.ButtonLive"}
  ],
  tags: ["action", "ui"],
  license: "MIT"
}
