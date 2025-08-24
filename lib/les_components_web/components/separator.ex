defmodule LesComponentsWeb.Components.Separator do
  use Phoenix.Component

  @doc """
  Renders a separator component for dividing content sections.

  This component provides flexible separators with horizontal and vertical orientations,
  optional centered text labels, and customizable styling. Perfect for dividing sections,
  creating visual breaks, or adding labels between content areas.

  ## Features
  - Horizontal (default) and vertical orientations
  - Optional centered text labels
  - Customizable styling with CSS classes
  - Responsive design support
  - Accessible by default

  ## Examples

      # Basic horizontal separator
      <.separator />

      # Horizontal separator with centered text
      <.separator text="or" />

      # Vertical separator (use within flex containers)
      <div class="flex h-8 items-center gap-4">
        <span>Left</span>
        <.separator vertical />
        <span>Right</span>
      </div>

      # Vertical separator with custom height
      <div class="flex items-center gap-4">
        <span>A</span>
        <.separator vertical class="my-2" />
        <span>B</span>
      </div>

      # Custom spacing for horizontal separator
      <.separator class="my-8" />

      # Full-height vertical separator
      <div class="flex items-stretch gap-4 h-16">
        <span class="self-center">Item 1</span>
        <.separator vertical class="mx-4 h-full" />
        <span class="self-center">Item 2</span>
      </div>

  """
  attr :text, :string,
    default: nil,
    doc: "Optional centered text label for horizontal separators"

  attr :vertical, :boolean,
    default: false,
    doc: "Create a vertical separator instead of horizontal"

  attr :class, :string,
    default: "",
    doc: "Additional CSS classes"

  attr :rest, :global, doc: "Additional HTML attributes"

  def separator(assigns) do
    ~H"""
    <%= if @vertical do %>
      <div class={vertical_classes(@class)} {@rest} role="separator" aria-orientation="vertical">
      </div>
    <% else %>
      <%= if @text do %>
        <div
          class={horizontal_with_text_container_classes(@class)}
          {@rest}
          role="separator"
          aria-orientation="horizontal"
        >
          <div class={horizontal_line_classes()}></div>
          <div class={text_classes()}>
            {@text}
          </div>
          <div class={horizontal_line_classes()}></div>
        </div>
      <% else %>
        <div class={horizontal_classes(@class)} {@rest} role="separator" aria-orientation="horizontal">
        </div>
      <% end %>
    <% end %>
    """
  end

  # Vertical separator styling
  defp vertical_classes(custom_class) do
    base_classes = "w-px bg-gray-200 self-stretch"

    [base_classes, custom_class]
    |> Enum.reject(&(&1 == ""))
    |> Enum.join(" ")
  end

  # Horizontal separator styling
  defp horizontal_classes(custom_class) do
    base_classes = "h-px bg-gray-200"

    [base_classes, custom_class]
    |> Enum.reject(&(&1 == ""))
    |> Enum.join(" ")
  end

  # Container for horizontal separator with text
  defp horizontal_with_text_container_classes(custom_class) do
    base_classes = "relative flex items-center"

    [base_classes, custom_class]
    |> Enum.reject(&(&1 == ""))
    |> Enum.join(" ")
  end

  # Line styling for text separators
  defp horizontal_line_classes do
    "flex-1 h-px bg-gray-200"
  end

  # Text label styling
  defp text_classes do
    "px-3 text-sm font-medium text-gray-500 bg-white"
  end
end
