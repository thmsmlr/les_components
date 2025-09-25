%{
  name: "breadcrumb",
  label: "Breadcrumb",
  module: "LesComponentsWeb.Components.Breadcrumb",
  version: "0.1.0",
  description:
    "Hierarchical breadcrumb navigation with customizable separators and structured data.",
  dependencies: [],
  files: [
    %{path: "lib/les_components_web/components/breadcrumb.ex", type: :elixir, source: :project}
  ],
  previews: [
    %{live_view: "LesComponentsWeb.Docs.Components.BreadcrumbLive"}
  ],
  tags: ["navigation", "ui"],
  license: "MIT"
}
