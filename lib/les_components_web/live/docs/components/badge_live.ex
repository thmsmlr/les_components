defmodule LesComponentsWeb.Docs.Components.BadgeLive do
  use LesComponentsWeb, :live_view

  import LesComponentsWeb.Components.Preview

  # Compile all examples at compile time with badge imports
  @simple_example compile_component(
                    """
                    <.badge>Default Badge</.badge>
                    """,
                    imports: [LesComponentsWeb.Components.Badge]
                  )

  @variants_example compile_component(
                      """
                      <div class="flex gap-4 flex-wrap items-center">
                        <.badge variant="default">Default</.badge>
                        <.badge variant="primary">Primary</.badge>
                        <.badge variant="success">Success</.badge>
                        <.badge variant="warning">Warning</.badge>
                        <.badge variant="danger">Danger</.badge>
                      </div>
                      """,
                      imports: [LesComponentsWeb.Components.Badge]
                    )

  @styles_example compile_component(
                    """
                    <div class="space-y-6">
                      <div>
                        <h4 class="text-sm font-medium text-gray-700 mb-3">Bordered Style</h4>
                        <div class="flex gap-3 flex-wrap items-center">
                          <.badge style="bordered" variant="default">Default</.badge>
                          <.badge style="bordered" variant="primary">Primary</.badge>
                          <.badge style="bordered" variant="success">Success</.badge>
                          <.badge style="bordered" variant="warning">Warning</.badge>
                          <.badge style="bordered" variant="danger">Danger</.badge>
                        </div>
                      </div>
                      
                      <div>
                        <h4 class="text-sm font-medium text-gray-700 mb-3">Flat Style</h4>
                        <div class="flex gap-3 flex-wrap items-center">
                          <.badge style="flat" variant="default">Default</.badge>
                          <.badge style="flat" variant="primary">Primary</.badge>
                          <.badge style="flat" variant="success">Success</.badge>
                          <.badge style="flat" variant="warning">Warning</.badge>
                          <.badge style="flat" variant="danger">Danger</.badge>
                        </div>
                      </div>
                    </div>
                    """,
                    imports: [LesComponentsWeb.Components.Badge]
                  )

  @shapes_example compile_component(
                    """
                    <div class="space-y-6">
                      <div>
                        <h4 class="text-sm font-medium text-gray-700 mb-3">Default Shape</h4>
                        <div class="flex gap-3 flex-wrap items-center">
                          <.badge variant="primary">Regular Badge</.badge>
                          <.badge variant="success">Active</.badge>
                          <.badge variant="warning">Pending</.badge>
                        </div>
                      </div>
                      
                      <div>
                        <h4 class="text-sm font-medium text-gray-700 mb-3">Pill Shape</h4>
                        <div class="flex gap-3 flex-wrap items-center">
                          <.badge shape="pill" variant="primary">Pill Badge</.badge>
                          <.badge shape="pill" variant="success">Ready</.badge>
                          <.badge shape="pill" variant="warning">Queued</.badge>
                        </div>
                      </div>
                    </div>
                    """,
                    imports: [LesComponentsWeb.Components.Badge]
                  )

  @with_dot_example compile_component(
                      """
                      <div class="space-y-6">
                        <div>
                          <h4 class="text-sm font-medium text-gray-700 mb-3">With Status Dots</h4>
                          <div class="flex gap-3 flex-wrap items-center">
                            <.badge dot variant="default">Pending</.badge>
                            <.badge dot variant="primary">New</.badge>
                            <.badge dot variant="success">Online</.badge>
                            <.badge dot variant="warning">Away</.badge>
                            <.badge dot variant="danger">Offline</.badge>
                          </div>
                        </div>
                        
                        <div>
                          <h4 class="text-sm font-medium text-gray-700 mb-3">Pill Shape with Dots</h4>
                          <div class="flex gap-3 flex-wrap items-center">
                            <.badge dot shape="pill" variant="primary">Live</.badge>
                            <.badge dot shape="pill" variant="success">Connected</.badge>
                            <.badge dot shape="pill" variant="warning">Busy</.badge>
                            <.badge dot shape="pill" variant="danger">Error</.badge>
                          </div>
                        </div>
                        
                        <div>
                          <h4 class="text-sm font-medium text-gray-700 mb-3">Custom Dot Colors</h4>
                          <div class="flex gap-3 flex-wrap items-center">
                            <.badge dot dot_color="bg-blue-500" variant="default">Custom Blue</.badge>
                            <.badge dot dot_color="bg-purple-500" variant="default">Custom Purple</.badge>
                            <.badge dot dot_color="bg-pink-500" variant="default">Custom Pink</.badge>
                          </div>
                        </div>
                      </div>
                      """,
                      imports: [LesComponentsWeb.Components.Badge]
                    )

  @sizes_example compile_component(
                   """
                   <div class="space-y-6">
                     <div>
                       <h4 class="text-sm font-medium text-gray-700 mb-3">Default Size</h4>
                       <div class="flex gap-3 flex-wrap items-center">
                         <.badge variant="primary">Regular Badge</.badge>
                         <.badge dot variant="success">With Dot</.badge>
                         <.badge shape="pill" variant="warning">Pill Shape</.badge>
                       </div>
                     </div>
                     
                     <div>
                       <h4 class="text-sm font-medium text-gray-700 mb-3">Small Size</h4>
                       <div class="flex gap-3 flex-wrap items-center">
                         <.badge size="sm" variant="primary">Small Badge</.badge>
                         <.badge size="sm" dot variant="success">Small with Dot</.badge>
                         <.badge size="sm" shape="pill" variant="warning">Small Pill</.badge>
                       </div>
                     </div>
                   </div>
                   """,
                   imports: [LesComponentsWeb.Components.Badge]
                 )

  @removable_example compile_component(
                       """
                       <div class="space-y-6">
                         <div>
                           <h4 class="text-sm font-medium text-gray-700 mb-3">Basic Removable Badges</h4>
                           <%= if @removed_tags && length(@removed_tags) > 0 do %>
                             <div class="mb-4 p-3 bg-blue-50 border border-blue-200 rounded-md">
                               <p class="text-sm text-blue-800">
                                 <strong>Removed tags:</strong> <%= Enum.join(@removed_tags, ", ") %>
                               </p>
                             </div>
                           <% end %>
                           
                           <div class="flex gap-2 flex-wrap items-center">
                             <.badge removable variant="default" on_remove={[phx_click: "remove_tag", phx_value_tag: "javascript"]}>
                               JavaScript
                             </.badge>
                             <.badge removable variant="primary" on_remove={[phx_click: "remove_tag", phx_value_tag: "phoenix"]}>
                               Phoenix
                             </.badge>
                             <.badge removable variant="success" on_remove={[phx_click: "remove_tag", phx_value_tag: "elixir"]}>
                               Elixir
                             </.badge>
                             <.badge removable variant="warning" on_remove={[phx_click: "remove_tag", phx_value_tag: "liverview"]}>
                               LiveView
                             </.badge>
                           </div>
                         </div>
                         
                         <div>
                           <h4 class="text-sm font-medium text-gray-700 mb-3">Removable Pill Badges</h4>
                           <div class="flex gap-2 flex-wrap items-center">
                             <.badge removable shape="pill" variant="primary" on_remove={[phx_click: "remove_tag", phx_value_tag: "design"]}>
                               Design
                             </.badge>
                             <.badge removable shape="pill" variant="success" on_remove={[phx_click: "remove_tag", phx_value_tag: "frontend"]}>
                               Frontend
                             </.badge>
                             <.badge removable shape="pill" variant="danger" on_remove={[phx_click: "remove_tag", phx_value_tag: "backend"]}>
                               Backend
                             </.badge>
                           </div>
                         </div>
                         
                         <div>
                           <h4 class="text-sm font-medium text-gray-700 mb-3">Small Removable Badges</h4>
                           <div class="flex gap-2 flex-wrap items-center">
                             <.badge removable size="sm" variant="default" on_remove={[phx_click: "remove_tag", phx_value_tag: "tag1"]}>
                               Tag 1
                             </.badge>
                             <.badge removable size="sm" variant="primary" on_remove={[phx_click: "remove_tag", phx_value_tag: "tag2"]}>
                               Tag 2
                             </.badge>
                             <.badge removable size="sm" shape="pill" variant="success" on_remove={[phx_click: "remove_tag", phx_value_tag: "tag3"]}>
                               Tag 3
                             </.badge>
                           </div>
                         </div>
                       </div>
                       """,
                       imports: [LesComponentsWeb.Components.Badge]
                     )

  @comprehensive_example compile_component(
                           """
                           <div class="space-y-8">
                             <div>
                               <h4 class="text-sm font-medium text-gray-700 mb-3">Status Indicators</h4>
                               <div class="space-y-3">
                                 <div class="flex items-center gap-3">
                                   <span class="text-sm text-gray-600 w-20">User:</span>
                                   <.badge dot variant="success">Online</.badge>
                                 </div>
                                 <div class="flex items-center gap-3">
                                   <span class="text-sm text-gray-600 w-20">Server:</span>
                                   <.badge dot variant="warning">Maintenance</.badge>
                                 </div>
                                 <div class="flex items-center gap-3">
                                   <span class="text-sm text-gray-600 w-20">Deploy:</span>
                                   <.badge dot variant="primary">In Progress</.badge>
                                 </div>
                               </div>
                             </div>
                             
                             <div>
                               <h4 class="text-sm font-medium text-gray-700 mb-3">Feature Tags</h4>
                               <div class="flex gap-2 flex-wrap">
                                 <.badge style="flat" variant="primary">New</.badge>
                                 <.badge style="flat" variant="success">Beta</.badge>
                                 <.badge style="bordered" variant="warning">Experimental</.badge>
                                 <.badge style="bordered" variant="danger">Deprecated</.badge>
                               </div>
                             </div>
                             
                             <div>
                               <h4 class="text-sm font-medium text-gray-700 mb-3">Priority Levels</h4>
                               <div class="space-y-2">
                                 <div class="flex items-center gap-3">
                                   <.badge shape="pill" style="flat" variant="danger">Critical</.badge>
                                   <span class="text-sm text-gray-600">System down, immediate action required</span>
                                 </div>
                                 <div class="flex items-center gap-3">
                                   <.badge shape="pill" style="flat" variant="warning">High</.badge>
                                   <span class="text-sm text-gray-600">Important issue, needs attention soon</span>
                                 </div>
                                 <div class="flex items-center gap-3">
                                   <.badge shape="pill" style="flat" variant="primary">Medium</.badge>
                                   <span class="text-sm text-gray-600">Regular priority, handle when possible</span>
                                 </div>
                                 <div class="flex items-center gap-3">
                                   <.badge shape="pill" style="bordered" variant="default">Low</.badge>
                                   <span class="text-sm text-gray-600">Nice to have, no rush</span>
                                 </div>
                               </div>
                             </div>
                           </div>
                           """,
                           imports: [LesComponentsWeb.Components.Badge]
                         )

  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:removed_tags, [])
     |> assign(:page_title, "Badge Component")
     |> assign(:simple_example, @simple_example)
     |> assign(:variants_example, @variants_example)
     |> assign(:styles_example, @styles_example)
     |> assign(:shapes_example, @shapes_example)
     |> assign(:with_dot_example, @with_dot_example)
     |> assign(:sizes_example, @sizes_example)
     |> assign(:removable_example, @removable_example)
     |> assign(:comprehensive_example, @comprehensive_example)}
  end

  def handle_event("remove_tag", %{"tag" => tag_name}, socket) do
    removed_tags = [tag_name | socket.assigns.removed_tags]
    {:noreply, assign(socket, :removed_tags, removed_tags)}
  end

  def render(assigns) do
    ~H"""
    <Layouts.documentation flash={@flash} current_page="badge">
      <div class="max-w-6xl mx-auto">
        <div class="mb-8">
          <h1 class="text-4xl font-bold text-gray-900 mb-4">Badge</h1>
          <p class="text-lg text-gray-600 mb-6">
            Display inline status indicators, labels, or tags using flexible badge components with multiple styles and variants.
          </p>
        </div>

        <div class="space-y-12">
          <!-- Basic Example -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Basic Example</h2>
            <.preview id="basic-example" example={@simple_example} />
          </section>
          
    <!-- Variants -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Variants</h2>
            <p class="text-gray-600 mb-6">
              Different color variants to indicate various states and contexts.
            </p>
            <.preview id="variants-preview" example={@variants_example} />
          </section>
          
    <!-- Styles -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Styles</h2>
            <p class="text-gray-600 mb-6">
              Choose between bordered style (subtle with outline) or flat style (solid background).
            </p>
            <.preview id="styles-preview" example={@styles_example} />
          </section>
          
    <!-- Shapes -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Shapes</h2>
            <p class="text-gray-600 mb-6">
              Standard rounded corners or fully rounded pill shape for different design preferences.
            </p>
            <.preview id="shapes-preview" example={@shapes_example} />
          </section>
          
    <!-- With Dot -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">With Status Dots</h2>
            <p class="text-gray-600 mb-6">
              Add visual indicators with colored dots for status, activity, or connection states.
            </p>
            <.preview id="with-dot-preview" example={@with_dot_example} />
          </section>
          
    <!-- Sizes -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Sizes</h2>
            <p class="text-gray-600 mb-6">
              Different sizes for various contexts and visual hierarchy needs.
            </p>
            <.preview id="sizes-preview" example={@sizes_example} />
          </section>
          
    <!-- Removable -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Removable Badges</h2>
            <p class="text-gray-600 mb-6">
              Interactive badges with remove buttons, perfect for tags, filters, and selected items.
            </p>
            <.preview
              id="removable-preview"
              example={@removable_example}
              props={%{removed_tags: @removed_tags}}
            />
          </section>
          
    <!-- Comprehensive -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Real-world Examples</h2>
            <p class="text-gray-600 mb-6">
              Common patterns and use cases for badges in typical application interfaces.
            </p>
            <.preview id="comprehensive-preview" example={@comprehensive_example} />
          </section>
        </div>
      </div>
    </Layouts.documentation>
    """
  end
end
