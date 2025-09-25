%{
  name: "modal",
  label: "Modal",
  module: "LesComponentsWeb.Components.Modal",
  version: "0.1.0",
  description:
    "Animated modal dialog with overlay controls, accessibility, and slot-based layout.",
  dependencies: [],
  files: [
    %{path: "lib/les_components_web/components/modal.ex", type: :elixir, source: :project}
  ],
  previews: [
    %{live_view: "LesComponentsWeb.Docs.Components.ModalLive"}
  ],
  tags: ["overlay", "ui"],
  license: "MIT"
}
