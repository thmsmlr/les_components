defmodule LesComponentsWeb.Components.Avatar do
  use Phoenix.Component

  import LesComponentsWeb.CoreComponents, only: [icon: 1]

  @doc """
  Renders an avatar component with shadcn/ui styling and LiveView integration.

  This component provides a flexible avatar interface with multiple variants, sizes,
  and fallback options. It supports images, initials, and icons with proper
  accessibility and responsive behavior.

  ## Sizes
  - `:xs` - Extra small avatar (24px)
  - `:sm` - Small avatar (32px)
  - `:md` - Medium avatar (40px)
  - `:lg` - Large avatar (48px)
  - `:xl` - Extra large avatar (64px)
  - `:xxl` - Double extra large avatar (80px)

  ## Examples

      # Basic avatar with image
      <.avatar src="/images/user.jpg" alt="John Doe" />

      # Avatar with initials fallback
      <.avatar src="/images/user.jpg" alt="John Doe" initials="JD" />

      # Avatar with only initials
      <.avatar initials="AB" />

      # Avatar with icon fallback
      <.avatar>
        <.icon name="hero-user" class="w-6 h-6" />
      </.avatar>

      # Different sizes
      <.avatar size="xs" initials="XS" />
      <.avatar size="sm" initials="SM" />
      <.avatar size="lg" src="/images/user.jpg" alt="Large User" />

      # With status indicator
      <.avatar src="/images/user.jpg" alt="User" status="online" />
      <.avatar initials="JD" status="away" />
      <.avatar initials="MK" status="offline" />

      # With notification badge
      <.avatar src="/images/user.jpg" alt="User" notification_count={3} />
      <.avatar initials="AB" notification_count={99} />

      # Clickable avatar
      <.avatar
        src="/images/user.jpg"
        alt="User Profile"
        phx-click="view_profile"
        class="cursor-pointer hover:opacity-80"
      />

      # Avatar group/stack
      <.avatar_group>
        <.avatar src="/images/user1.jpg" alt="User 1" />
        <.avatar src="/images/user2.jpg" alt="User 2" />
        <.avatar src="/images/user3.jpg" alt="User 3" />
        <.avatar initials="+2" class="bg-gray-100 text-gray-600" />
      </.avatar_group>

  """
  attr :src, :string, default: nil, doc: "Image source URL"
  attr :alt, :string, default: nil, doc: "Alt text for the image"
  attr :initials, :string, default: nil, doc: "Fallback initials to display"
  attr :size, :string, default: "md", values: ~w(xs sm md lg xl xxl)

  attr :status, :string,
    default: nil,
    doc: "Status indicator (online, away, busy, offline)"

  attr :notification_count, :integer, default: nil, doc: "Notification badge count"
  attr :class, :string, default: "", doc: "Additional CSS classes"
  attr :rest, :global, include: ~w(phx-click phx-target), doc: "Additional HTML attributes"

  slot :inner_block, doc: "Icon or custom content when no image/initials"

  def avatar(assigns) do
    ~H"""
    <span class={["relative inline-block align-middle shrink-0"]}>
      <%= cond do %>
        <% @src -> %>
          <img
            src={@src}
            alt={@alt || ""}
            class={[
              avatar_size_class(@size),
              "rounded-full object-cover align-top aspect-square",
              @class
            ]}
            {@rest}
          />
        <% @initials -> %>
          <span
            class={[
              avatar_size_class(@size),
              "inline-flex items-center justify-center rounded-full aspect-square",
              "bg-gray-100 text-gray-900 font-medium",
              "dark:bg-gray-800 dark:text-gray-100",
              initials_text_class(@size),
              @class
            ]}
            {@rest}
          >
            {@initials}
          </span>
        <% @inner_block -> %>
          <span
            class={[
              avatar_size_class(@size),
              "inline-flex items-center justify-center rounded-full aspect-square",
              "bg-gray-100 text-gray-500",
              "dark:bg-gray-800 dark:text-gray-400",
              @class
            ]}
            {@rest}
          >
            {render_slot(@inner_block)}
          </span>
        <% true -> %>
          <span
            class={[
              avatar_size_class(@size),
              "inline-flex items-center justify-center rounded-full aspect-square",
              "bg-gray-100 text-gray-400",
              "dark:bg-gray-800 dark:text-gray-500",
              @class
            ]}
            {@rest}
          >
            <.icon name="hero-user" class={default_icon_class(@size)} />
          </span>
      <% end %>

      <%= if @status do %>
        <span class={status_indicator_classes(@size, @status)}></span>
      <% end %>

      <%= if @notification_count do %>
        <span class={notification_badge_classes(@size)}>
          <span class={notification_text_class(@size)}>
            {if @notification_count > 99, do: "99+", else: @notification_count}
          </span>
        </span>
      <% end %>
    </span>
    """
  end

  @doc """
  Renders a group of overlapping avatars.

  This component creates a visually appealing stack of avatars with proper
  spacing and z-index management.

  ## Examples

      <.avatar_group>
        <.avatar src="/images/user1.jpg" alt="User 1" />
        <.avatar src="/images/user2.jpg" alt="User 2" />
        <.avatar src="/images/user3.jpg" alt="User 3" />
        <.avatar initials="+5" />
      </.avatar_group>

      # With custom spacing
      <.avatar_group spacing="tight">
        <.avatar src="/images/user1.jpg" alt="User 1" />
        <.avatar src="/images/user2.jpg" alt="User 2" />
      </.avatar_group>

  """
  attr :spacing, :string, default: "normal", values: ~w(tight normal loose)
  attr :class, :string, default: ""
  attr :rest, :global

  slot :inner_block, required: true

  def avatar_group(assigns) do
    ~H"""
    <div class={avatar_group_classes(@spacing, @class)} {@rest}>
      {render_slot(@inner_block)}
    </div>
    """
  end

  # Base avatar styling following shadcn/ui patterns
  # Size-specific container dimensions
  defp avatar_size_class("xs"), do: "w-6 h-6 shrink-0"
  defp avatar_size_class("sm"), do: "w-8 h-8 shrink-0"
  defp avatar_size_class("md"), do: "w-10 h-10 shrink-0"
  defp avatar_size_class("lg"), do: "w-12 h-12 shrink-0"
  defp avatar_size_class("xl"), do: "w-16 h-16 shrink-0"
  defp avatar_size_class("xxl"), do: "w-20 h-20 shrink-0"

  # Text sizing for initials
  defp initials_text_class("xs"), do: "text-xs"
  defp initials_text_class("sm"), do: "text-xs"
  defp initials_text_class("md"), do: "text-sm"
  defp initials_text_class("lg"), do: "text-base"
  defp initials_text_class("xl"), do: "text-xl"
  defp initials_text_class("xxl"), do: "text-2xl"

  # Default icon sizing
  defp default_icon_class("xs"), do: "w-3 h-3"
  defp default_icon_class("sm"), do: "w-4 h-4"
  defp default_icon_class("md"), do: "w-5 h-5"
  defp default_icon_class("lg"), do: "w-6 h-6"
  defp default_icon_class("xl"), do: "w-8 h-8"
  defp default_icon_class("xxl"), do: "w-10 h-10"

  # Status indicator positioning and styling
  defp status_indicator_classes(size, status) do
    base_classes = [
      "absolute rounded-full ring-2 ring-white dark:ring-gray-900",
      status_color(status)
    ]

    position_classes = status_position_class(size)
    size_classes = status_size_class(size)

    [base_classes, position_classes, size_classes]
  end

  defp status_position_class("xs"), do: "bottom-0 right-0 translate-x-1/4 translate-y-1/4"
  defp status_position_class("sm"), do: "bottom-0 right-0 translate-x-1/4 translate-y-1/4"
  defp status_position_class("md"), do: "bottom-0 right-0"
  defp status_position_class("lg"), do: "bottom-0 right-0"
  defp status_position_class("xl"), do: "bottom-1 right-1"
  defp status_position_class("xxl"), do: "bottom-1 right-1"

  defp status_size_class("xs"), do: "w-2 h-2"
  defp status_size_class("sm"), do: "w-2.5 h-2.5"
  defp status_size_class("md"), do: "w-3 h-3"
  defp status_size_class("lg"), do: "w-3.5 h-3.5"
  defp status_size_class("xl"), do: "w-4 h-4"
  defp status_size_class("xxl"), do: "w-5 h-5"

  defp status_color("online"), do: "bg-green-500"
  defp status_color("away"), do: "bg-yellow-500"
  defp status_color("busy"), do: "bg-red-500"
  defp status_color("offline"), do: "bg-gray-400"

  # Notification badge positioning and styling
  defp notification_badge_classes(size) do
    base_classes = [
      "absolute rounded-full bg-red-500 text-white",
      "flex items-center justify-center",
      "ring-2 ring-white dark:ring-gray-900"
    ]

    position_classes = notification_position_class(size)
    size_classes = notification_size_class(size)

    [base_classes, position_classes, size_classes]
  end

  defp notification_position_class("xs"), do: "-top-1 -right-1"
  defp notification_position_class("sm"), do: "-top-1 -right-1"
  defp notification_position_class("md"), do: "-top-2 -right-2"
  defp notification_position_class("lg"), do: "-top-2 -right-2"
  defp notification_position_class("xl"), do: "-top-3 -right-3"
  defp notification_position_class("xxl"), do: "-top-4 -right-4"

  defp notification_size_class("xs"), do: "min-w-4 h-4 px-1"
  defp notification_size_class("sm"), do: "min-w-5 h-5 px-1"
  defp notification_size_class("md"), do: "min-w-6 h-6 px-1.5"
  defp notification_size_class("lg"), do: "min-w-6 h-6 px-1.5"
  defp notification_size_class("xl"), do: "min-w-7 h-7 px-2"
  defp notification_size_class("xxl"), do: "min-w-8 h-8 px-2"

  defp notification_text_class("xs"), do: "text-xs font-medium"
  defp notification_text_class("sm"), do: "text-xs font-medium"
  defp notification_text_class("md"), do: "text-xs font-medium"
  defp notification_text_class("lg"), do: "text-xs font-medium"
  defp notification_text_class("xl"), do: "text-sm font-medium"
  defp notification_text_class("xxl"), do: "text-sm font-medium"

  # Avatar group styling
  defp avatar_group_classes(spacing, custom_class) do
    spacing_class =
      case spacing do
        "tight" -> "-space-x-1"
        "normal" -> "-space-x-2"
        "loose" -> "-space-x-1"
      end

    [
      "flex items-center",
      spacing_class,
      "[&>*]:relative [&>*]:z-10",
      "[&>*:hover]:z-20",
      custom_class
    ]
  end
end
