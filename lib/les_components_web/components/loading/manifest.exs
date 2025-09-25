%{
  name: "loading",
  label: "Loading",
  module: "LesComponentsWeb.Components.Loading",
  version: "0.1.0",
  description:
    "Collection of loading indicators with spinner and animated dot variants across sizes.",
  dependencies: [],
  files: [
    %{path: "lib/les_components_web/components/loading.ex", type: :elixir, source: :project}
  ],
  previews: [
    %{live_view: "LesComponentsWeb.Docs.Components.LoadingLive"}
  ],
  tags: ["feedback", "ui"],
  license: "MIT"
}
