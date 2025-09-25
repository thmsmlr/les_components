%{
  name: "accordion",
  label: "Accordion",
  module: "LesComponentsWeb.Components.Accordion",
  version: "0.1.0",
  description:
    "Accessible accordion built with native details/summary elements and shadcn/ui styling.",
  dependencies: [],
  files: [
    %{path: "lib/les_components_web/components/accordion.ex", type: :elixir, source: :project}
  ],
  previews: [
    %{live_view: "LesComponentsWeb.Docs.Components.AccordionLive"}
  ],
  tags: ["layout", "ui"],
  license: "MIT"
}
