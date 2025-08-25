defmodule LesComponentsWeb.Components.Alert do
  use Phoenix.Component

  import LesComponentsWeb.CoreComponents, only: [icon: 1]

  @doc """
  Renders an alert component following shadcn/ui design patterns.

  This component provides flexible alert notifications with multiple variants,
  optional icons, titles, subtitles, and interactive content. Alerts automatically
  dismiss with smooth animations when the close button is clicked.

  ## Auto-Dismiss Feature

  By default, alerts will automatically dismiss when the close button is clicked.
  No custom event handlers are required - just add the alert and it works!

  ## Custom Close Handlers

  You can provide custom close handling in two ways:

  1. **String Event Name**: Pass a string event name to `on_close` and use `phx-value-*`
     attributes for parameters. This will trigger a LiveView event.

  2. **JS Commands**: Pass Phoenix LiveView JS commands to `on_close` for client-side
     handling without server round-trips.

  ## Variants
  - `:default` - Neutral gray styling
  - `:primary` - Primary blue styling 
  - `:info` - Sky blue styling for informational messages
  - `:success` - Green styling for success messages
  - `:warning` - Amber styling for warning messages
  - `:danger` - Red styling for error/danger messages

  ## Styles
  - `:default` - Standard border and background
  - `:banner` - Edge-to-edge banner style
  - `:accent` - Left border accent
  - `:rounded` - Rounded with shadow

  ## Examples

      # Basic alert (auto-dismisses on close)
      <.alert>This is a default alert message.</.alert>

      # Colored alerts
      <.alert variant="primary">Primary alert message</.alert>
      <.alert variant="success">Success alert message</.alert>
      <.alert variant="warning">Warning alert message</.alert>
      <.alert variant="danger">Danger alert message</.alert>

      # With title
      <.alert variant="success" title="Success!">
        Your changes have been saved successfully.
      </.alert>

      # With title and subtitle
      <.alert variant="warning" title="Scheduled Maintenance" subtitle="System Update">
        The system will be unavailable on Saturday from 2 AM to 4 AM.
      </.alert>

      # With custom icon
      <.alert variant="info">
        <:icon>
          <.icon name="hero-information-circle" class="w-5 h-5" />
        </:icon>
        Custom icon with information message.
      </.alert>

      # Hide icon
      <.alert variant="primary" hide_icon>
        This alert has no icon displayed.
      </.alert>

      # Hide close button (non-dismissible)
      <.alert variant="warning" hide_close title="Important Notice">
        This important alert cannot be closed.
      </.alert>

      # With interactive content
      <.alert variant="warning" title="Unsaved Changes">
        <p>You have unsaved changes that will be lost.</p>
        <div class="mt-3 flex gap-2">
          <.button variant="outline" size="sm">Save Changes</.button>
          <.button variant="ghost" size="sm">Discard</.button>
        </div>
      </.alert>

      # Banner style
      <.alert variant="info" style="banner">
        Special offer: Get 50% off your first month! Use code WELCOME50.
      </.alert>

      # Custom styling
      <.alert variant="success" style="accent">
        Custom styled alert with left border accent.
      </.alert>

      # With custom close handler (string event name)
      <.alert variant="info" on_close="handle_alert_close" phx-value-id="alert1">
        This alert will trigger your custom handler when closed.
      </.alert>

      # With JS commands close handler
      <.alert variant="warning" on_close={Phoenix.LiveView.JS.exec("console.log('Alert closed!')")}>  
        This alert uses JS commands for client-side handling.
      </.alert>

      # Form validation errors
      <.alert variant="danger" title="Please fix the following errors:">
        <ul class="mt-2 text-sm list-disc list-inside space-y-1">
          <li>Email is required</li>
          <li>Password must be at least 8 characters</li>
          <li>Name cannot be blank</li>
        </ul>
      </.alert>

  """
  attr :variant, :string,
    default: "default",
    values: ~w(default primary info success warning danger),
    doc: "Color variant of the alert"

  attr :style, :string,
    default: "default",
    values: ~w(default banner accent rounded),
    doc: "Visual style of the alert"

  attr :title, :string,
    default: nil,
    doc: "Optional title for the alert"

  attr :subtitle, :string,
    default: nil,
    doc: "Optional subtitle for the alert (only shown with title)"

  attr :hide_icon, :boolean,
    default: false,
    doc: "Hide the default icon"

  attr :hide_close, :boolean,
    default: false,
    doc: "Hide the close button (makes alert non-dismissible)"

  attr :dismissible, :boolean,
    default: true,
    doc: "Whether the alert can be dismissed"

  attr :class, :string,
    default: "",
    doc: "Additional CSS classes"

  attr :id, :string,
    default: nil,
    doc: "Optional ID for the alert element"

  attr :on_close, :any,
    default: nil,
    doc: "Close handler - either a string event name or JS commands"

  attr :rest, :global,
    include: ~w(phx-value-* phx-target),
    doc: "Additional HTML attributes including phx-value-* for event parameters"

  slot :icon, doc: "Custom icon slot"
  slot :inner_block, required: true, doc: "Alert content"

  def alert(assigns) do
    ~H"""
    <div
      role="alert"
      class={alert_classes(@variant, @style, @class)}
      phx-hook=".AlertDismiss"
      id={@id || "alert-#{System.unique_integer([:positive])}"}
      {@rest}
    >
      <div class={content_wrapper_classes(@hide_icon, @dismissible, @hide_close, @title)}>
        <%= if not @hide_icon and (icon_slot_empty?(@icon) or @icon == []) do %>
          <div class="flex-shrink-0">
            {render_default_icon(@variant)}
          </div>
        <% end %>

        <%= if not icon_slot_empty?(@icon) and not @hide_icon do %>
          <div class="flex-shrink-0">
            {render_slot(@icon)}
          </div>
        <% end %>

        <div class="flex-1 min-w-0">
          <%= if @title do %>
            <div class="font-semibold text-sm">{@title}</div>
            <%= if @subtitle do %>
              <div class="text-xs opacity-80 -mt-0.5">{@subtitle}</div>
            <% end %>
            <div class={content_spacing(@title, @subtitle)}>
              {render_slot(@inner_block)}
            </div>
          <% else %>
            <div class="text-sm">
              {render_slot(@inner_block)}
            </div>
          <% end %>
        </div>

        <%= if @dismissible and not @hide_close do %>
          <div class="flex-shrink-0">
            <button
              type="button"
              class="inline-flex rounded-md p-1.5 focus:outline-none focus:ring-2 focus:ring-offset-2 hover:bg-black/5"
              aria-label="Dismiss"
              phx-click={@on_close}
              data-dismiss-alert
            >
              <.icon name="hero-x-mark" class="w-4 h-4" />
            </button>
          </div>
        <% end %>
      </div>
    </div>

    <script :type={Phoenix.LiveView.ColocatedHook} name=".AlertDismiss">
      export default {
        mounted() {
          this.handleDismiss = (e) => {
            const button = e.target.closest('[data-dismiss-alert]');
            if (!button) return;
            
            // If there's a phx-click handler, let Phoenix handle it and don't auto-dismiss
            if (button.hasAttribute('phx-click')) {
              return; // Phoenix will handle the event
            }
            
            e.preventDefault();
            e.stopPropagation();
            
            // Auto-dismiss with fade out animation (no custom handler)
            const alert = button.closest('[role="alert"]');
            if (alert) {
              this.dismissAlert(alert);
            }
          };
          
          // Auto-dismiss animation
          this.dismissAlert = (alert) => {
            // Phase 1: Fade out
            alert.style.transition = 'opacity 0.3s ease-out, transform 0.3s ease-out';
            alert.style.opacity = '0';
            alert.style.transform = 'translateY(-4px)';
            
            // Phase 2: Collapse height
            setTimeout(() => {
              if (alert.parentElement) {
                const currentHeight = alert.offsetHeight;
                alert.style.transition = 'height 0.25s ease-out, padding 0.25s ease-out, margin 0.25s ease-out';
                alert.style.height = currentHeight + 'px';
                alert.style.overflow = 'hidden';
                
                // Force reflow
                alert.offsetHeight;
                
                // Collapse to 0
                alert.style.height = '0';
                alert.style.paddingTop = '0';
                alert.style.paddingBottom = '0';
                alert.style.marginTop = '0';
                alert.style.marginBottom = '0';
                
                // Phase 3: Remove from DOM
                setTimeout(() => {
                  if (alert.parentElement) {
                    alert.remove();
                  }
                }, 250);
              }
            }, 300);
          };
          
          this.el.addEventListener('click', this.handleDismiss);
        },
        
        destroyed() {
          if (this.handleDismiss) {
            this.el.removeEventListener('click', this.handleDismiss);
          }
        }
      };
    </script>
    """
  end

  # Base alert classes
  defp alert_classes(variant, style, custom_class) do
    base_classes = ["text-sm"]
    style_classes = style_classes(style)
    variant_classes = variant_classes(variant)

    [base_classes, style_classes, variant_classes, custom_class]
    |> List.flatten()
    |> Enum.reject(&is_nil/1)
  end

  # Style-specific classes
  defp style_classes("default"), do: "rounded-md border p-3"
  defp style_classes("banner"), do: "rounded-none border-x-0 border p-3 text-center"
  defp style_classes("accent"), do: "border-l-4 rounded-md border p-3"
  defp style_classes("rounded"), do: "rounded-xl shadow-lg border p-4"

  # Variant-specific classes
  defp variant_classes("default"), do: "bg-gray-50 border-gray-200 text-gray-900"
  defp variant_classes("primary"), do: "bg-blue-50 border-blue-200 text-blue-800"
  defp variant_classes("info"), do: "bg-sky-50 border-sky-200 text-sky-800"
  defp variant_classes("success"), do: "bg-green-50 border-green-200 text-green-800"
  defp variant_classes("warning"), do: "bg-amber-50 border-amber-200 text-amber-900"
  defp variant_classes("danger"), do: "bg-red-50 border-red-200 text-red-800"

  # Content wrapper classes based on layout
  defp content_wrapper_classes(hide_icon, dismissible, hide_close, title) do
    # Use items-start when we have a title (multi-line content), items-center for simple content
    alignment_class = if title, do: "items-start", else: "items-center"

    cond do
      hide_icon and (not dismissible or hide_close) -> ""
      hide_icon -> "flex justify-between #{alignment_class}"
      dismissible and not hide_close -> "flex #{alignment_class} gap-3"
      true -> "flex #{alignment_class} gap-3"
    end
  end

  # Content spacing based on title/subtitle
  defp content_spacing(nil, _), do: ""
  defp content_spacing(_, nil), do: "mt-1"
  defp content_spacing(_, _), do: "mt-2"

  # Check if icon slot is empty
  defp icon_slot_empty?([]), do: true
  defp icon_slot_empty?(nil), do: true
  defp icon_slot_empty?(_), do: false

  # Render default icons based on variant
  defp render_default_icon(variant) do
    {icon_name, color_class} =
      case variant do
        "default" -> {"hero-information-circle", "text-gray-400"}
        "primary" -> {"hero-information-circle", "text-blue-400"}
        "info" -> {"hero-information-circle", "text-sky-400"}
        "success" -> {"hero-check-circle", "text-green-400"}
        "warning" -> {"hero-exclamation-triangle", "text-amber-400"}
        "danger" -> {"hero-x-circle", "text-red-400"}
      end

    assigns = %{icon_name: icon_name, color_class: color_class}

    ~H"""
    <.icon name={@icon_name} class={"w-5 h-5 #{@color_class}"} />
    """
  end
end
