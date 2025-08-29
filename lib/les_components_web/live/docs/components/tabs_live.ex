defmodule LesComponentsWeb.Docs.Components.TabsLive do
  use LesComponentsWeb, :live_view

  import LesComponentsWeb.Components.Tabs

  def mount(_params, _session, socket) do
    {:ok, assign(socket, current_tab: "account", notification_count: 3)}
  end

  def handle_event("switch_tab", %{"tab" => tab}, socket) do
    {:noreply, assign(socket, current_tab: tab)}
  end

  def handle_event("increment_notifications", _params, socket) do
    {:noreply, assign(socket, notification_count: socket.assigns.notification_count + 1)}
  end

  def render(assigns) do
    ~H"""
    <Layouts.documentation flash={@flash} current_page="tabs">
      <div class="max-w-4xl mx-auto p-6 space-y-8">
        <div class="space-y-2">
          <h1 class="text-3xl font-bold tracking-tight">Tabs</h1>
          <p class="text-lg text-muted-foreground">
            A set of layered sections of content—known as tab panels—that are displayed one at a time.
          </p>
        </div>
        
    <!-- Preview Section -->
        <section class="space-y-4">
          <h2 class="text-2xl font-semibold tracking-tight">Preview</h2>
          <div class="border rounded-lg p-6">
            <div class="space-y-6">
              <!-- Basic Tabs -->
              <div>
                <h3 class="text-lg font-medium mb-4">Basic Tabs</h3>
                <.tabs id="basic-tabs" default_tab="account">
                  <:tab_list>
                    <.tab_trigger tab="account">Account</.tab_trigger>
                    <.tab_trigger tab="password">Password</.tab_trigger>
                    <.tab_trigger tab="notifications" disabled>Disabled</.tab_trigger>
                  </:tab_list>

                  <.tab_content tab="account">
                    <div class="space-y-4">
                      <h3 class="text-lg font-semibold">Account Settings</h3>
                      <p class="text-sm text-gray-600">
                        Make changes to your account here. Click save when you're done.
                      </p>
                      <div class="space-y-2">
                        <label class="text-sm font-medium">Name</label>
                        <input
                          type="text"
                          value="John Doe"
                          class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                        />
                      </div>
                      <div class="space-y-2">
                        <label class="text-sm font-medium">Email</label>
                        <input
                          type="email"
                          value="john@example.com"
                          class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                        />
                      </div>
                      <button class="px-4 py-2 bg-blue-600 text-white text-sm rounded-md hover:bg-blue-700">
                        Save Changes
                      </button>
                    </div>
                  </.tab_content>

                  <.tab_content tab="password">
                    <div class="space-y-4">
                      <h3 class="text-lg font-semibold">Change Password</h3>
                      <p class="text-sm text-gray-600">
                        Change your password here. After saving, you'll be logged out.
                      </p>
                      <div class="space-y-2">
                        <label class="text-sm font-medium">Current Password</label>
                        <input
                          type="password"
                          class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                        />
                      </div>
                      <div class="space-y-2">
                        <label class="text-sm font-medium">New Password</label>
                        <input
                          type="password"
                          class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                        />
                      </div>
                      <button class="px-4 py-2 bg-blue-600 text-white text-sm rounded-md hover:bg-blue-700">
                        Update Password
                      </button>
                    </div>
                  </.tab_content>

                  <.tab_content tab="notifications">
                    <div class="space-y-4">
                      <h3 class="text-lg font-semibold">Notification Preferences</h3>
                      <p class="text-sm text-gray-600">
                        Configure how you receive notifications.
                      </p>
                    </div>
                  </.tab_content>
                </.tabs>
              </div>
              
    <!-- Controlled Tabs -->
              <div>
                <h3 class="text-lg font-medium mb-4">Controlled Tabs (with LiveView state)</h3>
                <.tabs id="controlled-tabs" active_tab={@current_tab}>
                  <:tab_list>
                    <.tab_trigger tab="account" phx-click="switch_tab" phx-value-tab="account">
                      Account
                    </.tab_trigger>
                    <.tab_trigger
                      tab="notifications"
                      phx-click="switch_tab"
                      phx-value-tab="notifications"
                    >
                      Notifications
                      <span class="ml-1 px-1.5 py-0.5 text-xs bg-red-500 text-white rounded-full">
                        {@notification_count}
                      </span>
                    </.tab_trigger>
                    <.tab_trigger tab="billing" phx-click="switch_tab" phx-value-tab="billing">
                      Billing
                    </.tab_trigger>
                  </:tab_list>

                  <.tab_content tab="account">
                    <div class="space-y-4">
                      <h3 class="text-lg font-semibold">Account Overview</h3>
                      <p class="text-sm text-gray-600">
                        Current tab: <strong>{@current_tab}</strong>
                      </p>
                      <p class="text-sm text-gray-600">
                        This tab's state is controlled by the LiveView.
                        Tab switching triggers LiveView events.
                      </p>
                    </div>
                  </.tab_content>

                  <.tab_content tab="notifications">
                    <div class="space-y-4">
                      <h3 class="text-lg font-semibold">Notifications</h3>
                      <p class="text-sm text-gray-600">
                        You have {@notification_count} unread notifications.
                      </p>
                      <button
                        phx-click="increment_notifications"
                        class="px-4 py-2 bg-green-600 text-white text-sm rounded-md hover:bg-green-700"
                      >
                        Add Notification
                      </button>
                    </div>
                  </.tab_content>

                  <.tab_content tab="billing">
                    <div class="space-y-4">
                      <h3 class="text-lg font-semibold">Billing Information</h3>
                      <p class="text-sm text-gray-600">
                        Manage your billing and subscription details.
                      </p>
                      <div class="p-4 bg-gray-50 rounded-md">
                        <p class="text-sm">Current Plan: <strong>Pro</strong></p>
                        <p class="text-sm">Next Billing: <strong>Jan 15, 2024</strong></p>
                      </div>
                    </div>
                  </.tab_content>
                </.tabs>
              </div>
            </div>
          </div>
        </section>
        
    <!-- Installation Section -->
        <section class="space-y-4">
          <h2 class="text-2xl font-semibold tracking-tight">Installation</h2>
          <div class="space-y-4">
            <p class="text-gray-600">
              Copy and paste the following code into your project.
            </p>

            <div class="bg-gray-900 text-gray-100 rounded-lg p-4 overflow-x-auto">
              <pre class="text-sm"><code phx-no-curly-interpolation># Add to your module
    import LesComponentsWeb.Components.Tabs</code></pre>
            </div>

            <div class="bg-blue-50 border border-blue-200 rounded-lg p-4">
              <p class="text-sm text-blue-800">
                <strong>Accessibility First:</strong>
                This component follows WAI-ARIA tab panel patterns with full keyboard navigation support.
              </p>
            </div>
          </div>
        </section>
        
    <!-- Usage Section -->
        <section class="space-y-6">
          <h2 class="text-2xl font-semibold tracking-tight">Usage</h2>
          
    <!-- Basic Usage -->
          <div class="space-y-4">
            <h3 class="text-xl font-medium">Basic Usage</h3>
            <p class="text-sm text-gray-600">
              Create tabs with uncontrolled state for simple use cases.
            </p>
            <div class="bg-gray-900 text-gray-100 rounded-lg p-4 overflow-x-auto">
              <pre class="text-sm"><code phx-no-curly-interpolation><.tabs id="my-tabs" default_tab="tab1">
    <:tab_list>
    <.tab_trigger tab="tab1">General</.tab_trigger>
    <.tab_trigger tab="tab2">Privacy</.tab_trigger>
    <.tab_trigger tab="tab3">Security</.tab_trigger>
    </:tab_list>

    <.tab_content tab="tab1">
    <h3>General Settings</h3>
    <p>General content here...</p>
    </.tab_content>

    <.tab_content tab="tab2">
    <h3>Privacy Settings</h3>
    <p>Privacy content here...</p>
    </.tab_content>

    <.tab_content tab="tab3">
    <h3>Security Settings</h3>
    <p>Security content here...</p>
    </.tab_content>
    </.tabs></code></pre>
            </div>
          </div>
          
    <!-- Controlled State -->
          <div class="space-y-4">
            <h3 class="text-xl font-medium">Controlled State</h3>
            <p class="text-sm text-gray-600">
              Use <code>active_tab</code> assign for controlled behavior with LiveView events.
            </p>
            <div class="bg-gray-900 text-gray-100 rounded-lg p-4 overflow-x-auto">
              <pre class="text-sm"><code phx-no-curly-interpolation># In your LiveView
    def mount(_params, _session, socket) do
    {:ok, assign(socket, current_tab: "overview")}
    end

    def handle_event("switch_tab", %{"tab" => tab}, socket) do
    {:noreply, assign(socket, current_tab: tab)}
    end

    # In your template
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
    </.tabs></code></pre>
            </div>
          </div>
          
    <!-- Disabled Tabs -->
          <div class="space-y-4">
            <h3 class="text-xl font-medium">Disabled Tabs</h3>
            <div class="bg-gray-900 text-gray-100 rounded-lg p-4 overflow-x-auto">
              <pre class="text-sm"><code phx-no-curly-interpolation><.tab_trigger tab="disabled-tab" disabled>
    Disabled Tab
    </.tab_trigger></code></pre>
            </div>
          </div>
          
    <!-- With Badges/Indicators -->
          <div class="space-y-4">
            <h3 class="text-xl font-medium">With Badges/Indicators</h3>
            <div class="bg-gray-900 text-gray-100 rounded-lg p-4 overflow-x-auto">
              <pre class="text-sm"><code phx-no-curly-interpolation><.tab_trigger tab="notifications">
    Notifications
    <span class="ml-1 px-1.5 py-0.5 text-xs bg-red-500 text-white rounded-full">
    {@notification_count}
    </span>
    </.tab_trigger></code></pre>
            </div>
          </div>
        </section>
        
    <!-- API Reference -->
        <section class="space-y-6">
          <h2 class="text-2xl font-semibold tracking-tight">API Reference</h2>
          
    <!-- Tabs Component -->
          <div class="space-y-4">
            <h3 class="text-xl font-medium">Tabs</h3>
            <div class="border rounded-lg overflow-hidden">
              <table class="w-full text-sm">
                <thead class="bg-gray-50">
                  <tr>
                    <th class="px-4 py-3 text-left font-medium text-gray-900">Prop</th>
                    <th class="px-4 py-3 text-left font-medium text-gray-900">Type</th>
                    <th class="px-4 py-3 text-left font-medium text-gray-900">Default</th>
                    <th class="px-4 py-3 text-left font-medium text-gray-900">Description</th>
                  </tr>
                </thead>
                <tbody class="divide-y divide-gray-200">
                  <tr>
                    <td class="px-4 py-3 font-mono text-sm">id</td>
                    <td class="px-4 py-3 text-gray-600">string</td>
                    <td class="px-4 py-3 text-red-600">required</td>
                    <td class="px-4 py-3 text-gray-600">Unique identifier for the tabs</td>
                  </tr>
                  <tr class="bg-gray-50">
                    <td class="px-4 py-3 font-mono text-sm">active_tab</td>
                    <td class="px-4 py-3 text-gray-600">string</td>
                    <td class="px-4 py-3 text-gray-600">nil</td>
                    <td class="px-4 py-3 text-gray-600">
                      Controls which tab is active (controlled mode)
                    </td>
                  </tr>
                  <tr>
                    <td class="px-4 py-3 font-mono text-sm">default_tab</td>
                    <td class="px-4 py-3 text-gray-600">string</td>
                    <td class="px-4 py-3 text-gray-600">nil</td>
                    <td class="px-4 py-3 text-gray-600">Default active tab (uncontrolled mode)</td>
                  </tr>
                  <tr class="bg-gray-50">
                    <td class="px-4 py-3 font-mono text-sm">class</td>
                    <td class="px-4 py-3 text-gray-600">string</td>
                    <td class="px-4 py-3 text-gray-600">""</td>
                    <td class="px-4 py-3 text-gray-600">Additional CSS classes</td>
                  </tr>
                  <tr>
                    <td class="px-4 py-3 font-mono text-sm">rest</td>
                    <td class="px-4 py-3 text-gray-600">global</td>
                    <td class="px-4 py-3 text-gray-600">-</td>
                    <td class="px-4 py-3 text-gray-600">Any additional HTML attributes</td>
                  </tr>
                </tbody>
              </table>
            </div>

            <h4 class="text-lg font-medium">Slots</h4>
            <div class="border rounded-lg overflow-hidden">
              <table class="w-full text-sm">
                <thead class="bg-gray-50">
                  <tr>
                    <th class="px-4 py-3 text-left font-medium text-gray-900">Slot</th>
                    <th class="px-4 py-3 text-left font-medium text-gray-900">Required</th>
                    <th class="px-4 py-3 text-left font-medium text-gray-900">Description</th>
                  </tr>
                </thead>
                <tbody class="divide-y divide-gray-200">
                  <tr>
                    <td class="px-4 py-3 font-mono text-sm">tab_list</td>
                    <td class="px-4 py-3 text-green-600 font-medium">Yes</td>
                    <td class="px-4 py-3 text-gray-600">Contains the tab trigger buttons</td>
                  </tr>
                  <tr class="bg-gray-50">
                    <td class="px-4 py-3 font-mono text-sm">inner_block</td>
                    <td class="px-4 py-3 text-green-600 font-medium">Yes</td>
                    <td class="px-4 py-3 text-gray-600">Contains the tab content panels</td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>
          
    <!-- Tab Trigger Component -->
          <div class="space-y-4">
            <h3 class="text-xl font-medium">Tab Trigger</h3>
            <div class="border rounded-lg overflow-hidden">
              <table class="w-full text-sm">
                <thead class="bg-gray-50">
                  <tr>
                    <th class="px-4 py-3 text-left font-medium text-gray-900">Prop</th>
                    <th class="px-4 py-3 text-left font-medium text-gray-900">Type</th>
                    <th class="px-4 py-3 text-left font-medium text-gray-900">Default</th>
                    <th class="px-4 py-3 text-left font-medium text-gray-900">Description</th>
                  </tr>
                </thead>
                <tbody class="divide-y divide-gray-200">
                  <tr>
                    <td class="px-4 py-3 font-mono text-sm">tab</td>
                    <td class="px-4 py-3 text-gray-600">string</td>
                    <td class="px-4 py-3 text-red-600">required</td>
                    <td class="px-4 py-3 text-gray-600">The tab identifier</td>
                  </tr>
                  <tr class="bg-gray-50">
                    <td class="px-4 py-3 font-mono text-sm">class</td>
                    <td class="px-4 py-3 text-gray-600">string</td>
                    <td class="px-4 py-3 text-gray-600">""</td>
                    <td class="px-4 py-3 text-gray-600">Additional CSS classes</td>
                  </tr>
                  <tr>
                    <td class="px-4 py-3 font-mono text-sm">disabled</td>
                    <td class="px-4 py-3 text-gray-600">boolean</td>
                    <td class="px-4 py-3 text-gray-600">false</td>
                    <td class="px-4 py-3 text-gray-600">Whether the tab is disabled</td>
                  </tr>
                  <tr class="bg-gray-50">
                    <td class="px-4 py-3 font-mono text-sm">rest</td>
                    <td class="px-4 py-3 text-gray-600">global</td>
                    <td class="px-4 py-3 text-gray-600">-</td>
                    <td class="px-4 py-3 text-gray-600">Any additional HTML attributes</td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>
          
    <!-- Tab Content Component -->
          <div class="space-y-4">
            <h3 class="text-xl font-medium">Tab Content</h3>
            <div class="border rounded-lg overflow-hidden">
              <table class="w-full text-sm">
                <thead class="bg-gray-50">
                  <tr>
                    <th class="px-4 py-3 text-left font-medium text-gray-900">Prop</th>
                    <th class="px-4 py-3 text-left font-medium text-gray-900">Type</th>
                    <th class="px-4 py-3 text-left font-medium text-gray-900">Default</th>
                    <th class="px-4 py-3 text-left font-medium text-gray-900">Description</th>
                  </tr>
                </thead>
                <tbody class="divide-y divide-gray-200">
                  <tr>
                    <td class="px-4 py-3 font-mono text-sm">tab</td>
                    <td class="px-4 py-3 text-gray-600">string</td>
                    <td class="px-4 py-3 text-red-600">required</td>
                    <td class="px-4 py-3 text-gray-600">
                      The tab identifier this content belongs to
                    </td>
                  </tr>
                  <tr class="bg-gray-50">
                    <td class="px-4 py-3 font-mono text-sm">class</td>
                    <td class="px-4 py-3 text-gray-600">string</td>
                    <td class="px-4 py-3 text-gray-600">""</td>
                    <td class="px-4 py-3 text-gray-600">Additional CSS classes</td>
                  </tr>
                  <tr>
                    <td class="px-4 py-3 font-mono text-sm">rest</td>
                    <td class="px-4 py-3 text-gray-600">global</td>
                    <td class="px-4 py-3 text-gray-600">-</td>
                    <td class="px-4 py-3 text-gray-600">Any additional HTML attributes</td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>
        </section>
        
    <!-- Keyboard Navigation -->
        <section class="space-y-4">
          <h2 class="text-2xl font-semibold tracking-tight">Keyboard Navigation</h2>
          <div class="border rounded-lg p-6">
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
              <div>
                <h4 class="font-medium mb-2">Navigation</h4>
                <ul class="text-sm text-gray-600 space-y-1">
                  <li>
                    <kbd class="bg-gray-100 px-1.5 py-0.5 rounded text-xs">←/→</kbd>
                    Navigate between tabs
                  </li>
                  <li>
                    <kbd class="bg-gray-100 px-1.5 py-0.5 rounded text-xs">Home</kbd> Go to first tab
                  </li>
                  <li>
                    <kbd class="bg-gray-100 px-1.5 py-0.5 rounded text-xs">End</kbd> Go to last tab
                  </li>
                </ul>
              </div>
              <div>
                <h4 class="font-medium mb-2">Activation</h4>
                <ul class="text-sm text-gray-600 space-y-1">
                  <li>
                    <kbd class="bg-gray-100 px-1.5 py-0.5 rounded text-xs">Enter</kbd>
                    Activate focused tab
                  </li>
                  <li>
                    <kbd class="bg-gray-100 px-1.5 py-0.5 rounded text-xs">Space</kbd>
                    Activate focused tab
                  </li>
                  <li>
                    <kbd class="bg-gray-100 px-1.5 py-0.5 rounded text-xs">Tab</kbd>
                    Move focus to tab content
                  </li>
                </ul>
              </div>
            </div>
          </div>
        </section>
        
    <!-- Accessibility -->
        <section class="space-y-4">
          <h2 class="text-2xl font-semibold tracking-tight">Accessibility</h2>
          <div class="prose max-w-none text-gray-600">
            <ul class="space-y-2">
              <li>• Follows WAI-ARIA tab panel pattern</li>
              <li>• Full keyboard navigation support</li>
              <li>• Proper focus management and visual indicators</li>
              <li>• Screen reader compatible with proper roles and labels</li>
              <li>• Automatic roving tabindex for tab navigation</li>
              <li>• ARIA relationships between tabs and panels</li>
            </ul>
          </div>
        </section>
        
    <!-- Implementation Notes -->
        <section class="space-y-4">
          <h2 class="text-2xl font-semibold tracking-tight">Implementation Notes</h2>
          <div class="prose max-w-none text-gray-600">
            <h4 class="font-medium">Controlled vs Uncontrolled</h4>
            <ul class="space-y-2 mb-4">
              <li>• Use <code>default_tab</code> for simple, self-contained tabs</li>
              <li>• Use <code>active_tab</code> when you need to control tab state from LiveView</li>
              <li>
                • Controlled mode is useful for deep linking, URL synchronization, or complex state management
              </li>
            </ul>

            <h4 class="font-medium">Styling</h4>
            <ul class="space-y-2">
              <li>• Uses CSS utility classes for easy customization</li>
              <li>• Tab activation styles are applied programmatically via JavaScript</li>
              <li>• Supports both light and dark themes via CSS custom properties</li>
            </ul>
          </div>
        </section>
      </div>
    </Layouts.documentation>
    """
  end
end
