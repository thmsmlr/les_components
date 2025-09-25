%{
  name: "avatar",
  label: "Avatar",
  module: "LesComponentsWeb.Components.Avatar",
  version: "0.1.0",
  description: "Flexible avatar with image, initials, status, and notification support.",
  dependencies: [],
  files: [
    %{path: "lib/les_components_web/components/avatar.ex", type: :elixir, source: :project}
  ],
  previews: [
    %{live_view: "LesComponentsWeb.Docs.Components.AvatarLive"}
  ],
  tags: ["media", "profile", "ui"],
  license: "MIT"
}
