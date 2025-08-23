defmodule LesComponentsWeb.Components.Tabs do
  use Phoenix.Component

  @doc """
  Renders a tabs component with keyboard navigation and proper ARIA support.

  This component provides a tabbed interface following WAI-ARIA tab panel patterns.
  It supports keyboard navigation (arrow keys, home/end, enter/space) and
  automatic content switching.

  ## Examples

      # Basic tabs
      <.tabs id="basic-tabs" default_tab="tab1">
        <:tab_list>
          <.tab_trigger tab="tab1">General</.tab_trigger>
          <.tab_trigger tab="tab2">Privacy</.tab_trigger>
          <.tab_trigger tab="tab3">Security</.tab_trigger>
        </:tab_list>

        <.tab_content tab="tab1">
          <h3>General Settings</h3>
          <p>Manage your general account settings.</p>
        </.tab_content>

        <.tab_content tab="tab2">
          <h3>Privacy Settings</h3>
          <p>Control your privacy preferences.</p>
        </.tab_content>

        <.tab_content tab="tab3">
          <h3>Security Settings</h3>
          <p>Manage your security options.</p>
        </.tab_content>
      </.tabs>

      # With controlled state
      <.tabs id="controlled-tabs" active_tab={@current_tab}>
        <:tab_list>
          <.tab_trigger tab="overview" phx-click="switch_tab" phx-value-tab="overview">
            Overview
          </.tab_trigger>
          <.tab_trigger tab="details" phx-click="switch_tab" phx-value-tab="details">
            Details
          </.tab_trigger>
        </:tab_list>

        <.tab_content tab="overview">Overview content</.tab_content>
        <.tab_content tab="details">Details content</.tab_content>
      </.tabs>

  """
  attr :id, :string, required: true
  attr :class, :string, default: ""
  attr :active_tab, :string, default: nil, doc: "Controls which tab is active (controlled mode)"
  attr :default_tab, :string, default: nil, doc: "Default active tab (uncontrolled mode)"
  attr :rest, :global

  slot :tab_list, required: true, doc: "Contains the tab triggers"
  slot :inner_block, required: true, doc: "Contains the tab content panels"

  def tabs(assigns) do
    initial_tab = assigns.active_tab || assigns.default_tab || "tab1"
    assigns = assign(assigns, initial_tab: initial_tab)

    ~H"""
    <div
      id={@id}
      class={["w-full", @class]}
      data-tabs
      data-active-tab={@active_tab}
      data-initial-tab={@initial_tab}
      phx-hook=".Tabs"
      {@rest}
    >
      <div
        role="tablist"
        aria-labelledby={@id <> "-label"}
        class="inline-flex h-10 items-center justify-center rounded-md bg-gray-100 p-1 text-gray-600"
      >
        {render_slot(@tab_list, %{tabs_id: @id})}
      </div>

      <div class="mt-2">
        {render_slot(@inner_block, %{tabs_id: @id})}
      </div>
    </div>

    <script :type={Phoenix.LiveView.ColocatedHook} name=".Tabs">
      export default {
        mounted() {
          this.tabsContainer = this.el
          this.tabList = this.tabsContainer.querySelector('[role="tablist"]')
          this.activeTab = this.tabsContainer.dataset.activeTab || this.tabsContainer.dataset.initialTab
          this.isControlled = !!this.tabsContainer.dataset.activeTab

          this.initializeTabs()
          this.setupEventListeners()
          this.activateTab(this.activeTab)
        },

        updated() {
          // Handle controlled mode updates
          const newActiveTab = this.tabsContainer.dataset.activeTab
          if (this.isControlled && newActiveTab && newActiveTab !== this.activeTab) {
            this.activateTab(newActiveTab)
          } else if (!this.isControlled) {
            // In uncontrolled mode, preserve the current active tab across LiveView updates
            // Re-initialize tabs and panels arrays in case DOM changed
            this.initializeTabs()
            // Restore the previously active tab
            if (this.activeTab) {
              this.activateTab(this.activeTab)
            }
          }
        },

        destroyed() {
          this.cleanup()
        },

        initializeTabs() {
          this.tabs = Array.from(this.tabList.querySelectorAll('[role="tab"]'))
          this.panels = Array.from(this.tabsContainer.querySelectorAll('[role="tabpanel"]'))

          // Set up initial ARIA relationships
          this.tabs.forEach((tab, index) => {
            const tabId = tab.dataset.tab
            const panel = this.panels.find(p => p.dataset.tab === tabId)

            if (panel) {
              tab.setAttribute('aria-controls', panel.id)
              panel.setAttribute('aria-labelledby', tab.id)
            }

            // Make tabs focusable with keyboard
            tab.setAttribute('tabindex', tabId === this.activeTab ? '0' : '-1')
          })
        },

        setupEventListeners() {
          this.handleKeyDown = this.handleKeyDown.bind(this)
          this.handleClick = this.handleClick.bind(this)

          this.tabList.addEventListener('keydown', this.handleKeyDown)
          this.tabList.addEventListener('click', this.handleClick)
        },

        cleanup() {
          if (this.tabList && this.handleKeyDown) {
            this.tabList.removeEventListener('keydown', this.handleKeyDown)
            this.tabList.removeEventListener('click', this.handleClick)
          }
        },

        getEnabledTabs() {
          return this.tabs.filter(tab => !tab.hasAttribute('disabled'))
        },

        findNextEnabledTab(currentIndex, direction) {
          const enabledTabs = this.getEnabledTabs()
          const currentTab = this.tabs[currentIndex]
          const currentEnabledIndex = enabledTabs.indexOf(currentTab)

          if (currentEnabledIndex === -1) {
            // Current tab is disabled, find first enabled tab
            return enabledTabs[0]
          }

          let nextEnabledIndex
          if (direction === 'right') {
            nextEnabledIndex = currentEnabledIndex === enabledTabs.length - 1 ? 0 : currentEnabledIndex + 1
          } else if (direction === 'left') {
            nextEnabledIndex = currentEnabledIndex === 0 ? enabledTabs.length - 1 : currentEnabledIndex - 1
          } else if (direction === 'home') {
            nextEnabledIndex = 0
          } else if (direction === 'end') {
            nextEnabledIndex = enabledTabs.length - 1
          }

          return enabledTabs[nextEnabledIndex]
        },

        activateTab(tabId) {
          if (!tabId) return

          this.activeTab = tabId

          // Update tab states
          this.tabs.forEach(tab => {
            const isActive = tab.dataset.tab === tabId
            tab.setAttribute('aria-selected', isActive.toString())
            tab.setAttribute('tabindex', isActive ? '0' : '-1')

            // Update visual state
            if (isActive) {
              tab.classList.add('bg-white', 'text-gray-900', 'shadow-sm')
              tab.classList.remove('text-gray-600')
            } else {
              tab.classList.remove('bg-white', 'text-gray-900', 'shadow-sm')
              tab.classList.add('text-gray-600')
            }
          })

          // Update panel states
          this.panels.forEach(panel => {
            const isActive = panel.dataset.tab === tabId
            panel.hidden = !isActive
            panel.setAttribute('tabindex', isActive ? '0' : '-1')
          })
        },

        handleClick(event) {
          const tab = event.target.closest('[role="tab"]')
          if (!tab) return

          const tabId = tab.dataset.tab
          if (tabId) {
            this.activateTabWithEvents(tabId)
            tab.focus()
          }
        },

        activateTabWithEvents(tabId) {
          if (this.isControlled) {
            // In controlled mode, trigger LiveView events
            const tab = this.tabs.find(t => t.dataset.tab === tabId)
            if (tab) {
              // Create and dispatch a proper click event that LiveView will handle
              const clickEvent = new MouseEvent('click', {
                bubbles: true,
                cancelable: true,
                view: window
              })
              tab.dispatchEvent(clickEvent)
            }
          } else {
            // In uncontrolled mode, handle locally
            this.activateTab(tabId)
          }
        },

        handleKeyDown(event) {
          const currentTab = event.target
          if (!currentTab || currentTab.getAttribute('role') !== 'tab') return

          const currentIndex = this.tabs.indexOf(currentTab)
          let nextTab

          switch (event.key) {
            case 'ArrowRight':
              event.preventDefault()
              nextTab = this.findNextEnabledTab(currentIndex, 'right')
              break

            case 'ArrowLeft':
              event.preventDefault()
              nextTab = this.findNextEnabledTab(currentIndex, 'left')
              break

            case 'Home':
              event.preventDefault()
              nextTab = this.findNextEnabledTab(currentIndex, 'home')
              break

            case 'End':
              event.preventDefault()
              nextTab = this.findNextEnabledTab(currentIndex, 'end')
              break

            case 'Enter':
            case ' ':
              event.preventDefault()
              // Only activate if current tab is not disabled
              if (!currentTab.hasAttribute('disabled')) {
                const tabId = currentTab.dataset.tab
                this.activateTabWithEvents(tabId)
              }
              return

            default:
              return
          }

          if (nextTab) {
            nextTab.focus()
            // Always activate the tab (either locally or via LiveView)
            this.activateTabWithEvents(nextTab.dataset.tab)
          }
        }
      }
    </script>
    """
  end

  @doc """
  Renders a tab trigger button.
  """
  attr :tab, :string, required: true, doc: "The tab identifier"
  attr :class, :string, default: ""
  attr :tabs_id, :string, default: nil, doc: "The parent tabs component ID for unique element IDs"
  attr :disabled, :boolean, default: false
  attr :rest, :global
  slot :inner_block, required: true

  def tab_trigger(assigns) do
    ~H"""
    <button
      id={if assigns[:tabs_id], do: "#{@tabs_id}-#{@tab}-trigger", else: "#{@tab}-trigger"}
      data-tab={@tab}
      role="tab"
      type="button"
      aria-selected="false"
      aria-disabled={@disabled && "true"}
      disabled={@disabled}
      class={[
        "inline-flex items-center justify-center whitespace-nowrap rounded-sm px-3 py-1.5 text-sm font-medium ring-offset-white transition-all focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-blue-500 focus-visible:ring-offset-2",
        "disabled:pointer-events-none disabled:opacity-50 text-gray-600",
        "data-[state=active]:bg-white data-[state=active]:text-gray-900 data-[state=active]:shadow-sm",
        @class
      ]}
      {@rest}
    >
      {render_slot(@inner_block)}
    </button>
    """
  end

  @doc """
  Renders a tab content panel.
  """
  attr :tab, :string, required: true, doc: "The tab identifier this content belongs to"
  attr :class, :string, default: ""
  attr :tabs_id, :string, default: nil, doc: "The parent tabs component ID for unique element IDs"
  attr :rest, :global
  slot :inner_block, required: true

  def tab_content(assigns) do
    ~H"""
    <div
      id={if assigns[:tabs_id], do: "#{@tabs_id}-#{@tab}-content", else: "#{@tab}-content"}
      data-tab={@tab}
      role="tabpanel"
      tabindex="0"
      hidden
      class={[
        "mt-2 ring-offset-white focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-blue-500 focus-visible:ring-offset-2",
        @class
      ]}
      {@rest}
    >
      {render_slot(@inner_block)}
    </div>
    """
  end
end
