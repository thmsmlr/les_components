defmodule LesComponentsWeb.Components.Popover do
  use Phoenix.Component

  @doc """
  Renders a popover element using the native HTML popover API with automatic ID management.

  This component eliminates the need for manual ID management by using a co-located
  JavaScript hook to automatically generate IDs and connect triggers to content.

  ## Features
  - Auto-generated stable IDs (no need to provide IDs manually)
  - Native HTML popover API for automatic positioning and focus management
  - Automatic trigger-content connection via JavaScript hook
  - Multiple placement options using modern CSS position-area
  - Automatic light dismissal (clicking outside closes the popover)
  - Full keyboard navigation support
  - Proper accessibility attributes
  - Smooth animations with @starting-style and :popover-open

  ## Examples

      # Basic popover with button trigger
      <.popover>
        <.button>Click me</.button>
        <:content>
          <p class="text-sm">This is a basic popover content.</p>
        </:content>
      </.popover>

      # Share popover example
      <.popover>
        <.button variant="ghost">
          <.icon name="hero-share" class="icon" /> Share
        </.button>
        <:content>
          <h1 class="text-base text-zinc-700 dark:text-zinc-300 font-semibold mb-1">Share your project</h1>
          <p class="text-sm text-zinc-500 dark:text-zinc-400 mb-4">You've created a new project. Share it with your team.</p>
          <.input name="link" readonly value="https://fluxonui.com" label="Project link">
            <:outer_suffix>
              <.button><.icon name="hero-clipboard-document-list" class="icon" />Copy</.button>
            </:outer_suffix>
          </.input>
        </:content>
      </.popover>

  """
  attr :placement, :string, default: "bottom"
  attr :class, :string, default: "", doc: "Additional CSS classes for popover content"
  attr :id, :string, default: "", doc: "Optional ID for the hook container"

  slot :inner_block, required: true, doc: "Trigger element (usually a button)"
  slot :content, required: true, doc: "Popover content"

  def popover(assigns) do
    # Generate container ID for the hook
    container_id =
      if assigns.id != "", do: assigns.id, else: "popover-#{System.unique_integer()}"

    assigns = assign(assigns, :container_id, container_id)

    ~H"""
    <div id={@container_id} phx-hook=".PopoverHook" data-placement={@placement}>
      <div data-trigger>
        {render_slot(@inner_block)}
      </div>

      <div
        data-content
        popover="auto"
        class={popover_classes(@placement, @class)}
        style={popover_style(@placement)}
      >
        {render_slot(@content)}
      </div>
    </div>

    <script :type={Phoenix.LiveView.ColocatedHook} name=".PopoverHook">
      export default {
        mounted() {
          this.setupPopover()
        },

        updated() {
          this.setupPopover()
        },

        setupPopover() {
          const triggerContainer = this.el.querySelector('[data-trigger]')
          const content = this.el.querySelector('[data-content]')

          if (!triggerContainer || !content) return

          // Generate popover ID if not set
          if (!content.id) {
            content.id = `popover-${this.el.id}-${Date.now()}`
          }

          // Find the actual trigger element
          const trigger = triggerContainer.querySelector('button, [role="button"], a, [tabindex]') || triggerContainer.firstElementChild

          if (trigger && !trigger.hasAttribute('popovertarget')) {
            trigger.setAttribute('popovertarget', content.id)
            console.log(`PopoverHook: Connected trigger to popover "${content.id}"`)
          }
        },

        destroyed() {
          // Cleanup handled by browser
        }
      }
    </script>
    """
  end

  # Base popover classes following shadcn/ui design system
  defp popover_classes(_placement, custom_class) do
    base_classes = [
      # Base styling
      "border border-gray-200 bg-white rounded-md shadow-lg",
      "p-4 text-sm text-gray-950 m-1",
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

    [base_classes, custom_class]
    |> List.flatten()
    |> Enum.reject(&is_nil/1)
  end

  defp popover_style(placement) do
    [
      "margin: 0",
      "inset: auto",
      "position-area: #{placement}",
      "position-try: flip-block, flip-inline"
    ]
    |> Enum.join("; ")
    |> Kernel.<>(";")
  end
end
