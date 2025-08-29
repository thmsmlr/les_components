defmodule LesComponentsWeb.Components.Loading do
  use Phoenix.Component

  @doc """
  Renders a loading indicator component with multiple variants and customizable options.

  This component provides flexible loading indicators suitable for various UI contexts,
  from basic spinners to animated dots. Perfect for indicating loading states, async
  operations, or data fetching.

  ## Variants
  - `:spinner` - Classic spinning indicator (default)
  - `:ring_bg` - Ring with subtle background track
  - `:dots_bounce` - Three bouncing dots
  - `:dots_fade` - Three fading dots
  - `:dots_scale` - Three scaling dots

  ## Sizes
  - `:sm` - Small size (16px)
  - `:default` - Standard size (24px)
  - `:lg` - Large size (32px)
  - `:xl` - Extra large size (40px)

  ## Examples

      # Basic spinner
      <.loading />

      # Different variants
      <.loading variant="ring_bg" />
      <.loading variant="dots_bounce" />
      <.loading variant="dots_fade" />
      <.loading variant="dots_scale" />

      # Different sizes
      <.loading size="sm" />
      <.loading size="lg" />
      <.loading size="xl" />

      # Custom colors (inherits from text color)
      <div class="text-red-500">
        <.loading />
      </div>

      # With custom duration
      <.loading duration="fast" />
      <.loading duration="slow" />

      # With accessible label
      <.loading label="Loading user data" />

  """
  attr :variant, :string,
    default: "spinner",
    values: ~w(spinner ring_bg dots_bounce dots_fade dots_scale),
    doc: "Loading animation variant"

  attr :size, :string,
    default: "default",
    values: ~w(sm default lg xl),
    doc: "Size of the loading indicator"

  attr :duration, :string,
    default: "default",
    values: ~w(fast default slow),
    doc: "Animation duration speed"

  attr :label, :string,
    default: "Loading",
    doc: "Accessible label for screen readers"

  attr :class, :string,
    default: "",
    doc: "Additional CSS classes"

  attr :rest, :global, doc: "Additional HTML attributes"

  def loading(assigns) do
    ~H"""
    <%= case @variant do %>
      <% "spinner" -> %>
        <div
          role="status"
          aria-label={@label}
          class={["inline-block align-middle", size_classes(@size), @class]}
          {@rest}
        >
          <div class={[
            "rounded-full border-2 border-current border-t-transparent animate-spin",
            spinner_size_classes(@size),
            duration_classes(@duration)
          ]}>
          </div>
        </div>
      <% "ring_bg" -> %>
        <svg
          class={[
            "animate-spin align-middle",
            svg_size_classes(@size),
            duration_classes(@duration),
            @class
          ]}
          viewBox="0 0 24 24"
          aria-label={@label}
          role="status"
          {@rest}
        >
          <circle
            cx="12"
            cy="12"
            r="9"
            class="opacity-25"
            stroke="currentColor"
            stroke-width="3"
            fill="none"
          />
          <path
            d="M21 12a9 9 0 0 0-9-9"
            class="opacity-90"
            stroke="currentColor"
            stroke-width="3"
            stroke-linecap="round"
            fill="none"
          />
        </svg>
      <% "dots_bounce" -> %>
        <div
          role="status"
          aria-label={@label}
          class={["inline-flex items-end gap-1 align-middle", @class]}
          {@rest}
        >
          <span class={[
            "rounded-full bg-current",
            dots_size_classes(@size),
            "[animation:bounce-dot_900ms_ease-in-out_infinite]",
            dots_duration_classes(@duration)
          ]}>
          </span>
          <span class={[
            "rounded-full bg-current",
            dots_size_classes(@size),
            "[animation:bounce-dot_900ms_ease-in-out_infinite]",
            "[animation-delay:150ms]",
            dots_duration_classes(@duration)
          ]}>
          </span>
          <span class={[
            "rounded-full bg-current",
            dots_size_classes(@size),
            "[animation:bounce-dot_900ms_ease-in-out_infinite]",
            "[animation-delay:300ms]",
            dots_duration_classes(@duration)
          ]}>
          </span>
        </div>
      <% "dots_fade" -> %>
        <div
          role="status"
          aria-label={@label}
          class={["inline-flex items-center gap-1 align-middle", @class]}
          {@rest}
        >
          <span class={[
            "rounded-full bg-current",
            dots_size_classes(@size),
            "[animation:dots-fade_1000ms_ease-in-out_infinite]",
            dots_fade_duration_classes(@duration)
          ]}>
          </span>
          <span class={[
            "rounded-full bg-current",
            dots_size_classes(@size),
            "[animation:dots-fade_1000ms_ease-in-out_infinite]",
            "[animation-delay:150ms]",
            dots_fade_duration_classes(@duration)
          ]}>
          </span>
          <span class={[
            "rounded-full bg-current",
            dots_size_classes(@size),
            "[animation:dots-fade_1000ms_ease-in-out_infinite]",
            "[animation-delay:300ms]",
            dots_fade_duration_classes(@duration)
          ]}>
          </span>
        </div>
      <% "dots_scale" -> %>
        <div
          role="status"
          aria-label={@label}
          class={["inline-flex items-center gap-1 align-middle", @class]}
          {@rest}
        >
          <span class={[
            "rounded-full bg-current",
            dots_size_classes(@size),
            "[animation:dots-scale_900ms_ease-in-out_infinite]",
            dots_duration_classes(@duration)
          ]}>
          </span>
          <span class={[
            "rounded-full bg-current",
            dots_size_classes(@size),
            "[animation:dots-scale_900ms_ease-in-out_infinite]",
            "[animation-delay:120ms]",
            dots_duration_classes(@duration)
          ]}>
          </span>
          <span class={[
            "rounded-full bg-current",
            dots_size_classes(@size),
            "[animation:dots-scale_900ms_ease-in-out_infinite]",
            "[animation-delay:240ms]",
            dots_duration_classes(@duration)
          ]}>
          </span>
        </div>
    <% end %>

    <script :type={Phoenix.LiveView.ColocatedJS} name="LoadingAnimations">
      export default function installLoadingAnimations() {
        const styleId = 'loading-component-keyframes';
        
        // Check if styles are already installed
        if (document.getElementById(styleId)) {
          return;
        }
        
        // Create and inject CSS keyframes
        const style = document.createElement('style');
        style.id = styleId;
        style.textContent = 
          '@keyframes bounce-dot { ' +
          '0%, 100% { transform: translateY(0); } ' +
          '50% { transform: translateY(-25%); } ' +
          '}' +
          '@keyframes dots-fade { ' +
          '0%, 100% { opacity: 0.2; } ' +
          '50% { opacity: 1; } ' +
          '}' +
          '@keyframes dots-scale { ' +
          '0%, 100% { transform: scale(0.7); } ' +
          '50% { transform: scale(1); } ' +
          '}';
        
        document.head.appendChild(style);
      }

      // Auto-install when this script loads
      installLoadingAnimations();
    </script>
    """
  end

  # Container size classes for spinner
  defp size_classes("sm"), do: ""
  defp size_classes("default"), do: ""
  defp size_classes("lg"), do: ""
  defp size_classes("xl"), do: ""

  # Spinner specific size classes
  defp spinner_size_classes("sm"), do: "size-4"
  defp spinner_size_classes("default"), do: "size-6"
  defp spinner_size_classes("lg"), do: "size-8"
  defp spinner_size_classes("xl"), do: "size-10"

  # SVG size classes for ring variant
  defp svg_size_classes("sm"), do: "size-4"
  defp svg_size_classes("default"), do: "size-6"
  defp svg_size_classes("lg"), do: "size-8"
  defp svg_size_classes("xl"), do: "size-10"

  # Dots size classes
  defp dots_size_classes("sm"), do: "size-1"
  defp dots_size_classes("default"), do: "size-2"
  defp dots_size_classes("lg"), do: "size-2.5"
  defp dots_size_classes("xl"), do: "size-3"

  # Animation duration classes for spinner and ring
  defp duration_classes("fast"), do: "[animation-duration:300ms]"
  defp duration_classes("default"), do: ""
  defp duration_classes("slow"), do: "[animation-duration:1500ms]"

  # Animation duration classes for bounce and scale dots
  defp dots_duration_classes("fast") do
    "[animation-duration:600ms]"
  end

  defp dots_duration_classes("default"), do: ""

  defp dots_duration_classes("slow") do
    "[animation-duration:1200ms]"
  end

  # Animation duration classes for fade dots
  defp dots_fade_duration_classes("fast") do
    "[animation-duration:700ms]"
  end

  defp dots_fade_duration_classes("default"), do: ""

  defp dots_fade_duration_classes("slow") do
    "[animation-duration:1400ms]"
  end
end
