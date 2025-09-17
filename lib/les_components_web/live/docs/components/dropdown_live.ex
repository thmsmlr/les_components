defmodule LesComponentsWeb.Docs.Components.DropdownLive do
  use LesComponentsWeb, :live_view

  # Compiled examples import the dropdown component directly
  import LesComponentsWeb.Components.Preview

  # Compile all examples at compile time with dropdown imports
  @main_example compile_component(
                  """
                    <div class="flex justify-center gap-4 flex-wrap">
                      <%= if @selected_item do %>
                        <div class="w-full mb-4 p-3 bg-green-50 border border-green-200 rounded-md">
                          <p class="text-sm text-green-800">
                            <strong>Selected:</strong> <%= @selected_item %>
                          </p>
                        </div>
                      <% end %>

                      <.dropdown label="Open menu">
                        <.dropdown_item phx-click="item_selected" phx-value-item="Profile">
                          Profile
                        </.dropdown_item>
                        <.dropdown_item phx-click="item_selected" phx-value-item="Settings">
                          Settings
                        </.dropdown_item>
                        <.dropdown_item phx-click="item_selected" phx-value-item="Billing">
                          Billing
                        </.dropdown_item>
                        <.dropdown_separator />
                        <.dropdown_item phx-click="item_selected" phx-value-item="Team">
                          Team
                        </.dropdown_item>
                        <.dropdown_separator />
                        <.dropdown_item phx-click="item_selected" phx-value-item="Logout">
                          Logout
                        </.dropdown_item>
                      </.dropdown>
                    </div>
                  """,
                  imports: [LesComponentsWeb.Components.Dropdown]
                )

  @simple_example compile_component(
                    """
                      <.dropdown label="Options">
                        <.dropdown_item>Edit</.dropdown_item>
                        <.dropdown_item>Delete</.dropdown_item>
                        <.dropdown_separator />
                        <.dropdown_item disabled>Archive</.dropdown_item>
                      </.dropdown>
                    """,
                    imports: [LesComponentsWeb.Components.Dropdown]
                  )

  @custom_trigger_example compile_component(
                            """
                              <.dropdown>
                                <:trigger>
                                  <.button variant="primary" color="blue">
                                    User Menu
                                  </.button>
                                </:trigger>
                                <.dropdown_item>Profile</.dropdown_item>
                                <.dropdown_item>Settings</.dropdown_item>
                                <.dropdown_separator />
                                <.dropdown_item>Logout</.dropdown_item>
                              </.dropdown>
                            """,
                            imports: [
                              LesComponentsWeb.Components.Dropdown,
                              LesComponentsWeb.Components.Button
                            ]
                          )

  @event_handlers_example compile_component(
                            """
                              <.dropdown label="Actions">
                                <.dropdown_item phx-click="edit" phx-value-id="123">
                                  Edit
                                </.dropdown_item>
                                <.dropdown_item phx-click="delete" phx-value-id="123">
                                  Delete
                                </.dropdown_item>
                              </.dropdown>
                            """,
                            imports: [LesComponentsWeb.Components.Dropdown]
                          )

  @links_example compile_component(
                   """
                     <.dropdown label="Navigation">
                       <.dropdown_item href="/profile">Profile</.dropdown_item>
                       <.dropdown_item href="/settings">Settings</.dropdown_item>
                       <.dropdown_separator />
                       <.dropdown_item href="/logout">Logout</.dropdown_item>
                     </.dropdown>
                   """,
                   imports: [LesComponentsWeb.Components.Dropdown]
                 )

  @disabled_example compile_component(
                      """
                        <.dropdown label="Options">
                          <.dropdown_item>Available Action</.dropdown_item>
                          <.dropdown_item disabled>Disabled Action</.dropdown_item>
                        </.dropdown>
                      """,
                      imports: [LesComponentsWeb.Components.Dropdown]
                    )

  def mount(_params, _session, socket) do
    {:ok,
     assign(socket,
       selected_item: nil,
       main_example: @main_example,
       simple_example: @simple_example,
       custom_trigger_example: @custom_trigger_example,
       event_handlers_example: @event_handlers_example,
       links_example: @links_example,
       disabled_example: @disabled_example
     )}
  end

  def handle_event("item_selected", %{"item" => item}, socket) do
    {:noreply, assign(socket, selected_item: item)}
  end

  def render(assigns) do
    ~H"""
    <Layouts.documentation flash={@flash} current_page="dropdown">
      <div class="max-w-4xl mx-auto p-6 space-y-8">
        <div class="space-y-2">
          <h1 class="text-3xl font-bold tracking-tight">Dropdown</h1>
          <p class="text-lg text-muted-foreground">
            Displays a menu to the user — such as a set of actions or functions — triggered by a button. Uses automatic ID management and trigger connection.
          </p>
        </div>
        
    <!-- Examples Section -->
        <section class="space-y-4">
          <h2 class="text-2xl font-semibold tracking-tight">Examples</h2>

          <.preview
            id="dropdown-examples"
            example={@main_example}
            props={%{selected_item: @selected_item}}
          />
        </section>
        
    <!-- Installation Section -->
        <section class="space-y-4">
          <h2 class="text-2xl font-semibold tracking-tight">Installation</h2>
          <div class="space-y-4">
            <p class="text-gray-600">
              Copy and paste the following code into your project.
            </p>

            <div class="bg-gray-900 text-gray-100 rounded-lg p-4 overflow-x-auto">
              <pre class="text-sm"><code phx-no-curly-interpolation>import LesComponentsWeb.Components.Dropdown</code></pre>
            </div>

            <div class="bg-blue-50 border border-blue-200 rounded-lg p-4">
              <p class="text-sm text-blue-800">
                <strong>Auto-ID Management:</strong>
                This component automatically generates IDs and connects triggers to content using JavaScript hooks. No manual ID management required!
              </p>
            </div>
          </div>
        </section>
        
    <!-- Usage Section -->
        <section class="space-y-6">
          <h2 class="text-2xl font-semibold tracking-tight">Usage</h2>
          
    <!-- Simple Usage with Label -->
          <div class="space-y-4">
            <h3 class="text-xl font-medium">Simple Usage (Label)</h3>
            <p class="text-sm text-gray-600">
              Use the <code class="bg-gray-100 px-1 rounded">label</code>
              attribute for a quick dropdown with default styling.
            </p>
            <.preview id="simple-usage" example={@simple_example} />
          </div>
          
    <!-- Custom Trigger Button -->
          <div class="space-y-4">
            <h3 class="text-xl font-medium">Custom Trigger Button</h3>
            <p class="text-sm text-gray-600">
              Use the <code class="bg-gray-100 px-1 rounded">:trigger</code>
              slot for full control over the button appearance. No need to pass attributes!
            </p>
            <.preview id="custom-trigger" example={@custom_trigger_example} />

            <div class="bg-green-50 border border-green-200 rounded-lg p-4">
              <p class="text-sm text-green-800">
                <strong>Simplified API:</strong>
                The trigger connection is handled automatically. Just define your custom button without worrying about popover attributes.
              </p>
            </div>
          </div>
          
    <!-- With Event Handlers -->
          <div class="space-y-4">
            <h3 class="text-xl font-medium">With Event Handlers</h3>
            <.preview id="event-handlers" example={@event_handlers_example} />
          </div>
          
    <!-- With Links -->
          <div class="space-y-4">
            <h3 class="text-xl font-medium">With Links</h3>
            <.preview id="links" example={@links_example} />
          </div>
          
    <!-- Disabled Items -->
          <div class="space-y-4">
            <h3 class="text-xl font-medium">Disabled Items</h3>
            <.preview id="disabled-items" example={@disabled_example} />
          </div>
        </section>
        
    <!-- API Reference -->
        <section class="space-y-6">
          <h2 class="text-2xl font-semibold tracking-tight">API Reference</h2>
          
    <!-- Dropdown Component -->
          <div class="space-y-4">
            <h3 class="text-xl font-medium">Dropdown</h3>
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
                    <td class="px-4 py-3 text-gray-600">""</td>
                    <td class="px-4 py-3 text-gray-600">
                      Optional ID for the hook container (auto-generated if not provided)
                    </td>
                  </tr>
                  <tr class="bg-gray-50">
                    <td class="px-4 py-3 font-mono text-sm">label</td>
                    <td class="px-4 py-3 text-gray-600">string</td>
                    <td class="px-4 py-3 text-gray-600">nil</td>
                    <td class="px-4 py-3 text-gray-600">Creates a default button with this text</td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>
        </section>
        
    <!-- Accessibility -->
        <section class="space-y-4">
          <h2 class="text-2xl font-semibold tracking-tight">Accessibility</h2>
          <div class="prose max-w-none text-gray-600">
            <ul class="space-y-2">
              <li>• Uses native Popover API for proper focus management</li>
              <li>• Automatic ID generation and trigger connection</li>
              <li>• Automatic click-outside-to-close behavior</li>
              <li>• Escape key support built-in</li>
              <li>• Semantic roles (menu, menuitem, separator)</li>
              <li>• Proper ARIA attributes (aria-haspopup, aria-expanded)</li>
              <li>• Keyboard navigation ready</li>
            </ul>
          </div>
        </section>
      </div>
    </Layouts.documentation>
    """
  end
end
