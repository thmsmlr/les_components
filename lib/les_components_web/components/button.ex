defmodule LesComponentsWeb.Components.Button do
  use Phoenix.Component

  # Import the icon component from core components
  import LesComponentsWeb.CoreComponents, only: [icon: 1]

  @doc """
  Renders a button component with shadcn/ui styling and LiveView integration.

  This component provides a flexible button interface with multiple variants, sizes,
  and states. It supports both regular buttons and link buttons with proper
  accessibility and interaction patterns.

  ## Variants
  - `:default` - Primary button with solid background
  - `:destructive` - Danger/delete actions with red styling
  - `:outline` - Outlined button with transparent background
  - `:secondary` - Secondary button with muted styling
  - `:ghost` - Minimal button with no background
  - `:link` - Text-only button that looks like a link

  ## Sizes
  - `:sm` - Small button for compact spaces
  - `:default` - Standard size for most use cases
  - `:lg` - Large button for prominent actions
  - `:icon` - Square button optimized for icons

  ## Examples

      # Basic button
      <.button>Click me</.button>

      # Destructive action
      <.button variant="destructive" phx-click="delete_item">
        Delete
      </.button>

      # Outline button with custom styling
      <.button variant="outline" size="lg" class="w-full">
        Large outline button
      </.button>

      # Button as link
      <.button variant="link" href="/profile">
        Go to profile
      </.button>

      # Disabled button
      <.button disabled>
        Can't click
      </.button>

      # Manual loading state with circle spinner
      <.button loading={true} loading_text="Saving...">Save Changes</.button>

      # Easy phx-click-loading with circle spinner (auto-generates the UI)
      <.button loading="phx-click-loading" phx-click="save">Save Changes</.button>

      # Advanced phx-click-loading with custom loading text
      <.button loading="phx-click-loading" loading_text="Saving..." phx-click="save">
        Save Changes
      </.button>

      # Icon-only button
      <.button variant="ghost" size="icon" aria-label="Settings">
        <.icon name="hero-cog-6-tooth" class="h-4 w-4" />
      </.button>

  """
  attr :variant, :string,
    default: "default",
    values: ~w(default destructive outline secondary ghost link)

  attr :size, :string, default: "default", values: ~w(default sm xs)

  attr :icon, :string, default: nil, doc: "Icon name (hero-* format) to display in the button"

  attr :disabled, :boolean, default: false

  attr :loading, :any,
    default: nil,
    doc:
      "Loading state: true/false (controlled), nil (disabled), or \"phx-click-loading\" (automatic)"

  attr :loading_text, :string, default: nil, doc: "Text to show when in loading state"

  # Link attributes
  attr :href, :string, default: nil, doc: "Makes the button render as a link"
  attr :navigate, :string, default: nil, doc: "LiveView navigate link"
  attr :patch, :string, default: nil, doc: "LiveView patch link"

  # Styling
  attr :class, :string, default: "", doc: "Additional CSS classes"

  # Accessibility
  attr :aria_label, :string, default: nil, doc: "Accessible label for screen readers"

  attr :rest, :global,
    include:
      ~w(id form name value type phx-click phx-change phx-submit phx-focus-out phx-blur phx-window-keydown phx-key phx-target phx-hook data-text data-success-text data-error-text),
    doc: "Additional HTML attributes"

  slot :inner_block, required: false, doc: "Button content"

  def button(assigns) do
    # Determine if this should be a link or button
    is_link = assigns.href || assigns.navigate || assigns.patch

    # Handle different loading states
    is_loading = assigns.loading == true
    is_phx_loading = assigns.loading == "phx-click-loading"
    disabled = assigns.disabled || is_loading

    # Check if this is an icon-only button (has icon but no inner block content)
    has_inner_content = assigns.inner_block && !Enum.empty?(assigns.inner_block)
    icon_only = (!!assigns.icon && !has_inner_content) || assigns.size == "icon"

    assigns =
      assign(assigns,
        is_link: is_link,
        disabled: disabled,
        is_loading: is_loading,
        is_phx_loading: is_phx_loading,
        icon_only: icon_only
      )

    ~H"""
    <%= if @is_link do %>
      <.link
        href={@href}
        navigate={@navigate}
        patch={@patch}
        class={
          button_classes(@variant, @size, @disabled, @is_loading, @is_phx_loading, @class, @icon_only)
        }
        aria-label={@aria_label}
        {@rest}
      >
        <%= if @is_loading do %>
          <svg class="animate-spin -ml-1 mr-2 h-4 w-4" fill="none" viewBox="0 0 24 24">
            <circle class="opacity-50" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4">
            </circle>
            <path
              class="opacity-75"
              fill="currentColor"
              d="M4 12a8 8 0 818-8V0C5.373 0 0 5.373 0 12h4z"
            >
            </path>
          </svg>
          {if @loading_text, do: @loading_text, else: render_slot(@inner_block)}
        <% else %>
          <%= if @is_phx_loading do %>
            <span class="phx-click-loading:hidden">{render_slot(@inner_block)}</span>
            <span class="hidden phx-click-loading:inline-flex phx-click-loading:items-center">
              <svg class="animate-spin -ml-1 mr-2 h-4 w-4" fill="none" viewBox="0 0 24 24">
                <circle
                  class="opacity-25"
                  cx="12"
                  cy="12"
                  r="10"
                  stroke="currentColor"
                  stroke-width="4"
                >
                </circle>
                <path
                  class="opacity-75"
                  fill="currentColor"
                  d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4z"
                >
                </path>
              </svg>
              {if @loading_text, do: @loading_text, else: "Loading..."}
            </span>
          <% else %>
            <%= if @icon_only do %>
              <%= if @icon do %>
                <.icon name={@icon} class="h-4 w-4" />
              <% end %>
            <% else %>
              <%= if @icon do %>
                <.icon name={@icon} class="h-4 w-4" />
              <% end %>
              {render_slot(@inner_block)}
            <% end %>
          <% end %>
        <% end %>
      </.link>
    <% else %>
      <button
        type={if assigns[:type], do: assigns[:type], else: "button"}
        disabled={@disabled}
        class={
          button_classes(@variant, @size, @disabled, @is_loading, @is_phx_loading, @class, @icon_only)
        }
        aria-label={@aria_label}
        {@rest}
      >
        <%= if @is_loading do %>
          <svg class="animate-spin -ml-1 mr-2 h-4 w-4" fill="none" viewBox="0 0 24 24">
            <circle
              class="opacity-25"
              cx="12"
              cy="12"
              r="10"
              stroke="currentColor"
              stroke-width="4"
            >
            </circle>
            <path
              class="opacity-75"
              fill="currentColor"
              d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4z"
            >
            </path>
          </svg>
          {if @loading_text, do: @loading_text, else: render_slot(@inner_block)}
        <% else %>
          <%= if @is_phx_loading do %>
            <span class="phx-click-loading:hidden">{render_slot(@inner_block)}</span>
            <span class="hidden phx-click-loading:inline-flex phx-click-loading:items-center">
              <svg class="animate-spin -ml-1 mr-2 h-4 w-4" fill="none" viewBox="0 0 24 24">
                <circle
                  class="opacity-25"
                  cx="12"
                  cy="12"
                  r="10"
                  stroke="currentColor"
                  stroke-width="4"
                >
                </circle>
                <path
                  class="opacity-75"
                  fill="currentColor"
                  d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4z"
                >
                </path>
              </svg>
              {if @loading_text, do: @loading_text, else: "Loading..."}
            </span>
          <% else %>
            <%= if @icon_only do %>
              <%= if @icon do %>
                <.icon name={@icon} class="h-4 w-4" />
              <% end %>
            <% else %>
              <%= if @icon do %>
                <.icon name={@icon} class="h-4 w-4" />
              <% end %>
              {render_slot(@inner_block)}
            <% end %>
          <% end %>
        <% end %>
      </button>
    <% end %>
    """
  end

  # Base button classes following shadcn/ui design system
  defp button_classes(
         variant,
         size,
         disabled,
         is_loading,
         is_phx_loading,
         custom_class,
         icon_only
       ) do
    base_classes = [
      # Base styling
      "inline-flex items-center justify-center whitespace-nowrap rounded-md text-sm font-medium",
      "ring-offset-white transition-colors gap-x-2",
      "focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-blue-500 focus-visible:ring-offset-2",

      # Disabled state (but not when loading, as loading has its own opacity)
      disabled && !is_loading && "disabled:pointer-events-none disabled:opacity-50",

      # Manual loading state
      is_loading && "disabled:pointer-events-none opacity-75 cursor-wait",

      # phx-click-loading state
      is_phx_loading && "phx-click-loading:opacity-75 phx-click-loading:cursor-wait"
    ]

    variant_classes = variant_classes(variant)
    size_classes = size_classes(size, icon_only)

    [base_classes, variant_classes, size_classes, custom_class]
    |> List.flatten()
    |> Enum.reject(&is_nil/1)
  end

  # Variant-specific styling following shadcn/ui patterns
  defp variant_classes("default") do
    [
      "bg-gray-900 text-gray-50 hover:bg-gray-900/90",
      "dark:bg-gray-50 dark:text-gray-900 dark:hover:bg-gray-50/90"
    ]
  end

  defp variant_classes("destructive") do
    [
      "bg-red-500 text-gray-50 hover:bg-red-500/90",
      "dark:bg-red-900 dark:text-gray-50 dark:hover:bg-red-900/90"
    ]
  end

  defp variant_classes("outline") do
    [
      "border border-gray-200 bg-white hover:bg-gray-100 hover:text-gray-900",
      "dark:border-gray-800 dark:bg-gray-950 dark:hover:bg-gray-800 dark:hover:text-gray-50"
    ]
  end

  defp variant_classes("secondary") do
    [
      "bg-gray-100 text-gray-900 hover:bg-gray-100/80",
      "dark:bg-gray-800 dark:text-gray-50 dark:hover:bg-gray-800/80"
    ]
  end

  defp variant_classes("ghost") do
    [
      "hover:bg-gray-100 hover:text-gray-900",
      "dark:hover:bg-gray-800 dark:hover:text-gray-50"
    ]
  end

  defp variant_classes("link") do
    [
      "text-gray-900 underline-offset-4 hover:underline",
      "dark:text-gray-50"
    ]
  end

  # Size-specific styling
  defp size_classes("default", true), do: "h-10 w-10"
  defp size_classes("sm", true), do: "h-9 w-9 rounded-md"
  defp size_classes("xs", true), do: "h-8 w-8 rounded"
  defp size_classes("default", false), do: "h-10 px-4 py-2"
  defp size_classes("sm", false), do: "h-9 rounded-md px-3"
  defp size_classes("xs", false), do: "h-8 rounded px-2 text-xs"
  # Legacy support for "icon" size - treat as default icon-only
  defp size_classes("icon", _), do: "h-10 w-10"

  @doc """
  Renders a button group component for grouping related buttons.

  This component creates a visually connected group of buttons with proper
  border radius handling and spacing.

  ## Examples

      <.button_group>
        <.button variant="outline">First</.button>
        <.button variant="outline">Second</.button>
        <.button variant="outline">Third</.button>
      </.button_group>

      # Vertical button group
      <.button_group orientation="vertical">
        <.button variant="outline">Top</.button>
        <.button variant="outline">Middle</.button>
        <.button variant="outline">Bottom</.button>
      </.button_group>

  """
  attr :orientation, :string, default: "horizontal", values: ~w(horizontal vertical)
  attr :class, :string, default: ""
  attr :rest, :global

  slot :inner_block, required: true

  def button_group(assigns) do
    ~H"""
    <div
      class={
        [
          "inline-flex",
          if(@orientation == "vertical", do: "flex-col", else: "flex-row"),
          # Base styles - remove all border radius from all buttons
          "[&_button]:!rounded-none",
          # Horizontal group border radius
          if(@orientation != "vertical",
            do: "[&>button:first-child]:!rounded-l-md [&>*:first-child_button]:!rounded-l-md",
            else: ""
          ),
          if(@orientation != "vertical",
            do: "[&>button:last-child]:!rounded-r-md [&>*:last-child_button]:!rounded-r-md",
            else: ""
          ),
          # Vertical group border radius
          if(@orientation == "vertical",
            do: "[&>button:first-child]:!rounded-t-md [&>*:first-child_button]:!rounded-t-md",
            else: ""
          ),
          if(@orientation == "vertical",
            do: "[&>button:last-child]:!rounded-b-md [&>*:last-child_button]:!rounded-b-md",
            else: ""
          ),
          # Border management for horizontal groups
          if(@orientation != "vertical",
            do: "[&>button:not(:first-child)]:!border-l-0 [&>*:not(:first-child)_button]:!border-l-0",
            else: ""
          ),
          # Border management for vertical groups
          if(@orientation == "vertical",
            do: "[&>button:not(:first-child)]:!border-t-0 [&>*:not(:first-child)_button]:!border-t-0",
            else: ""
          ),
          @class
        ]
      }
      role="group"
      {@rest}
    >
      {render_slot(@inner_block)}
    </div>
    """
  end
end
