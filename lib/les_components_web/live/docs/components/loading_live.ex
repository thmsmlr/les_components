defmodule LesComponentsWeb.Docs.Components.LoadingLive do
  use LesComponentsWeb, :live_view

  import LesComponentsWeb.Components.Preview

  # Compile all examples at compile time with loading imports
  @basic_example compile_component(
                   """
                   <.loading />
                   """,
                   imports: [LesComponentsWeb.Components.Loading]
                 )

  @variants_example compile_component(
                      """
                      <div class="flex gap-8 items-center flex-wrap">
                        <div class="text-center">
                          <.loading variant="spinner" />
                          <p class="text-sm text-gray-600 mt-2">Spinner</p>
                        </div>
                        <div class="text-center">
                          <.loading variant="ring_bg" />
                          <p class="text-sm text-gray-600 mt-2">Ring Background</p>
                        </div>
                        <div class="text-center">
                          <.loading variant="dots_bounce" />
                          <p class="text-sm text-gray-600 mt-2">Dots Bounce</p>
                        </div>
                        <div class="text-center">
                          <.loading variant="dots_fade" />
                          <p class="text-sm text-gray-600 mt-2">Dots Fade</p>
                        </div>
                        <div class="text-center">
                          <.loading variant="dots_scale" />
                          <p class="text-sm text-gray-600 mt-2">Dots Scale</p>
                        </div>
                      </div>
                      """,
                      imports: [LesComponentsWeb.Components.Loading]
                    )

  @sizes_example compile_component(
                   """
                   <div class="space-y-8">
                     <div>
                       <h4 class="text-sm font-medium text-gray-700 mb-4">Spinner Sizes</h4>
                       <div class="flex gap-6 items-center">
                         <div class="text-center">
                           <.loading variant="spinner" size="sm" />
                           <p class="text-xs text-gray-600 mt-1">Small</p>
                         </div>
                         <div class="text-center">
                           <.loading variant="spinner" size="default" />
                           <p class="text-xs text-gray-600 mt-1">Default</p>
                         </div>
                         <div class="text-center">
                           <.loading variant="spinner" size="lg" />
                           <p class="text-xs text-gray-600 mt-1">Large</p>
                         </div>
                         <div class="text-center">
                           <.loading variant="spinner" size="xl" />
                           <p class="text-xs text-gray-600 mt-1">XL</p>
                         </div>
                       </div>
                     </div>
                     
                     <div>
                       <h4 class="text-sm font-medium text-gray-700 mb-4">Ring Background Sizes</h4>
                       <div class="flex gap-6 items-center">
                         <div class="text-center">
                           <.loading variant="ring_bg" size="sm" />
                           <p class="text-xs text-gray-600 mt-1">Small</p>
                         </div>
                         <div class="text-center">
                           <.loading variant="ring_bg" size="default" />
                           <p class="text-xs text-gray-600 mt-1">Default</p>
                         </div>
                         <div class="text-center">
                           <.loading variant="ring_bg" size="lg" />
                           <p class="text-xs text-gray-600 mt-1">Large</p>
                         </div>
                         <div class="text-center">
                           <.loading variant="ring_bg" size="xl" />
                           <p class="text-xs text-gray-600 mt-1">XL</p>
                         </div>
                       </div>
                     </div>
                     
                     <div>
                       <h4 class="text-sm font-medium text-gray-700 mb-4">Dots Sizes</h4>
                       <div class="flex gap-6 items-center">
                         <div class="text-center">
                           <.loading variant="dots_bounce" size="sm" />
                           <p class="text-xs text-gray-600 mt-1">Small</p>
                         </div>
                         <div class="text-center">
                           <.loading variant="dots_bounce" size="default" />
                           <p class="text-xs text-gray-600 mt-1">Default</p>
                         </div>
                         <div class="text-center">
                           <.loading variant="dots_bounce" size="lg" />
                           <p class="text-xs text-gray-600 mt-1">Large</p>
                         </div>
                         <div class="text-center">
                           <.loading variant="dots_bounce" size="xl" />
                           <p class="text-xs text-gray-600 mt-1">XL</p>
                         </div>
                       </div>
                     </div>
                   </div>
                   """,
                   imports: [LesComponentsWeb.Components.Loading]
                 )

  @colors_example compile_component(
                    """
                    <div class="space-y-6">
                      <div>
                        <h4 class="text-sm font-medium text-gray-700 mb-4">Color Inheritance</h4>
                        <div class="flex gap-6 items-center flex-wrap">
                          <div class="text-gray-500">
                            <.loading variant="spinner" />
                          </div>
                          <div class="text-blue-500">
                            <.loading variant="ring_bg" />
                          </div>
                          <div class="text-green-500">
                            <.loading variant="dots_bounce" />
                          </div>
                          <div class="text-red-500">
                            <.loading variant="dots_fade" />
                          </div>
                          <div class="text-purple-500">
                            <.loading variant="dots_scale" />
                          </div>
                        </div>
                      </div>
                      
                      <div>
                        <h4 class="text-sm font-medium text-gray-700 mb-4">Different Color Contexts</h4>
                        <div class="space-y-4">
                          <div class="p-4 bg-white border border-gray-200 rounded-lg">
                            <div class="flex items-center gap-3">
                              <.loading variant="spinner" />
                              <span class="text-gray-700">Loading on light background...</span>
                            </div>
                          </div>
                          
                          <div class="p-4 bg-gray-900 rounded-lg text-white">
                            <div class="flex items-center gap-3">
                              <.loading variant="ring_bg" />
                              <span>Loading on dark background...</span>
                            </div>
                          </div>
                          
                          <div class="p-4 bg-blue-50 border border-blue-200 rounded-lg text-blue-700">
                            <div class="flex items-center gap-3">
                              <.loading variant="dots_bounce" />
                              <span>Loading in blue context...</span>
                            </div>
                          </div>
                        </div>
                      </div>
                    </div>
                    """,
                    imports: [LesComponentsWeb.Components.Loading]
                  )

  @duration_example compile_component(
                      """
                      <div class="space-y-8">
                        <div>
                          <h4 class="text-sm font-medium text-gray-700 mb-4">Spinner Duration</h4>
                          <div class="flex gap-8 items-center">
                            <div class="text-center">
                              <.loading variant="spinner" duration="fast" />
                              <p class="text-xs text-gray-600 mt-2">Fast (300ms)</p>
                            </div>
                            <div class="text-center">
                              <.loading variant="spinner" duration="default" />
                              <p class="text-xs text-gray-600 mt-2">Default</p>
                            </div>
                            <div class="text-center">
                              <.loading variant="spinner" duration="slow" />
                              <p class="text-xs text-gray-600 mt-2">Slow (1500ms)</p>
                            </div>
                          </div>
                        </div>
                        
                        <div>
                          <h4 class="text-sm font-medium text-gray-700 mb-4">Dots Duration</h4>
                          <div class="flex gap-8 items-center">
                            <div class="text-center">
                              <.loading variant="dots_fade" duration="fast" />
                              <p class="text-xs text-gray-600 mt-2">Fast</p>
                            </div>
                            <div class="text-center">
                              <.loading variant="dots_fade" duration="default" />
                              <p class="text-xs text-gray-600 mt-2">Default</p>
                            </div>
                            <div class="text-center">
                              <.loading variant="dots_fade" duration="slow" />
                              <p class="text-xs text-gray-600 mt-2">Slow</p>
                            </div>
                          </div>
                        </div>
                      </div>
                      """,
                      imports: [LesComponentsWeb.Components.Loading]
                    )

  @comprehensive_example compile_component(
                           """
                           <div class="space-y-8">
                             <div>
                               <h4 class="text-sm font-medium text-gray-700 mb-4">Button Loading States</h4>
                               <div class="flex gap-4 flex-wrap">
                                 <button class="px-4 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700 flex items-center gap-2">
                                   <.loading variant="spinner" size="sm" />
                                   <span>Saving...</span>
                                 </button>
                                 
                                 <button class="px-4 py-2 bg-green-600 text-white rounded-md hover:bg-green-700 flex items-center gap-2">
                                   <.loading variant="dots_bounce" size="sm" />
                                   <span>Processing...</span>
                                 </button>
                                 
                                 <button class="px-4 py-2 border border-gray-300 text-gray-700 rounded-md hover:bg-gray-50 flex items-center gap-2">
                                   <.loading variant="ring_bg" size="sm" />
                                   <span>Loading...</span>
                                 </button>
                               </div>
                             </div>
                             
                             <div>
                               <h4 class="text-sm font-medium text-gray-700 mb-4">Card Loading States</h4>
                               <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                                 <div class="p-6 border border-gray-200 rounded-lg">
                                   <div class="flex items-center justify-center py-12">
                                     <div class="text-center">
                                       <.loading variant="spinner" size="lg" />
                                       <p class="text-sm text-gray-600 mt-3">Loading dashboard data...</p>
                                     </div>
                                   </div>
                                 </div>
                                 
                                 <div class="p-6 border border-gray-200 rounded-lg">
                                   <div class="flex items-center justify-center py-12">
                                     <div class="text-center text-blue-600">
                                       <.loading variant="dots_fade" size="lg" />
                                       <p class="text-sm mt-3">Fetching user profile...</p>
                                     </div>
                                   </div>
                                 </div>
                               </div>
                             </div>
                             
                             <div>
                               <h4 class="text-sm font-medium text-gray-700 mb-4">Inline Loading States</h4>
                               <div class="space-y-4">
                                 <div class="flex items-center gap-3 p-3 border border-gray-200 rounded">
                                   <.loading variant="ring_bg" size="sm" />
                                   <span class="text-gray-700">Updating settings...</span>
                                 </div>
                                 
                                 <div class="flex items-center gap-3 p-3 border border-gray-200 rounded">
                                   <.loading variant="dots_scale" size="sm" />
                                   <span class="text-gray-700">Syncing with server...</span>
                                 </div>
                                 
                                 <div class="flex items-center gap-3 p-3 border border-gray-200 rounded">
                                   <.loading variant="dots_bounce" size="sm" />
                                   <span class="text-gray-700">Uploading files...</span>
                                 </div>
                               </div>
                             </div>
                           </div>
                           """,
                           imports: [LesComponentsWeb.Components.Loading]
                         )

  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Loading Component")
     |> assign(:basic_example, @basic_example)
     |> assign(:variants_example, @variants_example)
     |> assign(:sizes_example, @sizes_example)
     |> assign(:colors_example, @colors_example)
     |> assign(:duration_example, @duration_example)
     |> assign(:comprehensive_example, @comprehensive_example)}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={%{}}>
      <div class="max-w-6xl mx-auto px-4 py-8">
        <div class="mb-8">
          <h1 class="text-4xl font-bold text-gray-900 mb-4">Loading</h1>
          <p class="text-lg text-gray-600 mb-6">
            Display loading states with animated indicators including spinners, rings, and bouncing dots to provide visual feedback during async operations.
          </p>
        </div>

        <div class="space-y-12">
          <!-- Basic Example -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Basic Example</h2>
            <p class="text-gray-600 mb-6">
              Simple loading spinner that inherits the current text color.
            </p>
            <.preview id="basic-example" example={@basic_example} />
          </section>
          
    <!-- Variants -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Variants</h2>
            <p class="text-gray-600 mb-6">
              Different animation styles to match your design preferences and use cases.
            </p>
            <.preview id="variants-preview" example={@variants_example} />
          </section>
          
    <!-- Sizes -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Sizes</h2>
            <p class="text-gray-600 mb-6">
              Multiple sizes available for different contexts and visual hierarchy needs.
            </p>
            <.preview id="sizes-preview" example={@sizes_example} />
          </section>
          
    <!-- Colors -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Colors & Contexts</h2>
            <p class="text-gray-600 mb-6">
              Loading indicators inherit color from their parent text color, making them adaptable to any design context.
            </p>
            <.preview id="colors-preview" example={@colors_example} />
          </section>
          
    <!-- Duration -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Animation Duration</h2>
            <p class="text-gray-600 mb-6">
              Control animation speed to match the perceived duration of your loading operations.
            </p>
            <.preview id="duration-preview" example={@duration_example} />
          </section>
          
    <!-- Comprehensive -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Real-world Examples</h2>
            <p class="text-gray-600 mb-6">
              Common patterns for integrating loading indicators into buttons, cards, and inline content.
            </p>
            <.preview id="comprehensive-preview" example={@comprehensive_example} />
          </section>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
