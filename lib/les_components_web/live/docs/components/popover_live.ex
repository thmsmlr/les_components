defmodule LesComponentsWeb.Docs.Components.PopoverLive do
  use LesComponentsWeb, :live_view

  import LesComponentsWeb.Components.Preview

  # Compile examples at compile time
  @basic_example compile_component(
                   """
                   <.popover>
                     <.button>Click me</.button>
                     <:content>
                       <p class="text-sm">This is a basic popover with auto-generated IDs!</p>
                     </:content>
                   </.popover>
                   """,
                   imports: [
                     LesComponentsWeb.Components.Popover,
                     LesComponentsWeb.Components.Button
                   ]
                 )

  @share_example compile_component(
                   """
                   <.popover class="w-80">
                     <.button variant="ghost">
                       Share
                     </.button>
                     <:content>
                       <h1 class="text-base text-zinc-700 dark:text-zinc-300 font-semibold mb-1">Share your project</h1>
                       <p class="text-sm text-zinc-500 dark:text-zinc-400 mb-4">You've created a new project. Share it with your team.</p>

                       <div class="space-y-2">
                         <label class="text-xs font-medium text-gray-700 dark:text-gray-300">Project link</label>
                         <div class="flex gap-2">
                           <input
                             type="text"
                             readonly
                             value="https://fluxonui.com"
                             class="flex-1 px-3 py-2 text-sm border border-gray-300 dark:border-gray-600 rounded-md bg-gray-50 dark:bg-gray-700 dark:text-white"
                           />
                           <.button size="sm" variant="outline">
                             Copy
                           </.button>
                         </div>
                       </div>
                     </:content>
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
                          <.popover placement="top">
                            <.button variant="outline">Top</.button>
                            <:content>
                              <p class="text-sm">Popover positioned on top.</p>
                            </:content>
                          </.popover>

                          <.popover placement="top">
                            <.button variant="outline">Top Center</.button>
                            <:content>
                              <p class="text-sm">Popover positioned on top center.</p>
                            </:content>
                          </.popover>

                          <.popover placement="top">
                            <.button variant="outline">Top Right</.button>
                            <:content>
                              <p class="text-sm">Popover positioned on top right.</p>
                            </:content>
                          </.popover>

                          <!-- Middle row -->
                          <.popover placement="center left">
                            <.button variant="outline">Center Left</.button>
                            <:content>
                              <p class="text-sm">Popover positioned on the left.</p>
                            </:content>
                          </.popover>

                          <div class="text-center text-gray-500 text-sm">
                            Click any button
                          </div>

                          <.popover placement="center right">
                            <.button variant="outline">Center Right</.button>
                            <:content>
                              <p class="text-sm">Popover positioned on the right.</p>
                            </:content>
                          </.popover>

                          <!-- Bottom row -->
                          <.popover placement="bottom">
                            <.button variant="outline">Bottom Left</.button>
                            <:content>
                              <p class="text-sm">Popover positioned on bottom left.</p>
                            </:content>
                          </.popover>

                          <.popover>
                            <.button variant="outline">Bottom (default)</.button>
                            <:content>
                              <p class="text-sm">Popover positioned on bottom (default).</p>
                            </:content>
                          </.popover>

                          <.popover placement="bottom">
                            <.button variant="outline">Bottom Right</.button>
                            <:content>
                              <p class="text-sm">Popover positioned on bottom right.</p>
                            </:content>
                          </.popover>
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
                            <.popover class="w-80">
                              <.button variant="secondary">User Profile</.button>
                              <:content>
                                <div class="space-y-3">
                                  <div class="flex items-center gap-3">
                                    <div class="w-10 h-10 bg-blue-500 rounded-full flex items-center justify-center text-white font-semibold">
                                      JD
                                    </div>
                                    <div>
                                      <h3 class="font-semibold text-sm">John Doe</h3>
                                      <p class="text-xs text-gray-600 dark:text-gray-400">Product Manager</p>
                                    </div>
                                  </div>
                                  <p class="text-sm text-gray-600 dark:text-gray-300">
                                    This popover contains rich content with user information and actions.
                                  </p>
                                  <div class="flex gap-2 pt-3 border-t border-gray-200 dark:border-gray-700">
                                    <.button size="sm" variant="outline">View Profile</.button>
                                    <.button size="sm" variant="outline">Send Message</.button>
                                  </div>
                                </div>
                              </:content>
                            </.popover>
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
     |> assign(:page_title, "Popover Component")
     |> assign(:basic_example, @basic_example)
     |> assign(:share_example, @share_example)
     |> assign(:placements_example, @placements_example)
     |> assign(:rich_content_example, @rich_content_example)}
  end

  def render(assigns) do
    ~H"""
    <Layouts.documentation flash={@flash} current_page="popover">
      <div class="max-w-6xl mx-auto">
        <div class="mb-8">
          <h1 class="text-4xl font-bold text-gray-900 dark:text-white mb-4">Popover</h1>
          <p class="text-lg text-gray-600 dark:text-gray-300 mb-6">
            Displays contextual content in a floating container. Uses the native HTML popover API with automatic ID management and trigger connection.
          </p>
        </div>

        <div class="space-y-12">
          <.preview id="basic-example" example={@basic_example} />
          
    <!-- Installation Section -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 dark:text-white mb-4">Installation</h2>
            <div class="space-y-4">
              <p class="text-gray-600 dark:text-gray-300">
                Copy and paste the following code into your project.
              </p>

              <div class="bg-gray-900 text-gray-100 rounded-lg p-4 overflow-x-auto">
                <pre class="text-sm"><code phx-no-curly-interpolation>import LesComponentsWeb.Components.Popover</code></pre>
              </div>
            </div>
          </section>
          
    <!-- Share Example -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 dark:text-white mb-4">Share Example</h2>
            <p class="text-gray-600 dark:text-gray-300 mb-6">
              A practical share popover with form elements and actions.
            </p>
            <.preview id="share-example" example={@share_example} />
          </section>
          
    <!-- Placements -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 dark:text-white mb-4">Placements</h2>
            <p class="text-gray-600 dark:text-gray-300 mb-6">
              Popovers can be positioned on different sides of the trigger element.
            </p>
            <.preview id="placements-preview" example={@placements_example} />
          </section>
          
    <!-- Rich Content -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 dark:text-white mb-4">Rich Content</h2>
            <p class="text-gray-600 dark:text-gray-300 mb-6">
              Popovers can contain complex layouts including user profiles, forms, and interactive elements.
            </p>
            <.preview id="rich-content-preview" example={@rich_content_example} />
          </section>
        </div>
      </div>
    </Layouts.documentation>
    """
  end
end
