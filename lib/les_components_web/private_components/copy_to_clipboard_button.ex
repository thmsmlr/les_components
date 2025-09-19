defmodule LesComponentsWeb.PrivateComponents.CopyToClipboardButton do
  use Phoenix.Component

  import LesComponentsWeb.Components.Button

  @doc """
  Renders a copy-to-clipboard button component with built-in clipboard functionality.

  This component provides an easy way to copy text to the clipboard with visual feedback.
  It uses the modern Clipboard API with fallback for older browsers. The button shows
  different states (idle, success, error) with appropriate icons and text.

  ## States
  - **Idle**: Default state showing copy icon
  - **Success**: Success state with checkmark icon (auto-reverts after delay)
  - **Error**: Error state with error icon (auto-reverts after delay)

  ## Examples

      # Basic usage
      <.copy_to_clipboard_button text="Hello, World!" />

      # With custom label
      <.copy_to_clipboard_button text="API_KEY_12345" label="Copy API Key" />

      # Different variants and sizes
      <.copy_to_clipboard_button
        text="https://example.com"
        variant="outline"
        size="sm"
        label="Copy URL"
      />

      # With custom success message
      <.copy_to_clipboard_button
        text="npm install my-package"
        success_text="Copied!"
        label="Copy command"
      />

      # Icon-only button
      <.copy_to_clipboard_button text="Secret text" size="icon" />

  """
  attr :text, :string, required: true, doc: "The text to copy to clipboard"
  attr :label, :string, default: nil, doc: "Button label text (defaults to 'Copy')"
  attr :success_text, :string, default: "Copied!", doc: "Text shown on successful copy"
  attr :error_text, :string, default: "Failed", doc: "Text shown on copy error"

  attr :id, :string,
    default: nil,
    doc: "Unique DOM ID for the button (auto-generated if not provided)"

  # Button component attributes
  attr :variant, :string,
    default: "outline",
    values: ~w(default destructive outline secondary ghost link)

  attr :size, :string, default: "default", values: ~w(default sm xs)

  attr :icon, :string,
    default: "hero-clipboard",
    doc: "Icon to display (set to nil to disable icon)"

  attr :class, :string, default: "", doc: "Additional CSS classes"
  attr :rest, :global, doc: "Additional HTML attributes"

  def copy_to_clipboard_button(assigns) do
    # Use the label as provided, no default
    label = assigns[:label]

    # Generate unique ID if not provided
    id = assigns[:id] || "copy-btn-" <> Base.encode16(:crypto.strong_rand_bytes(4), case: :lower)

    assigns =
      assigns
      |> assign(:label, label)
      |> assign(:id, id)

    # Add ID and hook to rest attributes to ensure they're passed through
    rest =
      Map.merge(assigns.rest || %{}, %{
        "id" => assigns.id,
        "data-text" => assigns.text,
        "data-success-text" => assigns.success_text,
        "data-error-text" => assigns.error_text
      })

    assigns = assign(assigns, :rest, rest)

    ~H"""
    <.button
      variant={@variant}
      size={@size}
      class={@class}
      aria-label={@label || "Copy to clipboard"}
      phx-hook=".CopyClipboard"
      {@rest}
    >
      <:leading><.icon name={@icon} /></:leading>
      <%= if @label do %>
        <span class="copy-idle-content flex items-center">
          <span class="ml-2">{@label}</span>
        </span>

        <span class="copy-success-content hidden flex items-center">
          <span class="ml-2">{@success_text}</span>
        </span>

        <span class="copy-error-content hidden flex items-center">
          <span class="ml-2">{@error_text}</span>
        </span>
      <% end %>
    </.button>

    <script :type={Phoenix.LiveView.ColocatedHook} name=".CopyClipboard">
      export default {
        mounted() {
          this.handleClick = async (e) => {
            e.preventDefault()

            const text = this.el.dataset.text
            const successText = this.el.dataset.successText || 'Copied!'
            const errorText = this.el.dataset.errorText || 'Failed'

            try {
              if (navigator.clipboard && window.isSecureContext) {
                // Modern Clipboard API
                await navigator.clipboard.writeText(text)
              } else {
                // Fallback for older browsers
                await this.fallbackCopyToClipboard(text)
              }

              // Show success state immediately
              this.showState('success')

              // Revert to idle after delay
              setTimeout(() => {
                this.showState('idle')
              }, 2000)

            } catch (error) {
              console.error('Failed to copy text:', error)

              // Show error state immediately
              this.showState('error')

              // Revert to idle after delay
              setTimeout(() => {
                this.showState('idle')
              }, 3000)
            }
          }

          this.el.addEventListener('click', this.handleClick)
        },

        destroyed() {
          this.el.removeEventListener('click', this.handleClick)
        },

        showState(state) {
          const button = this.el
          const hasTextSpans = !!button.querySelector('.copy-idle-content')
          const iconElement = button.querySelector('.hero-clipboard, .hero-check, .hero-x-mark')
          const hasIcon = !!iconElement
          
          if (hasTextSpans) {
            // For buttons with text, use the text state management
            // Hide all states
            const states = ['idle', 'success', 'error']
            states.forEach(s => {
              const element = this.el.querySelector(`.copy-${s}-content`)
              if (element) {
                element.classList.add('hidden')
              }
            })

            // Show target state
            const targetElement = this.el.querySelector(`.copy-${state}-content`)
            if (targetElement) {
              targetElement.classList.remove('hidden')
            }
          }
          
          // If there's an icon, change it regardless of whether there's text
          if (hasIcon) {
            // Remove all possible icon classes
            iconElement.classList.remove('hero-clipboard', 'hero-check', 'hero-x-mark', 'text-green-600', 'text-red-600')
            
            if (state === 'success') {
              // Change to check icon
              iconElement.classList.add('hero-check', 'text-green-600')
            } else if (state === 'error') {
              // Change to error icon
              iconElement.classList.add('hero-x-mark', 'text-red-600')
            } else {
              // Back to clipboard icon
              iconElement.classList.add('hero-clipboard')
            }
          }
        },

        async fallbackCopyToClipboard(text) {
          // Create a temporary textarea element
          const textArea = document.createElement('textarea')
          textArea.value = text
          textArea.style.position = 'fixed'
          textArea.style.left = '-999999px'
          textArea.style.top = '-999999px'
          document.body.appendChild(textArea)

          try {
            textArea.focus()
            textArea.select()
            document.execCommand('copy')
          } finally {
            document.body.removeChild(textArea)
          }
        }
      }
    </script>
    """
  end

  # Import the icon component locally
  defp icon(assigns), do: LesComponentsWeb.CoreComponents.icon(assigns)
end
