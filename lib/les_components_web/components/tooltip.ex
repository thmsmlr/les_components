defmodule LesComponentsWeb.Components.Tooltip do
  use Phoenix.Component

  @doc """
  Renders a tooltip element using the native HTML popover API with position-area positioning.

  This component provides hover-triggered tooltips using the popover API for proper layering
  and focus management, combined with position-area for automatic positioning relative to the trigger.

  ## Features
  - Auto-generated stable IDs (no need to provide IDs manually)
  - Native HTML popover API for proper layering and focus management
  - Automatic positioning using CSS position-area
  - Hover and focus trigger support
  - Support for both simple text and rich content
  - Arrow elements that inherit tooltip colors
  - Smooth animations with CSS transitions
  - Co-located JavaScript hook for interaction management

  ## Examples

      # Basic tooltip with text content
      <.tooltip value="Share this item">
        <.button variant="ghost">
          Share
        </.button>
      </.tooltip>

      # Rich content tooltip using slot
      <.tooltip>
        <.button variant="ghost">Tooltip</.button>
        <:content>
          <h4 class="font-semibold">Setup integration</h4>
          <p>Connect your account to a third-party service.</p>
        </:content>
      </.tooltip>

  """
  attr(:value, :string, default: "", doc: "Simple text content for the tooltip")
  attr(:placement, :string, default: "top", values: ~w(top left right bottom))
  attr(:delay, :integer, default: 200, doc: "Delay in milliseconds before showing tooltip")
  attr(:class, :string, default: "", doc: "Additional CSS classes for tooltip content")
  attr(:id, :string, default: "", doc: "Optional ID for the hook container")

  slot(:inner_block,
    required: true,
    doc: "Trigger element (usually a button or interactive element)"
  )

  slot(:content, doc: "Rich content for the tooltip (alternative to value attribute)")

  def tooltip(assigns) do
    # Generate container ID for the hook
    container_id =
      if assigns.id != "", do: assigns.id, else: "tooltip-#{System.unique_integer()}"

    # Determine if we're using simple text or rich content
    has_content_slot = assigns.content != []

    assigns = assign(assigns, :container_id, container_id)
    assigns = assign(assigns, :has_content_slot, has_content_slot)

    ~H"""
    <div id={@container_id} phx-hook=".TooltipHook" data-placement={@placement} data-delay={@delay}>
      <div data-trigger>
        {render_slot(@inner_block)}
      </div>

      <div
        data-tooltip
        popover="manual"
        role="tooltip"
        class={tooltip_classes(@placement, @class)}
        style={"position-area: #{case @placement do
          "left" -> "center left"
          "right" -> "center right"
          x -> x
        end};"}
        aria-hidden="true"
      >
        <%= if @has_content_slot do %>
          {render_slot(@content)}
        <% else %>
          {@value}
        <% end %>
        <div class={arrow_classes(@placement)}></div>
      </div>
    </div>

    <script :type={Phoenix.LiveView.ColocatedHook} name=".TooltipHook">
      export default {
        mounted() {
          this.setupTooltip()
        },

        updated() {
          this.setupTooltip()
        },

        setupTooltip() {
          const triggerContainer = this.el.querySelector('[data-trigger]')
          const tooltip = this.el.querySelector('[data-tooltip]')

          if (!triggerContainer || !tooltip) return

          // Find the actual trigger element
          const trigger = triggerContainer.querySelector('button, [role="button"], a, [tabindex]') || triggerContainer.firstElementChild

          if (!trigger) return

          const delay = parseInt(this.el.dataset.delay) || 200
          let showTimeout, hideTimeout

          // Generate tooltip ID if not set
          if (!tooltip.id) {
            tooltip.id = `tooltip-${this.el.id}-${Date.now()}`
          }

          // Set up accessibility
          trigger.setAttribute('aria-describedby', tooltip.id)

          const showTooltip = () => {
            clearTimeout(hideTimeout)
            showTimeout = setTimeout(() => {
              // Set up CSS anchor positioning
              const anchorName = `--anchor-${tooltip.id}`
              trigger.style.anchorName = anchorName
              tooltip.style.positionAnchor = anchorName

              tooltip.showPopover()
              tooltip.setAttribute('aria-hidden', 'false')
            }, delay)
          }

          const hideTooltip = () => {
            clearTimeout(showTimeout)
            hideTimeout = setTimeout(() => {
              if (tooltip.matches(':popover-open')) {
                tooltip.hidePopover()
              }
              tooltip.setAttribute('aria-hidden', 'true')
            }, 100)
          }

          // Add event listeners for hover
          trigger.addEventListener('mouseenter', showTooltip)
          trigger.addEventListener('mouseleave', hideTooltip)
          tooltip.addEventListener('mouseenter', () => clearTimeout(hideTimeout))
          tooltip.addEventListener('mouseleave', hideTooltip)

          // Add event listeners for focus
          trigger.addEventListener('focus', showTooltip)
          trigger.addEventListener('blur', hideTooltip)

          // Store cleanup function
          this._cleanup = () => {
            trigger.removeEventListener('mouseenter', showTooltip)
            trigger.removeEventListener('mouseleave', hideTooltip)
            trigger.removeEventListener('focus', showTooltip)
            trigger.removeEventListener('blur', hideTooltip)
            tooltip.removeEventListener('mouseenter', () => clearTimeout(hideTimeout))
            tooltip.removeEventListener('mouseleave', hideTooltip)
            clearTimeout(showTimeout)
            clearTimeout(hideTimeout)
          }
        },

        destroyed() {
          if (this._cleanup) {
            this._cleanup()
          }
        }
      }
    </script>
    """
  end

  # Base tooltip classes using popover API and position-area
  defp tooltip_classes(_placement, custom_class) do
    base_classes = [
      # Base styling
      "px-3 py-2 m-2 text-xs font-medium text-white bg-gray-900 border border-gray-200 rounded-md shadow-lg",
      "pointer-events-auto select-none",
      # Dark mode
      "dark:border-gray-700 dark:bg-gray-800",
      # Popover animations using native CSS features
      "opacity-0 scale-95",
      "transition-all [transition-behavior:allow-discrete] duration-200",
      "[&:is([open],:popover-open)]:opacity-100",
      "[&:is([open],:popover-open)]:scale-100",
      "[@starting-style]:[&:is([open],:popover-open)]:opacity-0",
      "[@starting-style]:[&:is([open],:popover-open)]:scale-95",
      "overflow-visible",
      # Ensure proper layering
      "z-50"
    ]

    [base_classes, custom_class]
    |> List.flatten()
    |> Enum.reject(&is_nil/1)
  end

  # Arrow classes for different placements - inherits bg color from parent
  defp arrow_classes(placement) do
    base_classes = [
      "absolute w-2 h-2 bg-inherit border-inherit rotate-45"
    ]

    placement_classes =
      case placement do
        "top left" -> "bottom-[-4px] right-[-4px] border-t-0 border-r-0 rotate-[65deg]"
        "top" -> "bottom-[-4px] left-1/2 transform -translate-x-1/2 border-t-0 border-l-0"
        "top right" -> "bottom-[-4px] left-2 border-t-0 border-l-0"
        "left" -> "right-[-4px] top-1/2 transform -translate-y-1/2 border-l-0 border-b-0"
        "right" -> "left-[-4px] top-1/2 transform -translate-y-1/2 border-r-0 border-t-0"
        "center left" -> "right-[-4px] top-1/2 transform -translate-y-1/2 border-l-0 border-b-0"
        "center right" -> "left-[-4px] top-1/2 transform -translate-y-1/2 border-r-0 border-t-0"
        "bottom left" -> "top-[-4px] right-2 border-b-0 border-r-0"
        "bottom" -> "top-[-4px] left-1/2 transform -translate-x-1/2 border-b-0 border-r-0"
        "bottom right" -> "top-[-4px] left-2 border-b-0 border-l-0"
        _ -> ""
      end

    [base_classes, placement_classes]
    |> List.flatten()
    |> Enum.reject(&is_nil/1)
  end
end
