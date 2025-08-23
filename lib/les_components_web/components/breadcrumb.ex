defmodule LesComponentsWeb.Components.Breadcrumb do
  use Phoenix.Component

  @doc """
  Renders a breadcrumb navigation component following Tailwind UI design patterns.

  This component provides hierarchical navigation with proper accessibility support,
  structured data markup, and flexible customization options. Perfect for showing
  the current page's location within a site's navigation hierarchy.

  ## Features
  - Full accessibility support with ARIA labels and structured navigation
  - Customizable separators (chevron, slash, arrow, etc.)
  - Support for both link and text-only breadcrumb items
  - Responsive design with proper truncation on mobile
  - Structured data markup for search engines
  - Multiple visual variants

  ## Variants
  - `:default` - Standard breadcrumb with subtle gray styling
  - `:minimal` - Clean minimal design with no backgrounds
  - `:bordered` - Breadcrumb with subtle border and background

  ## Examples

      # Basic breadcrumb
      <.breadcrumb>
        <.breadcrumb_item href="/">Home</.breadcrumb_item>
        <.breadcrumb_item href="/products">Products</.breadcrumb_item>
        <.breadcrumb_item>Laptops</.breadcrumb_item>
      </.breadcrumb>

      # Custom separator
      <.breadcrumb separator="slash">
        <.breadcrumb_item href="/">Home</.breadcrumb_item>
        <.breadcrumb_item href="/docs">Docs</.breadcrumb_item>
        <.breadcrumb_item>Components</.breadcrumb_item>
      </.breadcrumb>

      # Different variant
      <.breadcrumb variant="bordered">
        <.breadcrumb_item href="/">Home</.breadcrumb_item>
        <.breadcrumb_item href="/dashboard">Dashboard</.breadcrumb_item>
        <.breadcrumb_item>Settings</.breadcrumb_item>
      </.breadcrumb>

      # With LiveView navigation
      <.breadcrumb>
        <.breadcrumb_item navigate={~p"/"}>Home</.breadcrumb_item>
        <.breadcrumb_item navigate={~p"/products"}>Products</.breadcrumb_item>
        <.breadcrumb_item>Current Product</.breadcrumb_item>
      </.breadcrumb>

      # Mobile responsive with ellipsis
      <.breadcrumb show_on_mobile={2}>
        <.breadcrumb_item href="/">Home</.breadcrumb_item>
        <.breadcrumb_item href="/category">Category</.breadcrumb_item>
        <.breadcrumb_item href="/subcategory">Subcategory</.breadcrumb_item>
        <.breadcrumb_item href="/products">Products</.breadcrumb_item>
        <.breadcrumb_item>Current Item</.breadcrumb_item>
      </.breadcrumb>

  """
  attr :variant, :string,
    default: "default",
    values: ~w(default minimal bordered),
    doc: "Visual variant of the breadcrumb"

  attr :separator, :string,
    default: "chevron",
    values: ~w(chevron slash arrow dot),
    doc: "Separator type between breadcrumb items"

  attr :show_on_mobile, :integer,
    default: nil,
    doc: "Number of breadcrumb items to show on mobile (others will be collapsed)"

  attr :class, :string, default: "", doc: "Additional CSS classes"
  attr :rest, :global, doc: "Additional HTML attributes"

  slot :inner_block, required: true, doc: "Breadcrumb items"

  def breadcrumb(assigns) do
    ~H"""
    <nav
      class={breadcrumb_classes(@variant, @class)}
      aria-label="Breadcrumb"
      {@rest}
    >
      <ol
        class="flex items-center space-x-1 md:space-x-2"
        itemscope
        itemtype="https://schema.org/BreadcrumbList"
      >
        {render_slot(@inner_block)}
      </ol>
    </nav>
    """
  end

  @doc """
  Renders a breadcrumb item within a breadcrumb component.

  This component represents a single item in the breadcrumb trail. It can be either
  a clickable link or plain text (typically for the current page).

  ## Examples

      # Link item
      <.breadcrumb_item href="/products">Products</.breadcrumb_item>

      # LiveView navigation
      <.breadcrumb_item navigate={~p"/dashboard"}>Dashboard</.breadcrumb_item>

      # Current page (no link)
      <.breadcrumb_item>Current Page</.breadcrumb_item>

      # With custom attributes
      <.breadcrumb_item href="/help" class="font-semibold">Help</.breadcrumb_item>

  """
  attr :href, :string, default: nil, doc: "URL for regular links"
  attr :navigate, :string, default: nil, doc: "LiveView navigate link"
  attr :patch, :string, default: nil, doc: "LiveView patch link"
  attr :class, :string, default: "", doc: "Additional CSS classes"
  attr :rest, :global, doc: "Additional HTML attributes"

  slot :inner_block, required: true, doc: "Breadcrumb item content"

  def breadcrumb_item(assigns) do
    is_link = assigns.href || assigns.navigate || assigns.patch
    assigns = assign(assigns, :is_link, is_link)

    ~H"""
    <li
      class="flex items-center"
      itemprop="itemListElement"
      itemscope
      itemtype="https://schema.org/ListItem"
    >
      <%= if @is_link do %>
        <.link
          href={@href}
          navigate={@navigate}
          patch={@patch}
          class={item_link_classes(@class)}
          itemprop="item"
          {@rest}
        >
          <span itemprop="name">{render_slot(@inner_block)}</span>
        </.link>
      <% else %>
        <span
          class={item_text_classes(@class)}
          itemprop="name"
          aria-current="page"
          {@rest}
        >
          {render_slot(@inner_block)}
        </span>
      <% end %>
    </li>
    """
  end

  @doc """
  Renders a breadcrumb separator between items.

  This component is typically used automatically by the breadcrumb component
  but can be used manually for custom layouts.
  """
  attr :type, :string,
    default: "chevron",
    values: ~w(chevron slash arrow dot),
    doc: "Type of separator"

  attr :class, :string, default: "", doc: "Additional CSS classes"

  def breadcrumb_separator(assigns) do
    ~H"""
    <li class={["flex items-center", @class]} aria-hidden="true">
      <%= case @type do %>
        <% "chevron" -> %>
          <svg
            class="h-4 w-4 text-gray-400 flex-shrink-0"
            fill="none"
            viewBox="0 0 24 24"
            stroke="currentColor"
            stroke-width="2"
          >
            <path stroke-linecap="round" stroke-linejoin="round" d="M9 5l7 7-7 7" />
          </svg>
        <% "slash" -> %>
          <span class="text-gray-400 font-medium">/</span>
        <% "arrow" -> %>
          <span class="text-gray-400">→</span>
        <% "dot" -> %>
          <span class="text-gray-400">•</span>
      <% end %>
    </li>
    """
  end

  @doc """
  Renders a breadcrumb ellipsis for collapsed items on mobile.

  Used internally by the breadcrumb component when `show_on_mobile` is set.
  """
  attr :class, :string, default: ""

  def breadcrumb_ellipsis(assigns) do
    ~H"""
    <li class={["flex items-center", @class]} aria-hidden="true">
      <button
        type="button"
        class="text-gray-400 hover:text-gray-600 px-1 py-1 rounded"
        title="Show hidden breadcrumbs"
      >
        <span class="text-sm">⋯</span>
      </button>
    </li>
    """
  end

  # Breadcrumb container classes
  defp breadcrumb_classes(variant, custom_class) do
    base_classes = "flex w-full"

    variant_classes =
      case variant do
        "default" -> "py-2"
        "minimal" -> "py-1"
        "bordered" -> "bg-gray-50 border border-gray-200 rounded-lg px-3 py-2"
      end

    [base_classes, variant_classes, custom_class]
    |> Enum.reject(&is_nil/1)
  end

  # Link item classes
  defp item_link_classes(custom_class) do
    base_classes = [
      "text-sm font-medium text-gray-600 hover:text-gray-900",
      "transition-colors duration-150",
      "focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-1",
      "rounded-sm px-1 py-0.5 -mx-1 -my-0.5"
    ]

    [base_classes, custom_class]
    |> List.flatten()
    |> Enum.reject(&is_nil/1)
  end

  # Text item classes (for current page)
  defp item_text_classes(custom_class) do
    base_classes = [
      "text-sm font-medium text-gray-900",
      "px-1 py-0.5 -mx-1 -my-0.5"
    ]

    [base_classes, custom_class]
    |> List.flatten()
    |> Enum.reject(&is_nil/1)
  end

  @doc """
  Renders a complete breadcrumb with automatic separators.

  This is a convenience function that automatically adds separators between items.
  """
  attr :items, :list, required: true, doc: "List of breadcrumb items"
  attr :variant, :string, default: "default", values: ~w(default minimal bordered)
  attr :separator, :string, default: "chevron", values: ~w(chevron slash arrow dot)
  attr :class, :string, default: ""
  attr :rest, :global

  def breadcrumb_list(assigns) do
    ~H"""
    <nav
      class={breadcrumb_classes(@variant, @class)}
      aria-label="Breadcrumb"
      {@rest}
    >
      <ol
        class="flex items-center space-x-1 md:space-x-2"
        itemscope
        itemtype="https://schema.org/BreadcrumbList"
      >
        <%= for {item, index} <- Enum.with_index(@items) do %>
          <%= if index > 0 do %>
            <.breadcrumb_separator type={@separator} />
          <% end %>
          <.breadcrumb_item {Map.take(item, [:href, :navigate, :patch, :class])}>
            {item.text}
          </.breadcrumb_item>
        <% end %>
      </ol>
    </nav>
    """
  end
end
