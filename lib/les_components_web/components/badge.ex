defmodule LesComponentsWeb.Components.Badge do
  use Phoenix.Component

  # Import the icon component from core components
  # import LesComponentsWeb.CoreComponents, only: [icon: 1]

  @doc """
  Renders a badge component following Tailwind UI design patterns.

  This component provides flexible inline badges with multiple variants, sizes, and
  optional features like dots and remove buttons. Perfect for displaying status,
  labels, or tags within your application.

  ## Variants
  - `:default` - Neutral gray styling with border
  - `:primary` - Primary brand color styling
  - `:success` - Success/positive status styling
  - `:warning` - Warning/attention styling
  - `:danger` - Error/danger styling

  ## Styles
  - `:bordered` - Badge with border and subtle background
  - `:flat` - Solid background without border

  ## Shapes
  - `:default` - Standard rounded corners
  - `:pill` - Fully rounded pill shape

  ## Sizes
  - `:default` - Standard size
  - `:sm` - Small/compact size

  ## Examples

      # Basic badge
      <.badge>Default</.badge>

      # Colored badges
      <.badge variant="primary">New</.badge>
      <.badge variant="success">Active</.badge>
      <.badge variant="warning">Pending</.badge>
      <.badge variant="danger">Error</.badge>

      # Different styles
      <.badge style="flat" variant="primary">Solid Badge</.badge>
      <.badge style="bordered" variant="success">Bordered Badge</.badge>

      # With dot indicator
      <.badge dot variant="primary">Live</.badge>
      <.badge dot dot_color="bg-green-500" variant="success">Online</.badge>

      # Pill shape
      <.badge shape="pill" variant="primary">Pill Badge</.badge>

      # Small size
      <.badge size="sm" variant="danger">Small</.badge>

      # With remove button
      <.badge removable on_remove={[phx_click: "remove_tag", phx_value_tag: "filter"]}>
        Filter
      </.badge>

      # Custom remove handler
      <.badge removable remove_label="Remove this tag" on_remove={[phx_click: "custom_remove"]}>
        Custom Remove
      </.badge>

  """
  attr :variant, :string,
    default: "default",
    values: ~w(default primary success warning danger),
    doc: "Color variant of the badge"

  attr :style, :string,
    default: "bordered",
    values: ~w(bordered flat),
    doc: "Visual style - bordered or flat"

  attr :shape, :string,
    default: "default",
    values: ~w(default pill),
    doc: "Badge shape - default rounded or pill"

  attr :size, :string,
    default: "default",
    values: ~w(default sm),
    doc: "Badge size"

  attr :dot, :boolean,
    default: false,
    doc: "Show a dot indicator before the text"

  attr :dot_color, :string,
    default: nil,
    doc: "Custom dot color class (e.g., 'bg-green-500')"

  attr :removable, :boolean,
    default: false,
    doc: "Show a remove button"

  attr :remove_label, :string,
    default: "Remove",
    doc: "Accessible label for the remove button"

  attr :class, :string,
    default: "",
    doc: "Additional CSS classes"

  attr :on_remove, :any,
    default: nil,
    doc:
      "Phoenix event attributes for the remove button (e.g., [phx_click: \"remove\", phx_value_tag: \"tag1\"])"

  attr :rest, :global, doc: "Additional HTML attributes for the badge span"

  slot :inner_block, required: true, doc: "Badge content"

  def badge(assigns) do
    # Handle Phoenix event attributes for the remove button
    # Convert keyword list attributes to proper Phoenix format
    remove_attrs =
      case assigns.on_remove do
        nil ->
          []

        attrs when is_list(attrs) ->
          Enum.map(attrs, fn
            {key, value} when is_atom(key) ->
              # Convert underscore atoms to hyphenated string attributes
              attr_name = key |> Atom.to_string() |> String.replace("_", "-")
              {String.to_atom(attr_name), value}

            attr ->
              attr
          end)

        attrs ->
          attrs
      end

    assigns = assign(assigns, :remove_attrs, remove_attrs)

    ~H"""
    <span class={badge_classes(@variant, @style, @shape, @size, @class)} {@rest}>
      <%= if @dot do %>
        <span class={dot_classes(@variant, @dot_color)}></span>
      <% end %>
      {render_slot(@inner_block)}
      <%= if @removable do %>
        <button
          type="button"
          class="ml-0.5 inline-flex h-4 w-4 items-center justify-center rounded hover:bg-black/10 focus:outline-none focus:ring-2 focus:ring-blue-500"
          aria-label={@remove_label}
          {Enum.into(@remove_attrs, %{})}
        >
          <svg viewBox="0 0 20 20" fill="currentColor" class="h-3 w-3">
            <path
              fill-rule="evenodd"
              d="M6.28 6.22a.75.75 0 0 1 1.06 0L10 8.88l2.66-2.66a.75.75 0 1 1 1.06 1.06L11.06 10l2.66 2.66a.75.75 0 1 1-1.06 1.06L10 11.06l-2.66 2.66a.75.75 0 1 1-1.06-1.06L8.94 10 6.28 7.34a.75.75 0 0 1 0-1.12z"
              clip-rule="evenodd"
            />
          </svg>
        </button>
      <% end %>
    </span>
    """
  end

  # Base badge classes
  defp badge_classes(variant, style, shape, size, custom_class) do
    base_classes = [
      "inline-flex items-center gap-x-1 font-medium",
      shape_classes(shape),
      size_classes(size)
    ]

    variant_classes = variant_classes(variant, style)

    [base_classes, variant_classes, custom_class]
    |> List.flatten()
    |> Enum.reject(&is_nil/1)
  end

  # Shape-specific styling
  defp shape_classes("default"), do: "rounded-md"
  defp shape_classes("pill"), do: "rounded-full"

  # Size-specific styling
  defp size_classes("default"), do: "px-2 py-1 text-xs"
  defp size_classes("sm"), do: "px-1.5 py-0.5 text-[11px]"

  # Variant and style specific styling
  defp variant_classes("default", "bordered") do
    "text-gray-700 ring-1 ring-inset ring-gray-300 bg-white"
  end

  defp variant_classes("default", "flat") do
    "bg-gray-100 text-gray-800"
  end

  defp variant_classes("primary", "bordered") do
    "text-indigo-700 ring-1 ring-inset ring-indigo-200 bg-indigo-50"
  end

  defp variant_classes("primary", "flat") do
    "bg-indigo-600 text-white"
  end

  defp variant_classes("success", "bordered") do
    "text-green-700 ring-1 ring-inset ring-green-200 bg-green-50"
  end

  defp variant_classes("success", "flat") do
    "bg-green-600 text-white"
  end

  defp variant_classes("warning", "bordered") do
    "text-yellow-800 ring-1 ring-inset ring-yellow-200 bg-yellow-50"
  end

  defp variant_classes("warning", "flat") do
    "bg-yellow-500 text-white"
  end

  defp variant_classes("danger", "bordered") do
    "text-red-700 ring-1 ring-inset ring-red-200 bg-red-50"
  end

  defp variant_classes("danger", "flat") do
    "bg-red-600 text-white"
  end

  # Dot color classes
  defp dot_classes(_variant, custom_color) when is_binary(custom_color) do
    "h-1.5 w-1.5 rounded-full #{custom_color}"
  end

  defp dot_classes("default", _), do: "h-1.5 w-1.5 rounded-full bg-gray-400"
  defp dot_classes("primary", _), do: "h-1.5 w-1.5 rounded-full bg-indigo-500"
  defp dot_classes("success", _), do: "h-1.5 w-1.5 rounded-full bg-green-500"
  defp dot_classes("warning", _), do: "h-1.5 w-1.5 rounded-full bg-yellow-500"
  defp dot_classes("danger", _), do: "h-1.5 w-1.5 rounded-full bg-red-500"
end
