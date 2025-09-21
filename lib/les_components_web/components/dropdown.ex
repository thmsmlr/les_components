defmodule LesComponentsWeb.Components.Dropdown do
  use Phoenix.Component

  @doc """
  Renders a dropdown menu component using the modern Popover API with automatic ID management.

  This component eliminates the need for manual ID management by using a co-located
  JavaScript hook to automatically generate IDs and connect triggers to content.

  ## Features
  - Auto-generated stable IDs (no need to provide IDs manually)
  - Modern Popover API with CSS position-area for automatic positioning
  - Automatic trigger-content connection via JavaScript hook
  - Menu items automatically dismiss the dropdown when clicked
  - Full keyboard navigation support with arrow keys
  - Proper accessibility attributes
  - Smooth animations and transitions

  ## Browser Support

  - Popover API: Chrome 114+, Firefox 114+, Safari 17+
  - position-area: Chrome 125+ (with fallback to inset-area)

  ## Examples

      # With trigger slot (custom button)
      <.dropdown>
        <:trigger>
          <button class="inline-flex items-center rounded-md border border-slate-200 bg-white px-3 py-1.5 text-sm font-medium text-slate-700 shadow-sm transition hover:bg-slate-100 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-blue-500 focus-visible:ring-offset-2 dark:border-slate-800 dark:bg-slate-900 dark:text-slate-200 dark:hover:bg-slate-800">
            Menu
          </button>
        </:trigger>
        <.dropdown_item href="/profile">Profile</.dropdown_item>
        <.dropdown_item phx-click="settings">Settings</.dropdown_item>
        <.dropdown_separator />
        <.dropdown_item disabled>Sign out</.dropdown_item>
      </.dropdown>

      # With label attribute (default button)
      <.dropdown label="Options">
        <.dropdown_item>Edit</.dropdown_item>
        <.dropdown_item>Delete</.dropdown_item>
      </.dropdown>

  """
  attr :id, :string, default: "", doc: "Optional ID for the hook container"
  attr :label, :string, default: nil
  attr :class, :string, default: ""
  attr :content_class, :string, default: ""
  attr :content_style, :string, default: nil
  attr :rest, :global

  slot :trigger
  slot :inner_block, required: true

  def dropdown(assigns) do
    # Generate container ID for the hook
    container_id =
      if assigns.id != "", do: assigns.id, else: "dropdown-#{System.unique_integer()}"

    assigns = assign(assigns, :container_id, container_id)

    ~H"""
    <div
      id={@container_id}
      phx-hook=".DropdownHook"
      class={["relative inline-flex items-center", @class]}
      {@rest}
    >
      <div data-trigger>
        <button
          :if={@label && @trigger == []}
          class="inline-flex justify-center items-center px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-md shadow-sm hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
        >
          {@label}
          <svg
            class="ml-2 -mr-1 w-4 h-4"
            xmlns="http://www.w3.org/2000/svg"
            viewBox="0 0 20 20"
            fill="currentColor"
          >
            <path
              fill-rule="evenodd"
              d="M5.23 7.21a.75.75 0 011.06.02L10 11.168l3.71-3.938a.75.75 0 111.08 1.04l-4.25 4.5a.75.75 0 01-1.08 0l-4.25-4.5a.75.75 0 01.02-1.06z"
              clip-rule="evenodd"
            />
          </svg>
        </button>
        {render_slot(@trigger)}
      </div>

      <div
        data-content
        popover="auto"
        role="menu"
        tabindex="-1"
        id={@container_id <> "-menu"}
        class={
          [
            "rounded-xl border border-slate-200 bg-white shadow-xl ring-1 ring-black/5 p-1 focus:outline-none dark:border-slate-800 dark:bg-slate-900",
            # Simple animation classes that should work
            "opacity-0 scale-95",
            "transition-all [transition-behavior:allow-discrete] duration-200",
            "[&:is([open],:popover-open)]:opacity-100",
            "[&:is([open],:popover-open)]:scale-100",
            "[@starting-style]:[&:is([open],:popover-open)]:opacity-0",
            "[@starting-style]:[&:is([open],:popover-open)]:scale-95",
            # Ensure proper layering
            "z-50",
            @content_class
          ]
        }
        style={
          @content_style ||
            "position-area: bottom center; inset-area: bottom center; margin-top: 0.5rem; width: max-content;"
        }
        data-dropdown-menu
        phx-hook=".DropdownMenu"
      >
        <div class="p-1" data-dismiss>
          {render_slot(@inner_block)}
        </div>
      </div>
    </div>

    <script :type={Phoenix.LiveView.ColocatedHook} name=".DropdownHook">
      export default {
        mounted() {
          this.setupDropdown()
        },

        updated() {
          this.setupDropdown()
        },

        setupDropdown() {
          const triggerContainer = this.el.querySelector('[data-trigger]')
          const content = this.el.querySelector('[data-content]')

          if (!triggerContainer || !content) return

          // Generate dropdown ID if not set
          if (!content.id) {
            content.id = `dropdown-${this.el.id}-${Date.now()}`
          }

          // Find the actual trigger element
          const trigger = triggerContainer.querySelector('button, [role="button"], a, [tabindex]') || triggerContainer.firstElementChild

          if (trigger && !trigger.hasAttribute('popovertarget')) {
            trigger.setAttribute('popovertarget', content.id)
            trigger.setAttribute('popovertargetaction', 'toggle')
            trigger.setAttribute('aria-haspopup', 'menu')
            trigger.setAttribute('aria-expanded', 'false')
            console.log(`DropdownHook: Connected trigger to dropdown "${content.id}"`)
          }

          if (!content.dataset.dropdownToggleBound) {
            content.dataset.dropdownToggleBound = 'true'
            content.addEventListener('toggle', (event) => {
              if (!trigger) return
              const isOpen = event.newState === 'open'
              trigger.setAttribute('aria-expanded', isOpen ? 'true' : 'false')
            })
          }
        },

        destroyed() {
          // Cleanup handled by browser
        }
      }
    </script>

    <script :type={Phoenix.LiveView.ColocatedHook} name=".DropdownMenu">
      export default {
        mounted() {
          this.menu = this.el
          this.currentIndex = 0

          // Add click event listener to the menu
          this.handleClick = this.handleClick.bind(this)
          this.handleKeyDown = this.handleKeyDown.bind(this)
          this.menu.addEventListener('click', this.handleClick)
          this.menu.addEventListener('keydown', this.handleKeyDown)

          // Listen for popover events to reset highlight when opened
          this.handlePopoverShow = this.handlePopoverShow.bind(this)
          this.menu.addEventListener('toggle', this.handlePopoverShow)
        },

        destroyed() {
          // Clean up event listeners
          if (this.menu && this.handleClick) {
            this.menu.removeEventListener('click', this.handleClick)
            this.menu.removeEventListener('keydown', this.handleKeyDown)
            this.menu.removeEventListener('toggle', this.handlePopoverShow)
          }
        },

        getMenuItems() {
          return Array.from(this.menu.querySelectorAll('[role="menuitem"]:not([aria-disabled="true"])'))
        },

        highlightItem(index) {
          const items = this.getMenuItems()

          // Remove previous highlight
          items.forEach(item => {
            item.classList.remove('bg-gray-100')
            item.setAttribute('aria-selected', 'false')
          })

          // Add new highlight
          if (index >= 0 && index < items.length) {
            items[index].classList.add('bg-gray-100')
            items[index].setAttribute('aria-selected', 'true')
            this.currentIndex = index
          } else {
            this.currentIndex = 0
          }
        },

        handlePopoverShow(event) {
          if (event.newState === 'open') {
            // Reset highlight when popover opens
            this.currentIndex = 0
            this.highlightItem(0)
            // Focus the menu so keyboard events work
            setTimeout(() => {
              this.menu.focus()
            }, 0)
          }
        },

        handleKeyDown(event) {
          const items = this.getMenuItems()

          switch (event.key) {
            case 'ArrowDown':
              event.preventDefault()
              const nextIndex = this.currentIndex < items.length - 1 ? this.currentIndex + 1 : 0
              this.highlightItem(nextIndex)
              break

            case 'ArrowUp':
              event.preventDefault()
              const prevIndex = this.currentIndex > 0 ? this.currentIndex - 1 : items.length - 1
              this.highlightItem(prevIndex)
              break

            case 'Enter':
            case ' ': // Space key
              event.preventDefault()
              if (this.currentIndex >= 0) {
                items[this.currentIndex].click()
              }
              break

            case 'Escape':
              if (this.menu && this.menu.hidePopover) {
                this.menu.hidePopover()
              }
              break
          }
        },

        handleClick(event) {
          const dismissTarget = event.target.closest('[data-dismiss]')

          if (dismissTarget) {
            const clickedItem = event.target.closest('[role="menuitem"]')

            if (clickedItem && clickedItem.getAttribute('aria-disabled') !== 'true') {
              setTimeout(() => {
                if (this.menu && this.menu.hidePopover) {
                  this.menu.hidePopover()
                }
              }, 10)
            }
          }
        }
      }
    </script>
    """
  end

  @doc """
  Renders a dropdown menu item.
  """
  attr :class, :string, default: ""
  attr :disabled, :boolean, default: false
  attr :href, :string, default: nil
  attr :rest, :global
  slot :inner_block, required: true

  def dropdown_item(assigns) do
    ~H"""
    <.link
      :if={@href}
      href={@href}
      role="menuitem"
      class={[
        "block rounded-lg px-3 py-2 text-sm text-gray-700 hover:bg-gray-100 transition-colors",
        @disabled && "opacity-50 cursor-not-allowed hover:bg-white",
        @class
      ]}
      aria-disabled={@disabled && "true"}
      {@rest}
    >
      {render_slot(@inner_block)}
    </.link>
    <div
      :if={!@href}
      role="menuitem"
      class={[
        "block rounded-lg px-3 py-2 text-sm text-gray-700 hover:bg-gray-100 cursor-pointer transition-colors",
        @disabled && "opacity-50 cursor-not-allowed hover:bg-white hover:text-gray-700",
        @class
      ]}
      aria-disabled={@disabled && "true"}
      {@rest}
    >
      {render_slot(@inner_block)}
    </div>
    """
  end

  @doc """
  Renders a dropdown separator.
  """
  attr :class, :string, default: ""
  attr :rest, :global

  def dropdown_separator(assigns) do
    ~H"""
    <div class={["border-t border-gray-100 my-1 mx-1", @class]} role="separator" {@rest}></div>
    """
  end
end
