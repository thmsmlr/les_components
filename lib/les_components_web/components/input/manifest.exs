%{
  name: "input",
  label: "Input",
  module: "LesComponentsWeb.Components.Input",
  version: "0.1.0",
  description:
    "Flux-style input field with prefix and suffix slots, validation, and Phoenix form integration.",
  dependencies: [],
  files: [
    %{path: "lib/les_components_web/components/input.ex", type: :elixir, source: :project}
  ],
  previews: [
    %{live_view: "LesComponentsWeb.Docs.Components.InputLive"}
  ],
  tags: ["form", "ui"],
  license: "MIT"
}
