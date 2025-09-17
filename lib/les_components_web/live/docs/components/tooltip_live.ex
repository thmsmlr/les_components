defmodule LesComponentsWeb.Docs.Components.TooltipLive do
  use LesComponentsWeb, :live_view

  import LesComponentsWeb.Components.Preview

  # Compile examples at compile time
  @basic_example compile_component(
                   """
                   <.tooltip value="Share">
                     <.button variant="ghost">
                       Share
                     </.button>
                   </.tooltip>
                   """,
                   imports: [
                     LesComponentsWeb.Components.Tooltip,
                     LesComponentsWeb.Components.Button
                   ]
                 )

  @rich_content_example compile_component(
                          """
                          <.tooltip>
                            <.button variant="ghost">Tooltip</.button>

                            <:content>
                              <h4 class="font-semibold">Setup integration</h4>
                              <p>Connect your account to a third-party service.</p>
                            </:content>
                          </.tooltip>
                          """,
                          imports: [
                            LesComponentsWeb.Components.Tooltip,
                            LesComponentsWeb.Components.Button
                          ]
                        )

  @placement_example compile_component(
                       """
                       <div class="grid grid-cols-3 gap-4 items-center justify-items-center min-h-[400px] p-8">
                         <!-- Top row -->
                         <div/>
                         <.tooltip value="Top" placement="top">
                           <.button variant="outline">Top</.button>
                         </.tooltip>
                         <div/>

                         <!-- Center row -->
                         <.tooltip value="Left" placement="left">
                           <.button variant="outline">Left</.button>
                         </.tooltip>
                         <div class="text-center text-gray-500 text-sm">
                           Hover over any button
                         </div>
                         <.tooltip value="Right" placement="right">
                           <.button variant="outline">Right</.button>
                         </.tooltip>

                         <!-- Bottom row -->
                         <div/>
                         <.tooltip value="Bottom" placement="bottom">
                           <.button variant="outline">Bottom</.button>
                         </.tooltip>
                         <div/>
                       </div>
                       """,
                       imports: [
                         LesComponentsWeb.Components.Tooltip,
                         LesComponentsWeb.Components.Button
                       ]
                     )

  @customization_example compile_component(
                           """
                           <div class="flex gap-4 items-center flex-wrap">
                             <.tooltip value="Share" class="bg-blue-600 text-white">
                               <.button variant="ghost">Share</.button>
                             </.tooltip>

                             <.tooltip value="Favorite" class="rounded-full px-4 bg-purple-600 text-white">
                               <.button variant="ghost">Favorite</.button>
                             </.tooltip>

                             <.tooltip value="Download" class="bg-green-600 text-white font-medium text-xs">
                               <.button variant="ghost">Download</.button>
                             </.tooltip>
                           </div>
                           """,
                           imports: [
                             LesComponentsWeb.Components.Tooltip,
                             LesComponentsWeb.Components.Button
                           ]
                         )

  @delay_example compile_component(
                   """
                   <div class="flex gap-4 items-center flex-wrap">
                     <.tooltip value="Default delay (200ms)">
                       <.button variant="outline">Default</.button>
                     </.tooltip>

                     <.tooltip value="Quick (50ms)" delay={50}>
                       <.button variant="outline">Quick</.button>
                     </.tooltip>

                     <.tooltip value="Slow (500ms)" delay={500}>
                       <.button variant="outline">Slow</.button>
                     </.tooltip>

                     <.tooltip value="Very slow (1000ms)" delay={1000}>
                       <.button variant="outline">Very Slow</.button>
                     </.tooltip>
                   </div>
                   """,
                   imports: [
                     LesComponentsWeb.Components.Tooltip,
                     LesComponentsWeb.Components.Button
                   ]
                 )

  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Tooltip Component")
     |> assign(:basic_example, @basic_example)
     |> assign(:rich_content_example, @rich_content_example)
     |> assign(:placement_example, @placement_example)
     |> assign(:customization_example, @customization_example)
     |> assign(:delay_example, @delay_example)}
  end

  def render(assigns) do
    ~H"""
    <Layouts.documentation flash={@flash} current_page="tooltip">
      <div class="space-y-12">
        <section class="space-y-4">
          <h1 class="text-4xl font-bold text-gray-900 dark:text-white">Tooltip</h1>
          <p class="text-lg text-gray-600 dark:text-gray-300">
            A hover-triggered overlay that displays contextual information. Tooltips appear on hover/focus and disappear when the trigger is no longer interacted with.
          </p>
        </section>

        <div class="space-y-12">
          <!-- Basic Example -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 dark:text-white mb-4">Basic Usage</h2>
            <p class="text-gray-600 dark:text-gray-300 mb-6">
              Use <code class="px-2 py-1 bg-gray-100 dark:bg-gray-800 rounded">value</code>
              for simple text and wrap the trigger inside <code class="px-2 py-1 bg-gray-100 dark:bg-gray-800 rounded">&lt;.tooltip&gt;</code>.
            </p>
            <.preview id="basic-example" example={@basic_example} />
          </section>
          
    <!-- Installation Section -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 dark:text-white mb-4">Installation</h2>
            <div class="space-y-4">
              <p class="text-gray-600 dark:text-gray-300">
                Copy and paste the following code into your project.
              </p>

              <div class="bg-gray-900 text-gray-100 rounded-lg p-4 overflow-x-auto">
                <pre class="text-sm"><code phx-no-curly-interpolation>import LesComponentsWeb.Components.Tooltip</code></pre>
              </div>
            </div>
          </section>
          
    <!-- Rich Content Example -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 dark:text-white mb-4">Rich Content</h2>
            <p class="text-gray-600 dark:text-gray-300 mb-6">
              Use the <code class="px-2 py-1 bg-gray-100 dark:bg-gray-800 rounded">:content</code>
              slot for headings, paragraphs, images, etc.
            </p>
            <.preview id="rich-content-example" example={@rich_content_example} />
          </section>
          
    <!-- Placement -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 dark:text-white mb-4">Placement</h2>
            <p class="text-gray-600 dark:text-gray-300 mb-6">
              Position the tooltip relative to the trigger with <code class="px-2 py-1 bg-gray-100 dark:bg-gray-800 rounded">placement</code>.
            </p>
            <.preview id="placement-preview" example={@placement_example} />
          </section>
          
    <!-- Customization -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 dark:text-white mb-4">Customization</h2>
            <p class="text-gray-600 dark:text-gray-300 mb-6">
              Style the tooltip surface with utility classes via <code class="px-2 py-1 bg-gray-100 dark:bg-gray-800 rounded">class</code>.
            </p>
            <.preview id="customization-preview" example={@customization_example} />
          </section>
          
    <!-- Delay -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 dark:text-white mb-4">Delay</h2>
            <p class="text-gray-600 dark:text-gray-300 mb-6">
              Delay the tooltip appearance in milliseconds with <code class="px-2 py-1 bg-gray-100 dark:bg-gray-800 rounded">delay</code>.
            </p>
            <.preview id="delay-preview" example={@delay_example} />
          </section>
        </div>
      </div>
    </Layouts.documentation>
    """
  end
end
