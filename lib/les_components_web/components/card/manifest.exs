%{
  name: "card",
  label: "Card",
  module: "LesComponentsWeb.Components.Card",
  version: "0.1.0",
  description: "Composable card surface with title, description, media, and footer slots.",
  dependencies: [],
  files: [
    %{path: "lib/les_components_web/components/card.ex", type: :elixir, source: :project}
  ],
  previews: [
    %{live_view: "LesComponentsWeb.Docs.Components.CardLive"}
  ],
  tags: ["layout", "ui"],
  license: "MIT"
}
