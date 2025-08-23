defmodule LesComponentsWeb.Components.Card do
  use Phoenix.Component

  @doc """
  Renders a card component with shadcn/ui styling using slots.

  Cards are surfaces that display content and actions on a single topic. They should
  be easy to scan for relevant and actionable information. Elements, like text and
  images, should be placed on them in a way that clearly indicates hierarchy.

  ## Examples

      # Basic card with title, description and content
      <.card>
        <:title>Card Title</:title>
        <:description>This is a description of the card.</:description>
        <:content>
          <p>Card content goes here.</p>
        </:content>
      </.card>

      # Card with footer
      <.card>
        <:title>Settings</:title>
        <:description>Manage your account preferences.</:description>
        <:content>
          <p>Your settings content here.</p>
        </:content>
        <:footer>
          <.button>Save Changes</.button>
          <.button variant="outline">Cancel</.button>
        </:footer>
      </.card>

      # Card with custom header styling
      <.card header_class="pb-2">
        <:title class="text-lg">Custom Title</:title>
        <:description class="text-xs">Small description</:description>
        <:content class="pt-0">
          <p>Custom content styling</p>
        </:content>
      </.card>

      # Clickable card
      <.card class="cursor-pointer hover:shadow-lg transition-shadow" phx-click="card_clicked">
        <:content>
          <p>Click me!</p>
        </:content>
      </.card>

      # Card with only content (no header/footer)
      <.card>
        <:content class="p-6">
          <p>Simple card with just content</p>
        </:content>
      </.card>

  """
  attr :class, :string, default: ""
  attr :header_class, :string, default: "", doc: "Additional CSS classes for header section"
  attr :rest, :global, doc: "Additional HTML attributes"

  slot :title, doc: "Card title" do
    attr :class, :string, doc: "Additional CSS classes for title"
  end

  slot :description, doc: "Card description" do
    attr :class, :string, doc: "Additional CSS classes for description"
  end

  slot :content, required: true, doc: "Main card content" do
    attr :class, :string, doc: "Additional CSS classes for content"
  end

  slot :footer, doc: "Card footer section" do
    attr :class, :string, doc: "Additional CSS classes for footer"
  end

  def card(assigns) do
    has_header = length(assigns.title) > 0 or length(assigns.description) > 0
    assigns = assign(assigns, :has_header, has_header)

    ~H"""
    <div
      class={[
        "rounded-lg border border-gray-200 bg-white shadow-sm",
        @class
      ]}
      {@rest}
    >
      <%= if @has_header do %>
        <div class={["flex flex-col space-y-1.5 p-6", @header_class]}>
          <%= for title <- @title do %>
            <h3 class={["font-semibold leading-none tracking-tight", Map.get(title, :class, "")]}>
              {render_slot(title)}
            </h3>
          <% end %>
          <%= for description <- @description do %>
            <p class={["text-sm text-gray-500", Map.get(description, :class, "")]}>
              {render_slot(description)}
            </p>
          <% end %>
        </div>
      <% end %>

      <%= for content <- @content do %>
        <div class={[
          if(@has_header, do: "p-6 pt-0", else: "p-6"),
          Map.get(content, :class, "")
        ]}>
          {render_slot(content)}
        </div>
      <% end %>

      <%= for footer <- @footer do %>
        <div class={["flex items-center p-6 pt-0", Map.get(footer, :class, "")]}>
          {render_slot(footer)}
        </div>
      <% end %>
    </div>
    """
  end
end
