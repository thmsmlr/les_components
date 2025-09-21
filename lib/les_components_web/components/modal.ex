defmodule LesComponentsWeb.Components.Modal do
  use Phoenix.Component

  import LesComponentsWeb.CoreComponents, only: [icon: 1]
  alias Phoenix.LiveView.JS

  @doc """
  Renders a modal component with shadcn/ui styling and smooth animations.

  This component provides a flexible modal dialog interface with proper overlay,
  backdrop, accessibility features, and smooth CSS animations using Tailwind's
  animate-in utilities. Uses slots for better API design.

  ## Features
  - Backdrop overlay with customizable opacity and smooth fade animations
  - Modern CSS animations using @starting-style and transition-behavior:allow-discrete
  - Smooth zoom-in/fade-in animations for both backdrop and modal content
  - Compatible with modern browsers (Chrome 117+, Firefox 129+, Safari 17.4+)
  - Focus management and keyboard accessibility
  - Responsive sizing and positioning
  - Proper z-index layering
  - Close on backdrop click (optional)
  - Close on escape key (handled via phx-window-keydown)
  - Slot-based API for flexible content organization
  - Renders hidden by default; set `show_on_mount={true}` or call `Modal.show/2` to reveal after mount

  ## Examples

      # Basic modal with slots
      <.modal :if={@show_modal} id="basic-modal" show_on_mount={true}>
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
      </.modal>

      # Modal with close button
      <.modal :if={@show_modal} id="settings-modal" size="lg" show_on_mount={true}>
        <:close phx-click="hide_modal" />
        <:header>
          <h2 class="text-lg font-semibold">Settings</h2>
          <p class="text-sm text-gray-500">Configure your application preferences.</p>
        </:header>
        <:body>
          <!-- Form or other content -->
        </:body>
      </.modal>

      # Simple modal with just body content
      <.modal :if={@modal_open} id="simple-modal" backdrop_close={false} show_on_mount={true}>
        <:body>
          <p>Simple modal content without header or footer.</p>
        </:body>
        <:footer>
          <.button phx-click="close_modal">Close</.button>
        </:footer>
      </.modal>

  """
  attr :id, :string, required: true, doc: "Unique identifier for the modal"
  attr :size, :string, default: "sm", values: ~w(sm md lg xl)

  attr :show_on_mount, :boolean,
    default: false,
    doc: "Whether the modal renders visible immediately when it first mounts"

  attr :backdrop_close, :boolean, default: true, doc: "Whether clicking backdrop closes the modal"

  attr :on_dismiss, :any,
    default: nil,
    doc: "JS commands or event name to run when the modal is dismissed via backdrop or Escape"

  attr :on_dismiss_payload, :map,
    default: %{},
    doc: "Extra values merged into the event payload when `on_dismiss` is an event name"

  attr :transition, :map,
    default: %{
      enter: %{
        wrapper: %{classes: "ease-out duration-200", from: "opacity-0", to: "opacity-100"},
        panel: %{
          classes: "ease-out duration-200",
          from: "opacity-0 translate-y-2",
          to: "opacity-100 translate-y-0"
        }
      },
      leave: %{
        wrapper: %{classes: "ease-in duration-150", from: "opacity-100", to: "opacity-0"},
        panel: %{
          classes: "ease-in duration-150",
          from: "opacity-100 translate-y-0",
          to: "opacity-0 translate-y-2"
        }
      }
    },
    doc: "Enter/leave transition classes for backdrop (:wrapper) and panel (:panel)"

  attr :class, :string, default: "", doc: "Additional CSS classes for modal content"
  attr :backdrop_class, :string, default: "", doc: "Additional CSS classes for backdrop"

  attr :rest, :global,
    include: ~w(phx-window-keydown phx-key phx-target),
    doc: "Additional HTML attributes"

  slot :close, doc: "Close button slot - renders in top-right corner" do
    attr :class, :string, doc: "Additional CSS classes for close button"
    attr :phx_click, :any, doc: "Optional click event for the close button (maps to phx-click)"
  end

  slot :title, doc: "Title slot rendered inside the header" do
    attr :class, :string, doc: "Additional CSS classes for the title element"
  end

  slot :subtitle, doc: "Subtitle slot rendered beneath the title" do
    attr :class, :string, doc: "Additional CSS classes for the subtitle element"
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

  slot :inner_block, doc: "Default slot rendered inside the modal body"

  def modal(assigns) do
    title_present? = slot_present?(assigns, :title)
    subtitle_present? = slot_present?(assigns, :subtitle)
    header_present? = slot_present?(assigns, :header)
    body_present? = slot_present?(assigns, :body)
    inner_present? = slot_present?(assigns, :inner_block)

    title_id = if title_present?, do: "#{assigns.id}-title"
    subtitle_id = if subtitle_present?, do: "#{assigns.id}-subtitle"
    body_id = if body_present? or inner_present?, do: "#{assigns.id}-description"

    describedby =
      [subtitle_id, body_id]
      |> Enum.filter(& &1)
      |> Enum.join(" ")

    dismiss_click = build_dismiss_click(assigns)

    assigns =
      assigns
      |> assign(:title_present?, title_present?)
      |> assign(:subtitle_present?, subtitle_present?)
      |> assign(:header_present?, header_present?)
      |> assign(:body_present?, body_present?)
      |> assign(:inner_present?, inner_present?)
      |> assign(:title_id, title_id)
      |> assign(:subtitle_id, subtitle_id)
      |> assign(:body_id, body_id)
      |> assign(:describedby, if(describedby == "", do: nil, else: describedby))
      |> assign(:transition, assigns.transition)
      |> assign(:dismiss_click, dismiss_click)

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
          if(@show_on_mount, do: nil, else: ["hidden", "pointer-events-none"]),
          @backdrop_class
        ]
      }
      phx-click={@dismiss_click}
      phx-value-modal-id={@id}
      data-show={if(@show_on_mount, do: "true", else: nil)}
      {@rest}
    >
      <div
        class={
          [
            "modal-content",
            # Modal content container
            "relative bg-white rounded-lg shadow-xl border",
            # Size variants
            modal_size_classes(@size),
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
            if(@show_on_mount, do: nil, else: "pointer-events-none"),
            @class
          ]
        }
        phx-click="modal_content_click"
        data-show={if(@show_on_mount, do: "true", else: nil)}
        role="dialog"
        aria-modal="true"
        aria-labelledby={@title_id}
        aria-describedby={@describedby}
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
            aria-label="Close modal"
            phx-click={List.first(@close) |> Map.get(:phx_click)}
          >
            <.icon name="hero-x-mark" class="h-4 w-4" />
          </button>
        <% end %>

        <%= if @header_present? or @title_present? or @subtitle_present? do %>
          <div class={[
            "flex flex-col space-y-1.5 p-6 pb-4",
            Map.get(List.first(@header) || %{}, :class, "")
          ]}>
            <%= if @header_present? do %>
              {render_slot(@header)}
            <% else %>
              <%= if @title_present? do %>
                <%= for title <- @title do %>
                  <h2
                    id={@title_id}
                    class={[
                      "text-lg font-semibold leading-6 text-gray-900 dark:text-gray-100",
                      title[:class]
                    ]}
                  >
                    {render_slot(title)}
                  </h2>
                <% end %>
              <% end %>

              <%= if @subtitle_present? do %>
                <%= for subtitle <- @subtitle do %>
                  <p
                    id={@subtitle_id}
                    class={[
                      "text-sm text-gray-500 dark:text-gray-400",
                      subtitle[:class]
                    ]}
                  >
                    {render_slot(subtitle)}
                  </p>
                <% end %>
              <% end %>
            <% end %>
          </div>
        <% end %>

        <%= if @body_present? or @inner_present? do %>
          <div
            id={@body_id}
            class={[
              "flex-1 px-6 py-4 overflow-y-auto",
              "text-sm text-gray-700",
              "dark:text-gray-300",
              Map.get(List.first(@body) || %{}, :class, "")
            ]}
          >
            <%= if @body_present? do %>
              {render_slot(@body)}
            <% end %>

            <%= if @inner_present? do %>
              {render_slot(@inner_block)}
            <% end %>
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

  defp slot_present?(assigns, name) do
    case Map.get(assigns, name, []) do
      [_ | _] -> true
      _ -> false
    end
  end

  defp build_dismiss_click(%{backdrop_close: false}), do: nil

  defp build_dismiss_click(assigns) do
    base = hide(assigns.id)

    case assigns.on_dismiss do
      %JS{} = js ->
        JS.concat(base, js)

      event when is_binary(event) ->
        payload =
          assigns.on_dismiss_payload
          |> Enum.into(%{}, fn {key, value} -> {to_string(key), value} end)
          |> Map.put_new("modal_id", assigns.id)

        JS.push(base, event, value: payload)

      _ ->
        base
    end
  end

  # Size-specific classes for modal content
  defp modal_size_classes("sm"), do: "w-full max-w-sm"
  defp modal_size_classes("md"), do: "w-full max-w-md"
  defp modal_size_classes("lg"), do: "w-full max-w-lg"
  defp modal_size_classes("xl"), do: "w-full max-w-xl"

  @doc """
  JavaScript hook for enhanced modal interactions.

  Handles focus management, escape key handling, backdrop clicks, and modern CSS animations
  using @starting-style for smooth entry/exit transitions.
  Use this with phx-hook="Modal" on your LiveView for enhanced functionality.
  """
  def modal_hook do
    """
    export default {
        // Enhanced focus management
        const firstFocusable = this.el.querySelector(
          'button:not([disabled]), [href], input:not([disabled]), select:not([disabled]), textarea:not([disabled]), [tabindex]:not([tabindex="-1"])'
        );
        
        // Store previously focused element to restore later
        this.previouslyFocusedElement = document.activeElement;
        
        // Prevent body scroll when modal is open
        document.body.style.overflow = 'hidden';
        
        // Trigger animations by ensuring data-show is set after a brief delay
        // This allows @starting-style to take effect
        requestAnimationFrame(() => {
          this.el.setAttribute('data-show', 'true');
          const modalContent = this.el.querySelector('.modal-content');
          if (modalContent) {
            modalContent.setAttribute('data-show', 'true');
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
            const closeBtn = this.el.querySelector('[aria-label="Close modal"]');
            if (closeBtn) {
              closeBtn.click();
            }
          }
        };
        
        document.addEventListener('keydown', this.handleEscape);
        
        // Trap focus within the modal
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
          const modalContent = this.el.querySelector('.modal-content');
          if (modalContent) {
            modalContent.removeAttribute('data-show');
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

  @doc """
  Returns a `Phoenix.LiveView.JS` command that shows the modal with the given `id`.

  Accepts an optional existing `JS` pipeline for composition.
  """
  def show(id), do: show(id, %JS{})

  def show(id, %JS{} = js) do
    modal = modal_selector(id)
    content = modal_content_selector(id)

    js
    |> JS.show(to: modal, display: "flex")
    |> JS.remove_class("hidden", to: modal)
    |> JS.remove_class("opacity-0", to: modal)
    |> JS.remove_class("pointer-events-none", to: modal)
    |> JS.set_attribute({"data-show", "true"}, to: modal)
    |> JS.set_attribute({"data-show", "true"}, to: content)
    |> JS.remove_class("opacity-0", to: content)
    |> JS.remove_class("pointer-events-none", to: content)
    |> JS.focus_first(to: content)
  end

  @doc """
  Returns a `Phoenix.LiveView.JS` command that hides the modal with the given `id`.

  Accepts an optional existing `JS` pipeline for composition.
  """
  def hide(id), do: hide(id, %JS{})

  def hide(id, %JS{} = js) do
    modal = modal_selector(id)
    content = modal_content_selector(id)

    js
    |> JS.remove_attribute("data-show", to: content)
    |> JS.remove_attribute("data-show", to: modal)
    |> JS.add_class("opacity-0", to: content)
    |> JS.add_class("opacity-0", to: modal)
    |> JS.add_class("pointer-events-none", to: content)
    |> JS.add_class("pointer-events-none", to: modal)
  end

  defp modal_selector(id), do: "##{id}"
  defp modal_content_selector(id), do: "##{id} .modal-content"
end
