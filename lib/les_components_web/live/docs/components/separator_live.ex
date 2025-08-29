defmodule LesComponentsWeb.Docs.Components.SeparatorLive do
  use LesComponentsWeb, :live_view

  import LesComponentsWeb.Components.Preview

  # Compile all examples at compile time with separator imports
  @basic_example compile_component(
                   """
                   <div class="space-y-6">
                     <div class="py-2">Content above separator</div>
                     <.separator />
                     <div class="py-2">Content below separator</div>
                   </div>
                   """,
                   imports: [LesComponentsWeb.Components.Separator]
                 )

  @with_text_example compile_component(
                       """
                       <div class="space-y-8">
                         <div>
                           <h4 class="text-sm font-medium text-gray-700 mb-4">Login Options</h4>
                           <div class="space-y-4">
                             <button class="w-full px-4 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700">
                               Continue with Email
                             </button>
                             <.separator text="or" />
                             <button class="w-full px-4 py-2 border border-gray-300 text-gray-700 rounded-md hover:bg-gray-50">
                               Continue with Google
                             </button>
                           </div>
                         </div>
                         
                         <div>
                           <h4 class="text-sm font-medium text-gray-700 mb-4">Filter Options</h4>
                           <div class="space-y-4">
                             <div class="grid grid-cols-3 gap-2">
                               <button class="px-3 py-2 text-sm border border-gray-300 rounded hover:bg-gray-50">Recent</button>
                               <button class="px-3 py-2 text-sm border border-gray-300 rounded hover:bg-gray-50">Popular</button>
                               <button class="px-3 py-2 text-sm border border-gray-300 rounded hover:bg-gray-50">Trending</button>
                             </div>
                             <.separator text="advanced" />
                             <div class="grid grid-cols-2 gap-2">
                               <button class="px-3 py-2 text-sm text-gray-600 border border-gray-200 rounded hover:bg-gray-50">Date Range</button>
                               <button class="px-3 py-2 text-sm text-gray-600 border border-gray-200 rounded hover:bg-gray-50">Custom</button>
                             </div>
                           </div>
                         </div>
                       </div>
                       """,
                       imports: [LesComponentsWeb.Components.Separator]
                     )

  @vertical_example compile_component(
                      """
                      <div class="space-y-8">
                        <div>
                          <h4 class="text-sm font-medium text-gray-700 mb-4">Navigation Menu</h4>
                          <div class="flex h-8 items-center gap-4 text-sm">
                            <a href="#" class="text-blue-600 hover:text-blue-800">Home</a>
                            <.separator vertical />
                            <a href="#" class="text-gray-600 hover:text-gray-800">Products</a>
                            <.separator vertical />
                            <a href="#" class="text-gray-600 hover:text-gray-800">About</a>
                            <.separator vertical />
                            <a href="#" class="text-gray-600 hover:text-gray-800">Contact</a>
                          </div>
                        </div>
                        
                        <div>
                          <h4 class="text-sm font-medium text-gray-700 mb-4">Breadcrumbs</h4>
                          <div class="flex items-center gap-3 text-sm">
                            <a href="#" class="text-blue-600 hover:text-blue-800">Dashboard</a>
                            <.separator vertical />
                            <a href="#" class="text-blue-600 hover:text-blue-800">Projects</a>
                            <.separator vertical />
                            <span class="text-gray-500">Website Redesign</span>
                          </div>
                        </div>
                        
                        <div>
                          <h4 class="text-sm font-medium text-gray-700 mb-4">Toolbar Actions</h4>
                          <div class="flex items-center gap-3">
                            <button class="px-3 py-1 text-sm bg-blue-600 text-white rounded hover:bg-blue-700">Save</button>
                            <button class="px-3 py-1 text-sm border border-gray-300 rounded hover:bg-gray-50">Preview</button>
                            <.separator vertical />
                            <button class="px-3 py-1 text-sm text-gray-600 hover:text-gray-800">Undo</button>
                            <button class="px-3 py-1 text-sm text-gray-600 hover:text-gray-800">Redo</button>
                            <.separator vertical />
                            <button class="px-3 py-1 text-sm text-red-600 hover:text-red-800">Delete</button>
                          </div>
                        </div>
                      </div>
                      """,
                      imports: [LesComponentsWeb.Components.Separator]
                    )

  @height_control_example compile_component(
                            """
                            <div class="space-y-8">
                              <div>
                                <h4 class="text-sm font-medium text-gray-700 mb-4">Limited Height Separators</h4>
                                <div class="flex items-center gap-4">
                                  <span class="text-sm">Item A</span>
                                  <.separator vertical class="my-1" />
                                  <span class="text-sm">Item B</span>
                                  <.separator vertical class="my-2" />
                                  <span class="text-sm">Item C</span>
                                  <.separator vertical class="my-3" />
                                  <span class="text-sm">Item D</span>
                                </div>
                              </div>
                              
                              <div>
                                <h4 class="text-sm font-medium text-gray-700 mb-4">Full-Height Separator</h4>
                                <div class="flex items-stretch gap-4 h-16 border border-gray-200 rounded-md p-4">
                                  <div class="self-center">
                                    <div class="text-sm font-medium">Left Panel</div>
                                    <div class="text-xs text-gray-500">Some content here</div>
                                  </div>
                                  <.separator vertical class="mx-4 h-full" />
                                  <div class="self-center">
                                    <div class="text-sm font-medium">Right Panel</div>
                                    <div class="text-xs text-gray-500">More content here</div>
                                  </div>
                                </div>
                              </div>
                              
                              <div>
                                <h4 class="text-sm font-medium text-gray-700 mb-4">Card Layout with Separator</h4>
                                <div class="border border-gray-200 rounded-lg overflow-hidden">
                                  <div class="flex">
                                    <div class="flex-1 p-4">
                                      <h5 class="font-medium text-gray-900">Statistics</h5>
                                      <div class="mt-2 space-y-1">
                                        <div class="text-sm text-gray-600">Users: 1,234</div>
                                        <div class="text-sm text-gray-600">Sessions: 5,678</div>
                                      </div>
                                    </div>
                                    <.separator vertical />
                                    <div class="flex-1 p-4">
                                      <h5 class="font-medium text-gray-900">Performance</h5>
                                      <div class="mt-2 space-y-1">
                                        <div class="text-sm text-gray-600">Load Time: 1.2s</div>
                                        <div class="text-sm text-gray-600">Uptime: 99.9%</div>
                                      </div>
                                    </div>
                                  </div>
                                </div>
                              </div>
                            </div>
                            """,
                            imports: [LesComponentsWeb.Components.Separator]
                          )

  @spacing_example compile_component(
                     """
                     <div class="space-y-8">
                       <div>
                         <h4 class="text-sm font-medium text-gray-700 mb-4">Default Spacing</h4>
                         <div>
                           <div class="py-2">Section One</div>
                           <.separator />
                           <div class="py-2">Section Two</div>
                         </div>
                       </div>
                       
                       <div>
                         <h4 class="text-sm font-medium text-gray-700 mb-4">Generous Spacing</h4>
                         <div>
                           <div class="py-2">Section One</div>
                           <.separator class="my-8" />
                           <div class="py-2">Section Two</div>
                         </div>
                       </div>
                       
                       <div>
                         <h4 class="text-sm font-medium text-gray-700 mb-4">Tight Spacing</h4>
                         <div>
                           <div class="py-1">Section One</div>
                           <.separator class="my-1" />
                           <div class="py-1">Section Two</div>
                         </div>
                       </div>
                       
                       <div>
                         <h4 class="text-sm font-medium text-gray-700 mb-4">Section Dividers</h4>
                         <div class="space-y-6">
                           <section>
                             <h5 class="font-medium text-gray-900 mb-2">User Profile</h5>
                             <p class="text-sm text-gray-600">Manage your personal information and preferences.</p>
                           </section>
                           
                           <.separator class="my-6" />
                           
                           <section>
                             <h5 class="font-medium text-gray-900 mb-2">Security Settings</h5>
                             <p class="text-sm text-gray-600">Update your password and security preferences.</p>
                           </section>
                           
                           <.separator class="my-6" />
                           
                           <section>
                             <h5 class="font-medium text-gray-900 mb-2">Notifications</h5>
                             <p class="text-sm text-gray-600">Control how you receive notifications and updates.</p>
                           </section>
                         </div>
                       </div>
                     </div>
                     """,
                     imports: [LesComponentsWeb.Components.Separator]
                   )

  @comprehensive_example compile_component(
                           """
                           <div class="space-y-8">
                             <!-- Form with separators -->
                             <div class="max-w-md mx-auto p-6 border border-gray-200 rounded-lg">
                               <h4 class="text-lg font-medium text-gray-900 mb-6 text-center">Sign In</h4>
                               
                               <form class="space-y-4">
                                 <div>
                                   <input 
                                     type="email" 
                                     placeholder="Email address"
                                     class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                                   />
                                 </div>
                                 <div>
                                   <input 
                                     type="password" 
                                     placeholder="Password"
                                     class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                                   />
                                 </div>
                                 <button class="w-full px-4 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700">
                                   Sign In
                                 </button>
                               </form>
                               
                               <.separator text="or continue with" class="my-6" />
                               
                               <div class="grid grid-cols-2 gap-3">
                                 <button class="flex items-center justify-center px-4 py-2 border border-gray-300 rounded-md hover:bg-gray-50">
                                   <span class="text-sm">Google</span>
                                 </button>
                                 <button class="flex items-center justify-center px-4 py-2 border border-gray-300 rounded-md hover:bg-gray-50">
                                   <span class="text-sm">GitHub</span>
                                 </button>
                               </div>
                             </div>
                             
                             <!-- Dashboard layout -->
                             <div class="border border-gray-200 rounded-lg overflow-hidden">
                               <div class="bg-gray-50 px-6 py-4 border-b border-gray-200">
                                 <h4 class="text-lg font-medium text-gray-900">Dashboard Overview</h4>
                               </div>
                               
                               <div class="flex">
                                 <div class="flex-1 p-6">
                                   <div class="space-y-4">
                                     <div>
                                       <div class="text-2xl font-bold text-gray-900">2,345</div>
                                       <div class="text-sm text-gray-500">Total Users</div>
                                     </div>
                                     <div>
                                       <div class="text-2xl font-bold text-gray-900">$12,450</div>
                                       <div class="text-sm text-gray-500">Revenue</div>
                                     </div>
                                   </div>
                                 </div>
                                 
                                 <.separator vertical />
                                 
                                 <div class="flex-1 p-6">
                                   <div class="space-y-4">
                                     <div>
                                       <div class="text-2xl font-bold text-green-600">98.5%</div>
                                       <div class="text-sm text-gray-500">Uptime</div>
                                     </div>
                                     <div>
                                       <div class="text-2xl font-bold text-blue-600">1.2s</div>
                                       <div class="text-sm text-gray-500">Avg Response</div>
                                     </div>
                                   </div>
                                 </div>
                                 
                                 <.separator vertical />
                                 
                                 <div class="flex-1 p-6">
                                   <div class="space-y-4">
                                     <div>
                                       <div class="text-2xl font-bold text-gray-900">156</div>
                                       <div class="text-sm text-gray-500">Active Sessions</div>
                                     </div>
                                     <div>
                                       <div class="text-2xl font-bold text-orange-600">23</div>
                                       <div class="text-sm text-gray-500">Pending Tasks</div>
                                     </div>
                                   </div>
                                 </div>
                               </div>
                             </div>
                           </div>
                           """,
                           imports: [LesComponentsWeb.Components.Separator]
                         )

  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Separator Component")
     |> assign(:basic_example, @basic_example)
     |> assign(:with_text_example, @with_text_example)
     |> assign(:vertical_example, @vertical_example)
     |> assign(:height_control_example, @height_control_example)
     |> assign(:spacing_example, @spacing_example)
     |> assign(:comprehensive_example, @comprehensive_example)}
  end

  def render(assigns) do
    ~H"""
    <Layouts.documentation flash={@flash} current_page="separator">
      <div class="max-w-6xl mx-auto">
        <div class="mb-8">
          <h1 class="text-4xl font-bold text-gray-900 mb-4">Separator</h1>
          <p class="text-lg text-gray-600 mb-6">
            Divide content sections with flexible horizontal and vertical separators, optionally with centered text labels.
          </p>
        </div>

        <div class="space-y-12">
          <!-- Basic Example -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Basic Usage</h2>
            <p class="text-gray-600 mb-6">
              Simple horizontal separator to divide sections of content.
            </p>
            <.preview id="basic-example" example={@basic_example} />
          </section>
          
    <!-- With Text -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">With Centered Text</h2>
            <p class="text-gray-600 mb-6">
              Add labels centered with lines on both sides. Perfect for auth forms, filter sections, or any context where you need a labeled divider.
            </p>
            <.preview id="with-text-preview" example={@with_text_example} />
          </section>
          
    <!-- Vertical -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Vertical Separators</h2>
            <p class="text-gray-600 mb-6">
              Use between inline items within flex containers. Great for navigation menus, breadcrumbs, and toolbar layouts.
            </p>
            <.preview id="vertical-preview" example={@vertical_example} />
          </section>
          
    <!-- Height Control -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Height Control</h2>
            <p class="text-gray-600 mb-6">
              Control vertical line height with margins and height classes. Use full-height separators in card layouts and panels.
            </p>
            <.preview id="height-control-preview" example={@height_control_example} />
          </section>
          
    <!-- Custom Spacing -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Custom Spacing</h2>
            <p class="text-gray-600 mb-6">
              Adjust spacing around separators with Tailwind margin utilities to control visual hierarchy and content grouping.
            </p>
            <.preview id="spacing-preview" example={@spacing_example} />
          </section>
          
    <!-- Comprehensive Examples -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Real-world Examples</h2>
            <p class="text-gray-600 mb-6">
              Common patterns showing separators in authentication forms and dashboard layouts.
            </p>
            <.preview id="comprehensive-preview" example={@comprehensive_example} />
          </section>
        </div>
      </div>
    </Layouts.documentation>
    """
  end
end
