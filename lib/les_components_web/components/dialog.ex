defmodule LesComponentsWeb.Components.Dialog do
  use Phoenix.Component

  import LesComponentsWeb.CoreComponents, only: [icon: 1]
  # alias Phoenix.LiveView.JS

  @doc """
  Renders a dialog (modal) component with shadcn/ui styling and smooth animations.

  This component provides a flexible modal dialog interface with proper overlay,
  backdrop, accessibility features, and smooth CSS animations using Tailwind's
  animate-in utilities. Uses slots for better API design.

  ## Features
  - Backdrop overlay with customizable opacity and smooth fade animations
  - Modern CSS animations using @starting-style and transition-behavior:allow-discrete
  - Smooth zoom-in/fade-in animations for both backdrop and dialog content
  - Compatible with modern browsers (Chrome 117+, Firefox 129+, Safari 17.4+)
  - Focus management and keyboard accessibility
  - Responsive sizing and positioning
  - Proper z-index layering
  - Close on backdrop click (optional)
  - Close on escape key (handled via phx-window-keydown)
  - Slot-based API for flexible content organization

  ## Examples

      # Basic dialog with slots
      <.dialog :if={@show_dialog} id="basic-dialog">
        <:header>
          <h2 class="text-lg font-semibold">Are you sure?</h2>
          <p class="text-sm text-gray-500">This action cannot be undone.</p>
        </:header>
        <:body>
          <p>This will permanently delete your account and remove your data.</p>
        </:body>
        <:footer>
          <.button variant="outline" phx-click="cancel">Cancel</.button>
          <.button variant="danger" phx-click="confirm">Delete</.button>
        </:footer>
      </.dialog>

      # Dialog with close button
      <.dialog :if={@show_dialog} id="settings-dialog" size="lg">
        <:close phx-click="hide_dialog" />
        <:header>
          <h2 class="text-lg font-semibold">Settings</h2>
          <p class="text-sm text-gray-500">Configure your application preferences.</p>
        </:header>
        <:body>
          <!-- Form or other content -->
        </:body>
      </.dialog>

      # Simple dialog with just body content
      <.dialog :if={@dialog_open} id="simple-dialog" backdrop_close={false}>
        <:body>
          <p>Simple dialog content without header or footer.</p>
        </:body>
        <:footer>
          <.button phx-click="close_dialog">Close</.button>
        </:footer>
      </.dialog>

  """
  attr :id, :string, required: true, doc: "Unique identifier for the dialog"
  attr :size, :string, default: "sm", values: ~w(sm md lg xl)

  attr :backdrop_close, :boolean, default: true, doc: "Whether clicking backdrop closes dialog"
  attr :class, :string, default: "", doc: "Additional CSS classes for dialog content"
  attr :backdrop_class, :string, default: "", doc: "Additional CSS classes for backdrop"

  attr :rest, :global,
    include: ~w(phx-window-keydown phx-key phx-target),
    doc: "Additional HTML attributes"

  slot :close, doc: "Close button slot - renders in top-right corner" do
    attr :class, :string, doc: "Additional CSS classes for close button"
    attr :phx_click, :any, doc: "Optional click event for the close button (maps to phx-click)"
  end

  slot :header, doc: "Header section for titles, descriptions, and header content" do
    attr :class, :string, doc: "Additional CSS classes for header"
  end

  slot :body, doc: "Main content body" do
    attr :class, :string, doc: "Additional CSS classes for body"
  end

  slot :footer, doc: "Footer section typically containing action buttons" do
    attr :class, :string, doc: "Additional CSS classes for footer"
  end

  def dialog(assigns) do
    ~H"""
    <div
      id={@id}
      class={
        [
          # Fixed overlay that covers entire viewport
          "fixed inset-0 z-50 flex items-center justify-center p-4",
          # Backdrop styling with smooth animation
          "bg-black/50 backdrop-blur-sm",
          # Modern animation classes using @starting-style
          "opacity-0",
          "transition-all [transition-behavior:allow-discrete] duration-300",
          "[&:is([data-show],:target)]:opacity-100",
          "[@starting-style]:[&:is([data-show],:target)]:opacity-0",
          @backdrop_class
        ]
      }
      phx-click={@backdrop_close && "dialog_backdrop_click"}
      phx-value-dialog-id={@id}
      data-show="true"
      {@rest}
    >
      <div
        class={
          [
            "dialog-content",
            # Dialog content container
            "relative bg-white rounded-lg shadow-xl border",
            # Prevent backdrop clicks from propagating to dialog content
            "pointer-events-auto",
            # Size variants
            dialog_size_classes(@size),
            # Modern animation classes using @starting-style
            "opacity-0 scale-95",
            "transition-all [transition-behavior:allow-discrete] duration-300 ease-out",
            "[&:is([data-show],:target)]:opacity-100",
            "[&:is([data-show],:target)]:scale-100",
            "[@starting-style]:[&:is([data-show],:target)]:opacity-0",
            "[@starting-style]:[&:is([data-show],:target)]:scale-95",
            # Responsive max height with better overflow handling
            "max-h-[calc(100vh-2rem)] flex flex-col",
            # Enhanced styling
            "shadow-2xl ring-1 ring-gray-950/5",
            # Dark mode support
            "dark:bg-gray-950 dark:shadow-gray-900/20 dark:ring-white/10 dark:border-gray-800",
            @class
          ]
        }
        phx-click="dialog_content_click"
        data-show="true"
        role="dialog"
        aria-modal="true"
        aria-labelledby={"#{@id}-title"}
        aria-describedby={"#{@id}-description"}
      >
        <%= if @close != [] do %>
          <button
            type="button"
            class={[
              "absolute right-4 top-4 rounded-sm opacity-70 transition-all duration-200",
              "hover:opacity-100 hover:scale-110 hover:bg-gray-100",
              "focus:outline-none focus:ring-2 focus:ring-gray-500 focus:ring-offset-2",
              "disabled:pointer-events-none p-1 z-10",
              "dark:hover:bg-gray-800 dark:focus:ring-gray-400 dark:focus:ring-offset-gray-950",
              Map.get(List.first(@close) || %{}, :class, "")
            ]}
            aria-label="Close dialog"
            phx-click={List.first(@close) |> Map.get(:phx_click)}
          >
            <.icon name="hero-x-mark" class="h-4 w-4" />
          </button>
        <% end %>

        <%= if @header != [] do %>
          <div class={[
            "flex flex-col space-y-1.5 p-6 pb-4",
            Map.get(List.first(@header) || %{}, :class, "")
          ]}>
            {render_slot(@header)}
          </div>
        <% end %>

        <%= if @body != [] do %>
          <div class={[
            "flex-1 px-6 py-4 overflow-y-auto",
            "text-sm text-gray-700",
            "dark:text-gray-300",
            Map.get(List.first(@body) || %{}, :class, "")
          ]}>
            {render_slot(@body)}
          </div>
        <% end %>

        <%= if @footer != [] do %>
          <div class={[
            "flex flex-col-reverse gap-2 p-6 pt-4 mt-auto",
            "sm:flex-row sm:justify-end sm:gap-3",
            Map.get(List.first(@footer) || %{}, :class, "")
          ]}>
            {render_slot(@footer)}
          </div>
        <% end %>
      </div>
    </div>
    """
  end

  # Size-specific classes for dialog content
  defp dialog_size_classes("sm"), do: "w-full max-w-sm"
  defp dialog_size_classes("md"), do: "w-full max-w-md"
  defp dialog_size_classes("lg"), do: "w-full max-w-lg"
  defp dialog_size_classes("xl"), do: "w-full max-w-xl"

  @doc """
  JavaScript hook for enhanced dialog interactions.

  Handles focus management, escape key handling, backdrop clicks, and modern CSS animations
  using @starting-style for smooth entry/exit transitions.
  Use this with phx-hook="Dialog" on your LiveView for enhanced functionality.
  """
  def dialog_hook do
    """
    export default {
      mounted() {
        // Enhanced focus management
        const firstFocusable = this.el.querySelector(
          'button:not([disabled]), [href], input:not([disabled]), select:not([disabled]), textarea:not([disabled]), [tabindex]:not([tabindex="-1"])'
        );
        
        // Store previously focused element to restore later
        this.previouslyFocusedElement = document.activeElement;
        
        // Prevent body scroll when dialog is open
        document.body.style.overflow = 'hidden';
        
        // Trigger animations by ensuring data-show is set after a brief delay
        // This allows @starting-style to take effect
        requestAnimationFrame(() => {
          this.el.setAttribute('data-show', 'true');
          const dialogContent = this.el.querySelector('.dialog-content');
          if (dialogContent) {
            dialogContent.setAttribute('data-show', 'true');
          }
          
          // Delay focus to allow animation to start
          requestAnimationFrame(() => {
            if (firstFocusable) {
              firstFocusable.focus();
            }
          });
        });
        
        // Handle escape key globally
        this.handleEscape = (e) => {
          if (e.key === 'Escape') {
            // Find close button or trigger custom close event
            const closeBtn = this.el.querySelector('[aria-label="Close dialog"]');
            if (closeBtn) {
              closeBtn.click();
            }
          }
        };
        
        document.addEventListener('keydown', this.handleEscape);
        
        // Trap focus within dialog
        this.trapFocus = (e) => {
          const focusableElements = this.el.querySelectorAll(
            'button:not([disabled]), [href], input:not([disabled]), select:not([disabled]), textarea:not([disabled]), [tabindex]:not([tabindex="-1"])'
          );
          
          const firstFocusable = focusableElements[0];
          const lastFocusable = focusableElements[focusableElements.length - 1];
          
          if (e.key === 'Tab') {
            if (e.shiftKey && document.activeElement === firstFocusable) {
              e.preventDefault();
              lastFocusable.focus();
            } else if (!e.shiftKey && document.activeElement === lastFocusable) {
              e.preventDefault();
              firstFocusable.focus();
            }
          }
        };
        
        this.el.addEventListener('keydown', this.trapFocus);
      },

      beforeDestroy() {
        // Animate out before destroying
        return new Promise((resolve) => {
          this.el.removeAttribute('data-show');
          const dialogContent = this.el.querySelector('.dialog-content');
          if (dialogContent) {
            dialogContent.removeAttribute('data-show');
          }
          
          // Wait for animation to complete
          setTimeout(resolve, 300);
        });
      },

      destroyed() {
        // Clean up event listeners
        if (this.handleEscape) {
          document.removeEventListener('keydown', this.handleEscape);
        }
        
        if (this.trapFocus) {
          this.el.removeEventListener('keydown', this.trapFocus);
        }
        
        // Restore body scroll
        document.body.style.overflow = '';
        
        // Restore focus to previously focused element with delay
        setTimeout(() => {
          if (this.previouslyFocusedElement) {
            this.previouslyFocusedElement.focus();
          }
        }, 100);
      }
    }
    """
  end
end
