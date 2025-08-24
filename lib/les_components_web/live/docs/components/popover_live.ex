defmodule LesComponentsWeb.Docs.Components.PopoverLive do
  use LesComponentsWeb, :live_view

  import LesComponentsWeb.Components.Preview

  # Compile examples at compile time
  @basic_example compile_component(
                   """
                   <.button popovertarget="basic-popover">Click me</.button>
                   <.popover id="basic-popover">
                     <p class="text-sm">This is a basic popover content.</p>
                   </.popover>
                   """,
                   imports: [
                     LesComponentsWeb.Components.Popover,
                     LesComponentsWeb.Components.Button
                   ]
                 )

  @placements_example compile_component(
                        """
                        <div class="grid grid-cols-3 gap-4 items-center justify-items-center min-h-[300px] p-8">
                          <!-- Top row -->
                          <div>
                            <.button variant="outline" popovertarget="top-left-popover">Top Left</.button>
                            <.popover id="top-left-popover" placement="top left" arrow>
                              <p class="text-sm">Popover positioned on top left with arrow.</p>
                            </.popover>
                          </div>

                          <div>
                            <.button variant="outline" popovertarget="top-popover">Top</.button>
                            <.popover id="top-popover" placement="top" arrow>
                              <p class="text-sm">Popover positioned on top with arrow.</p>
                            </.popover>
                          </div>

                          <div>
                            <.button variant="outline" popovertarget="top-right-popover">Top Right</.button>
                            <.popover id="top-right-popover" placement="top right" arrow>
                              <p class="text-sm">Popover positioned on top right with arrow.</p>
                            </.popover>
                          </div>

                          <!-- Middle row -->
                          <div>
                            <.button variant="outline" popovertarget="left-popover">Center Left</.button>
                            <.popover id="left-popover" placement="center left" arrow>
                              <p class="text-sm">Popover positioned on the left.</p>
                            </.popover>
                          </div>

                          <div class="text-center text-gray-500 text-sm">
                            Click any button
                          </div>

                          <div>
                            <.button variant="outline" popovertarget="right-popover">Center Right</.button>
                            <.popover id="right-popover" placement="center right" arrow>
                              <p class="text-sm">Popover positioned on the right.</p>
                            </.popover>
                          </div>

                          <!-- Bottom row -->
                          <div>
                            <.button variant="outline" popovertarget="bottom-left-popover">Bottom Left</.button>
                            <.popover id="bottom-left-popover" placement="bottom left" arrow>
                              <p class="text-sm">Popover positioned on bottom left with arrow.</p>
                            </.popover>
                          </div>

                          <div>
                            <.button variant="outline" popovertarget="bottom-popover">Bottom</.button>
                            <.popover id="bottom-popover" placement="bottom" arrow>
                              <p class="text-sm">Popover positioned on bottom.</p>
                            </.popover>
                          </div>

                          <div>
                            <.button variant="outline" popovertarget="bottom-right-popover">Bottom Right</.button>
                            <.popover id="bottom-right-popover" placement="bottom right" arrow>
                              <p class="text-sm">Popover positioned on bottom right with arrow.</p>
                            </.popover>
                          </div>
                        </div>
                        """,
                        imports: [
                          LesComponentsWeb.Components.Popover,
                          LesComponentsWeb.Components.Button
                        ]
                      )

  @rich_content_example compile_component(
                          """
                          <div class="flex gap-4 flex-wrap items-center">
                            <div>
                              <.button variant="secondary" popovertarget="rich-content-popover">Rich Content</.button>
                              <.popover id="rich-content-popover" class="w-80" arrow>
                                <div class="space-y-3">
                                  <div class="flex items-center gap-3">
                                    <div class="w-10 h-10 bg-blue-500 rounded-full flex items-center justify-center">
                                      <svg class="w-5 h-5 text-white" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z" />
                                      </svg>
                                    </div>
                                    <div>
                                      <h3 class="font-semibold text-sm">John Doe</h3>
                                      <p class="text-xs text-gray-600">Product Manager</p>
                                    </div>
                                  </div>
                                  <p class="text-sm text-gray-600">
                                    This popover contains rich content with user information and actions.
                                  </p>
                                  <div class="flex gap-2 pt-3 border-t border-gray-200">
                                    <.button size="sm" variant="outline">View Profile</.button>
                                    <.button size="sm" variant="outline">Send Message</.button>
                                  </div>
                                </div>
                              </.popover>
                            </div>
                          </div>
                          """,
                          imports: [
                            LesComponentsWeb.Components.Popover,
                            LesComponentsWeb.Components.Button
                          ]
                        )

  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:popover_action, nil)
     |> assign(:page_title, "Popover Component")
     |> assign(:basic_example, @basic_example)
     |> assign(:placements_example, @placements_example)
     |> assign(:rich_content_example, @rich_content_example)}
  end

  def handle_event("popover_action", %{"action" => action}, socket) do
    action_text =
      case action do
        "save" -> "Saved changes successfully"
        "export" -> "Data exported to CSV"
        "delete" -> "Item deleted"
        _ -> "Unknown action: #{action}"
      end

    {:noreply, assign(socket, :popover_action, action_text)}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={nil}>
      <div class="max-w-6xl mx-auto px-4 py-8">
        <div class="mb-8">
          <h1 class="text-4xl font-bold text-gray-900 mb-4">Popover</h1>
          <p class="text-lg text-gray-600 mb-6">
            Renders popover elements using the native HTML popover API. Use any element with a `popovertarget` attribute to trigger the popover. Supports automatic positioning, keyboard navigation, and light dismissal following shadcn/ui design patterns.
          </p>
        </div>

        <div class="space-y-12">
          <!-- Basic Example -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Basic Example</h2>
            <p class="text-gray-600 mb-6">
              A simple popover element with a button trigger. Any element with `popovertarget` can trigger a popover.
            </p>
            <.preview id="basic-example" example={@basic_example} />
          </section>

    <!-- Placements -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Placements</h2>
            <p class="text-gray-600 mb-6">
              Popovers can be positioned on different sides of the trigger element with optional arrow indicators.
            </p>
            <.preview id="placements-preview" example={@placements_example} />
          </section>

    <!-- Rich Content -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Rich Content</h2>
            <p class="text-gray-600 mb-6">
              Popovers can contain complex layouts including user profiles, forms, and interactive elements.
            </p>
            <.preview id="rich-content-preview" example={@rich_content_example} />
          </section>
        </div>

    <!-- Usage Notes -->
        <div class="mt-12 p-6 bg-blue-50 border border-blue-200 rounded-lg">
          <h3 class="text-lg font-semibold text-blue-900 mb-2">Simple API Design</h3>
          <div class="text-sm text-blue-800 space-y-2">
            <p>
              This component leverages the native HTML popover API which provides:
            </p>
            <ul class="list-disc list-inside space-y-1 ml-4">
              <li>Automatic positioning and collision detection</li>
              <li>Focus management and keyboard navigation</li>
              <li>Light dismissal (clicking outside closes the popover)</li>
              <li>Proper accessibility attributes and screen reader support</li>
              <li>Better performance compared to JavaScript positioning libraries</li>
              <li>Precise positioning with CSS position-area for placement control</li>
            </ul>
            <p class="mt-3">
              <strong>Browser Support:</strong>
              The popover API is supported in modern browsers (Chrome 114+, Firefox 125+, Safari 17+).
              The position-area CSS property is supported in Chrome 125+ and other modern browsers.
              For older browsers, consider using a polyfill or fallback implementation.
            </p>
          </div>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
