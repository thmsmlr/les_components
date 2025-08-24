defmodule LesComponentsWeb.Components.Popover do
  use Phoenix.Component

  @doc """
  Renders a popover element using the native HTML popover API with shadcn/ui styling.

  This component renders just the popover element itself. To trigger it, use any element
  with a `popovertarget` attribute pointing to the popover's ID.

  ## Features
  - Native HTML popover API for automatic positioning and focus management
  - Multiple placement options using modern CSS position-area (top, right, bottom, left)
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

      # Popover with custom placement
      <.button popovertarget="top-popover">Top Popover</.button>
      <.popover id="top-popover" placement="top">
        <div class="space-y-2">
          <h3 class="font-semibold">Popover Title</h3>
          <p class="text-sm text-gray-600">Popover with top placement.</p>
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

  attr :class, :string, default: "", doc: "Additional CSS classes for the popover"

  attr :rest, :global, doc: "Additional HTML attributes for the popover element"

  slot :inner_block, required: true, doc: "Popover content"

  def popover(assigns) do
    ~H"""
    <div
      id={@id}
      popover="auto"
      class={popover_classes(@placement, @class)}
      style={"position-area: #{@placement};"}
      {@rest}
    >
      {render_slot(@inner_block)}
    </div>
    """
  end

  # Base popover classes following shadcn/ui design system
  defp popover_classes(_placement, custom_class) do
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


end
