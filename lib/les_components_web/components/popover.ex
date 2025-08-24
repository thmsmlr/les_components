defmodule LesComponentsWeb.Components.Popover do
  use Phoenix.Component

  @doc """
  Renders a popover element using the native HTML popover API with shadcn/ui styling.

  This component renders just the popover element itself. To trigger it, use any element
  with a `popovertarget` attribute pointing to the popover's ID.

  ## Features
  - Native HTML popover API for automatic positioning and focus management
  - Multiple placement options using modern CSS position-area (top, right, bottom, left)
  - Optional arrow indicators
  - Automatic light dismissal (clicking outside closes the popover)
  - Full keyboard navigation support
  - Proper accessibility attributes
  - Smooth animations with @starting-style and :popover-open

  ## Examples

      # Basic popover with button trigger
      <.button popovertarget="my-popover">Click me</.button>
      <.popover id="my-popover">
        <p class="text-sm">This is a basic popover content.</p>
      </.popover>

      # Popover with arrow and custom placement
      <.button popovertarget="top-popover">Top Popover</.button>
      <.popover id="top-popover" placement="top" arrow>
        <div class="space-y-2">
          <h3 class="font-semibold">Popover Title</h3>
          <p class="text-sm text-gray-600">Content with an arrow indicator.</p>
        </div>
      </.popover>

      # Popover with custom styling and close button
      <.button variant="secondary" popovertarget="styled-popover">Custom Styled</.button>
      <.popover id="styled-popover" class="w-80">
        <div class="space-y-3">
          <h3 class="text-lg font-semibold">Custom Content</h3>
          <p class="text-sm text-gray-600">
            This popover has custom width and styling.
          </p>
          <div class="flex gap-2">
            <.button size="sm">Action</.button>
            <.button size="sm" variant="outline" popovertarget="styled-popover">Close</.button>
          </div>
        </div>
      </.popover>

  """
  attr :id, :string, required: true, doc: "Unique identifier for the popover"
  attr :placement, :string, default: "bottom", values: ~w(top right bottom left)
  attr :arrow, :boolean, default: false, doc: "Show arrow indicator"
  attr :class, :string, default: "", doc: "Additional CSS classes for the popover"

  attr :rest, :global, doc: "Additional HTML attributes for the popover element"

  slot :inner_block, required: true, doc: "Popover content"

  def popover(assigns) do
    ~H"""
    <div
      id={@id}
      popover="auto"
      class={popover_classes(@placement, @arrow, @class)}
      style={"position-area: #{@placement};"}
      {@rest}
    >
      <%= if @arrow do %>
        <div class={arrow_classes(@placement)}></div>
      <% end %>
      <div class={content_classes(@arrow)}>
        {render_slot(@inner_block)}
      </div>
    </div>
    """
  end

  # Base popover classes following shadcn/ui design system
  defp popover_classes(placement, arrow, custom_class) do
    base_classes = [
      # Base styling
      "border border-gray-200 bg-white rounded-md shadow-lg",
      "p-4 text-sm text-gray-950",
      "outline-none",
      # Dark mode
      "dark:border-gray-800 dark:bg-gray-950 dark:text-gray-50",
      # Modern popover animations using native CSS features
      "opacity-0",
      "scale-95",
      "transition-all [transition-behavior:allow-discrete] duration-200",
      "[&:is([open],:popover-open)]:opacity-100",
      "[&:is([open],:popover-open)]:scale-100",
      "[@starting-style]:[&:is([open],:popover-open)]:opacity-0",
      "[@starting-style]:[&:is([open],:popover-open)]:scale-95",
      # Ensure proper layering
      "z-50"
    ]

    # Add position-area for placement instead of margins

    [base_classes, custom_class]
    |> List.flatten()
    |> Enum.reject(&is_nil/1)
  end

  # Arrow positioning and styling
  defp arrow_classes(placement) do
    base_arrow_classes = [
      "absolute w-3 h-3 bg-white border-gray-200",
      "dark:bg-gray-950 dark:border-gray-800",
      "rotate-45"
    ]

    [base_arrow_classes]
  end

  # Content wrapper classes when arrow is present
  defp content_classes(arrow) do
    if arrow, do: "relative z-10", else: ""
  end

  @doc """
  Renders a simple tooltip using the popover component.

  This is a convenience component for simple text tooltips.

  ## Examples

      <.tooltip text="This is a tooltip">
        <.button variant="outline">Hover me</.button>
      </.tooltip>

      <.tooltip text="Tooltip on the right" placement="right">
        <span class="underline cursor-help">Hover for info</span>
      </.tooltip>

  """
  attr :text, :string, required: true, doc: "Tooltip text content"
  attr :placement, :string, default: "top", values: ~w(top right bottom left)
  attr :id, :string, default: nil, doc: "Optional custom ID, auto-generated if not provided"

  slot :inner_block, required: true, doc: "Element that triggers the tooltip"

  def tooltip(assigns) do
    id = assigns[:id] || "tooltip-#{:rand.uniform(100_000)}"
    assigns = Map.put(assigns, :id, id)

    ~H"""
    <.popover id={@id} placement={@placement} arrow class="max-w-xs">
      <p class="text-sm">{@text}</p>
    </.popover>
    """
  end
end
