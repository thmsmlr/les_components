defmodule LesComponentsWeb.Docs.Components.DialogLive do
  use LesComponentsWeb, :live_view

  import LesComponentsWeb.Components.Preview

  # Compile all examples at compile time with dialog imports
  @basic_example compile_component(
                   """
                   <div>
                     <.button phx-click="show_basic_dialog">Open Dialog</.button>
                     
                     <.dialog :if={@show_basic_dialog} id="basic-dialog">
                       <:header>
                         <h2 class="text-lg font-semibold text-gray-900 dark:text-gray-50">Are you absolutely sure?</h2>
                         <p class="text-sm text-gray-500 dark:text-gray-400 mt-1">
                           This action cannot be undone. This will permanently delete your account
                           and remove your data from our servers.
                         </p>
                       </:header>
                       <:footer>
                         <.button variant="outline" phx-click="hide_basic_dialog">Cancel</.button>
                         <.button variant="danger" phx-click="confirm_action">Continue</.button>
                       </:footer>
                     </.dialog>
                   </div>
                   """,
                   imports: [
                     LesComponentsWeb.Components.Dialog,
                     LesComponentsWeb.Components.Button
                   ]
                 )

  @sizes_example compile_component(
                   """
                   <div class="flex gap-4 flex-wrap">
                     <.button phx-click="show_small_dialog">Small Dialog</.button>
                     <.button phx-click="show_medium_dialog">Medium Dialog</.button>
                     <.button phx-click="show_large_dialog">Large Dialog</.button>
                     <.button phx-click="show_xl_dialog">XL Dialog</.button>
                     
                     <.dialog :if={@show_small_dialog} id="small-dialog" size="sm">
                       <:header>
                         <h2 class="text-lg font-semibold text-gray-900 dark:text-gray-50">Small Dialog</h2>
                       </:header>
                       <:body>
                         <p>This is a small dialog with minimal content.</p>
                       </:body>
                       <:footer>
                         <.button phx-click="hide_small_dialog">Close</.button>
                       </:footer>
                     </.dialog>
                     
                     <.dialog :if={@show_medium_dialog} id="medium-dialog" size="md">
                       <:header>
                         <h2 class="text-lg font-semibold text-gray-900 dark:text-gray-50">Medium Dialog</h2>
                       </:header>
                       <:body>
                         <p>This is a medium-sized dialog with moderate content. It provides more space for additional information and form elements.</p>
                       </:body>
                       <:footer>
                         <.button phx-click="hide_medium_dialog">Close</.button>
                       </:footer>
                     </.dialog>
                     
                     <.dialog :if={@show_large_dialog} id="large-dialog" size="lg">
                       <:header>
                         <h2 class="text-lg font-semibold text-gray-900 dark:text-gray-50">Large Dialog</h2>
                         <p class="text-sm text-gray-500 dark:text-gray-400 mt-1">
                           This large dialog can accommodate more complex layouts.
                         </p>
                       </:header>
                       <:body>
                         <div class="space-y-4">
                           <p>This is a large dialog with more comprehensive content. It's suitable for forms, detailed information, or complex interactions.</p>
                           <div class="grid grid-cols-2 gap-4">
                             <div>
                               <label class="block text-sm font-medium mb-1">First Name</label>
                               <input type="text" class="w-full px-3 py-2 border border-gray-300 rounded-md" placeholder="Enter first name">
                             </div>
                             <div>
                               <label class="block text-sm font-medium mb-1">Last Name</label>
                               <input type="text" class="w-full px-3 py-2 border border-gray-300 rounded-md" placeholder="Enter last name">
                             </div>
                           </div>
                         </div>
                       </:body>
                       <:footer>
                         <.button variant="outline" phx-click="hide_large_dialog">Cancel</.button>
                         <.button phx-click="hide_large_dialog">Save</.button>
                       </:footer>
                     </.dialog>
                     
                     <.dialog :if={@show_xl_dialog} id="xl-dialog" size="xl">
                       <:header>
                         <h2 class="text-lg font-semibold text-gray-900 dark:text-gray-50">Extra Large Dialog</h2>
                         <p class="text-sm text-gray-500 dark:text-gray-400 mt-1">
                           Maximum width dialog for comprehensive content.
                         </p>
                       </:header>
                       <:body>
                         <div class="space-y-6">
                           <p>This extra-large dialog provides maximum space for complex forms, tables, or detailed content layouts.</p>
                           <div class="grid grid-cols-3 gap-4">
                             <div>
                               <label class="block text-sm font-medium mb-1">Field 1</label>
                               <input type="text" class="w-full px-3 py-2 border border-gray-300 rounded-md">
                             </div>
                             <div>
                               <label class="block text-sm font-medium mb-1">Field 2</label>
                               <input type="text" class="w-full px-3 py-2 border border-gray-300 rounded-md">
                             </div>
                             <div>
                               <label class="block text-sm font-medium mb-1">Field 3</label>
                               <input type="text" class="w-full px-3 py-2 border border-gray-300 rounded-md">
                             </div>
                           </div>
                           <div>
                             <label class="block text-sm font-medium mb-1">Description</label>
                             <textarea class="w-full px-3 py-2 border border-gray-300 rounded-md" rows="4" placeholder="Enter description..."></textarea>
                           </div>
                         </div>
                       </:body>
                       <:footer>
                         <.button variant="outline" phx-click="hide_xl_dialog">Cancel</.button>
                         <.button phx-click="hide_xl_dialog">Submit</.button>
                       </:footer>
                     </.dialog>
                   </div>
                   """,
                   imports: [
                     LesComponentsWeb.Components.Dialog,
                     LesComponentsWeb.Components.Button
                   ]
                 )

  @features_example compile_component(
                      """
                      <div class="space-y-4">
                        <div class="flex gap-4 flex-wrap">
                          <.button phx-click="show_close_button_dialog">With Close Button</.button>
                          <.button phx-click="show_no_backdrop_dialog">No Backdrop Close</.button>
                          <.button phx-click="show_scrollable_dialog">Scrollable Content</.button>
                        </div>

                        <.dialog :if={@show_close_button_dialog} id="close-button-dialog">
                          <:close phx_click="hide_close_button_dialog" />
                          <:header>
                            <h2 class="text-lg font-semibold text-gray-900 dark:text-gray-50">Dialog with Close Button</h2>
                            <p class="text-sm text-gray-500 dark:text-gray-400 mt-1">
                              This dialog has a close button in the top-right corner.
                            </p>
                          </:header>
                          <:body>
                            <p>You can close this dialog by clicking the X button, the backdrop, or pressing Escape.</p>
                          </:body>
                        </.dialog>

                        <.dialog 
                          :if={@show_no_backdrop_dialog} 
                          id="no-backdrop-dialog" 
                          backdrop_close={false}
                          phx-window-keydown="hide_no_backdrop_dialog"
                          phx-key="Escape"
                        >
                          <:header>
                            <h2 class="text-lg font-semibold text-gray-900 dark:text-gray-50">No Backdrop Close</h2>
                            <p class="text-sm text-gray-500 dark:text-gray-400 mt-1">
                              This dialog won't close when clicking the backdrop.
                            </p>
                          </:header>
                          <:body>
                            <p>You can only close this dialog with the button below or by pressing Escape.</p>
                          </:body>
                          <:footer>
                            <.button phx-click="hide_no_backdrop_dialog">Close</.button>
                          </:footer>
                        </.dialog>

                        <.dialog :if={@show_scrollable_dialog} id="scrollable-dialog" size="md">
                          <:header>
                            <h2 class="text-lg font-semibold text-gray-900 dark:text-gray-50">Scrollable Content</h2>
                            <p class="text-sm text-gray-500 dark:text-gray-400 mt-1">
                              This dialog demonstrates scrollable content when it exceeds the viewport.
                            </p>
                          </:header>
                          <:body>
                            <div class="space-y-4">
                              <%= for i <- 1..20 do %>
                                <div class="p-4 bg-gray-50 rounded border">
                                  <h4 class="font-medium">Section <%= i %></h4>
                                  <p class="text-sm text-gray-600 mt-1">
                                    This is some content for section <%= i %>. When there's too much content, 
                                    the dialog content area becomes scrollable while keeping the header and footer visible.
                                  </p>
                                </div>
                              <% end %>
                            </div>
                          </:body>
                          <:footer>
                            <.button phx-click="hide_scrollable_dialog">Close</.button>
                          </:footer>
                        </.dialog>
                      </div>
                      """,
                      imports: [
                        LesComponentsWeb.Components.Dialog,
                        LesComponentsWeb.Components.Button
                      ]
                    )

  @form_example compile_component(
                  """
                  <div>
                    <.button phx-click="show_form_dialog">Edit Profile</.button>
                    
                    <.dialog :if={@show_form_dialog} id="form-dialog" size="lg">
                      <:close phx_click="hide_form_dialog" />
                      <:header>
                        <h2 class="text-lg font-semibold text-gray-900 dark:text-gray-50">Edit Profile</h2>
                        <p class="text-sm text-gray-500 dark:text-gray-400 mt-1">
                          Make changes to your profile here. Click save when you're done.
                        </p>
                      </:header>
                      <:body>
                        <form class="space-y-4">
                          <div class="grid grid-cols-2 gap-4">
                            <div>
                              <label class="block text-sm font-medium text-gray-700 mb-1">
                                First Name
                              </label>
                              <input 
                                type="text" 
                                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500" 
                                value="John"
                              >
                            </div>
                            <div>
                              <label class="block text-sm font-medium text-gray-700 mb-1">
                                Last Name
                              </label>
                              <input 
                                type="text" 
                                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500" 
                                value="Doe"
                              >
                            </div>
                          </div>
                          <div>
                            <label class="block text-sm font-medium text-gray-700 mb-1">
                              Email
                            </label>
                            <input 
                              type="email" 
                              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500" 
                              value="john.doe@example.com"
                            >
                          </div>
                          <div>
                            <label class="block text-sm font-medium text-gray-700 mb-1">
                              Bio
                            </label>
                            <textarea 
                              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500" 
                              rows="3"
                              placeholder="Tell us about yourself..."
                            ></textarea>
                          </div>
                        </form>
                      </:body>
                      <:footer>
                        <.button variant="outline" phx-click="hide_form_dialog">Cancel</.button>
                        <.button phx-click="save_profile">Save Changes</.button>
                      </:footer>
                    </.dialog>
                  </div>
                  """,
                  imports: [
                    LesComponentsWeb.Components.Dialog,
                    LesComponentsWeb.Components.Button
                  ]
                )

  @simple_example compile_component(
                    """
                    <div>
                      <.button phx-click="show_simple_dialog">Show Dialog</.button>
                      
                      <.dialog :if={@show_simple_dialog} id="simple-dialog">
                        <:body>
                          <p>Hello! This is a simple dialog with slot-based API and smooth animations.</p>
                        </:body>
                        <:footer>
                          <.button phx-click="hide_simple_dialog">Close</.button>
                        </:footer>
                      </.dialog>
                    </div>
                    """,
                    imports: [
                      LesComponentsWeb.Components.Dialog,
                      LesComponentsWeb.Components.Button
                    ]
                  )

  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Dialog Component")
     |> assign(:show_simple_dialog, false)
     |> assign(:show_basic_dialog, false)
     |> assign(:show_small_dialog, false)
     |> assign(:show_medium_dialog, false)
     |> assign(:show_large_dialog, false)
     |> assign(:show_xl_dialog, false)
     |> assign(:show_close_button_dialog, false)
     |> assign(:show_no_backdrop_dialog, false)
     |> assign(:show_scrollable_dialog, false)
     |> assign(:show_form_dialog, false)
     |> assign(:simple_example, @simple_example)
     |> assign(:basic_example, @basic_example)
     |> assign(:sizes_example, @sizes_example)
     |> assign(:features_example, @features_example)
     |> assign(:form_example, @form_example)}
  end

  # Simple dialog handlers
  def handle_event("show_simple_dialog", _params, socket) do
    {:noreply, assign(socket, :show_simple_dialog, true)}
  end

  def handle_event("hide_simple_dialog", _params, socket) do
    {:noreply, assign(socket, :show_simple_dialog, false)}
  end

  # Basic dialog handlers
  def handle_event("show_basic_dialog", _params, socket) do
    {:noreply, assign(socket, :show_basic_dialog, true)}
  end

  def handle_event("hide_basic_dialog", _params, socket) do
    {:noreply, assign(socket, :show_basic_dialog, false)}
  end

  def handle_event("confirm_action", _params, socket) do
    # Simulate some action
    {:noreply, assign(socket, :show_basic_dialog, false)}
  end

  # Size dialog handlers
  def handle_event("show_small_dialog", _params, socket) do
    {:noreply, assign(socket, :show_small_dialog, true)}
  end

  def handle_event("hide_small_dialog", _params, socket) do
    {:noreply, assign(socket, :show_small_dialog, false)}
  end

  def handle_event("show_medium_dialog", _params, socket) do
    {:noreply, assign(socket, :show_medium_dialog, true)}
  end

  def handle_event("hide_medium_dialog", _params, socket) do
    {:noreply, assign(socket, :show_medium_dialog, false)}
  end

  def handle_event("show_large_dialog", _params, socket) do
    {:noreply, assign(socket, :show_large_dialog, true)}
  end

  def handle_event("hide_large_dialog", _params, socket) do
    {:noreply, assign(socket, :show_large_dialog, false)}
  end

  def handle_event("show_xl_dialog", _params, socket) do
    {:noreply, assign(socket, :show_xl_dialog, true)}
  end

  def handle_event("hide_xl_dialog", _params, socket) do
    {:noreply, assign(socket, :show_xl_dialog, false)}
  end

  # Features dialog handlers
  def handle_event("show_close_button_dialog", _params, socket) do
    {:noreply, assign(socket, :show_close_button_dialog, true)}
  end

  def handle_event("hide_close_button_dialog", _params, socket) do
    {:noreply, assign(socket, :show_close_button_dialog, false)}
  end

  def handle_event("show_no_backdrop_dialog", _params, socket) do
    {:noreply, assign(socket, :show_no_backdrop_dialog, true)}
  end

  def handle_event("hide_no_backdrop_dialog", _params, socket) do
    {:noreply, assign(socket, :show_no_backdrop_dialog, false)}
  end

  def handle_event("show_scrollable_dialog", _params, socket) do
    {:noreply, assign(socket, :show_scrollable_dialog, true)}
  end

  def handle_event("hide_scrollable_dialog", _params, socket) do
    {:noreply, assign(socket, :show_scrollable_dialog, false)}
  end

  # Form dialog handlers
  def handle_event("show_form_dialog", _params, socket) do
    {:noreply, assign(socket, :show_form_dialog, true)}
  end

  def handle_event("hide_form_dialog", _params, socket) do
    {:noreply, assign(socket, :show_form_dialog, false)}
  end

  def handle_event("save_profile", _params, socket) do
    # Simulate saving profile
    {:noreply, assign(socket, :show_form_dialog, false)}
  end

  # Global dialog backdrop click handler (if implemented)
  def handle_event("dialog_backdrop_click", %{"dialog-id" => _dialog_id}, socket) do
    # Close all dialogs - in a real app, you'd want to close specific dialog
    {:noreply,
     socket
     |> assign(:show_simple_dialog, false)
     |> assign(:show_basic_dialog, false)
     |> assign(:show_small_dialog, false)
     |> assign(:show_medium_dialog, false)
     |> assign(:show_large_dialog, false)
     |> assign(:show_xl_dialog, false)
     |> assign(:show_close_button_dialog, false)
     |> assign(:show_scrollable_dialog, false)
     |> assign(:show_form_dialog, false)}
  end

  # Prevent content clicks from propagating
  def handle_event("dialog_content_click", _params, socket) do
    {:noreply, socket}
  end

  def render(assigns) do
    ~H"""
    <Layouts.documentation flash={@flash} current_page="dialog">
      <div class="max-w-6xl mx-auto">
        <div class="mb-8">
          <h1 class="text-4xl font-bold text-gray-900 mb-4">Dialog</h1>
          <p class="text-lg text-gray-600 mb-6">
            A modal dialog component with slot-based API, smooth animations, and enhanced accessibility following shadcn/ui design patterns.
          </p>
        </div>

        <div class="space-y-12">
          <!-- Basic Example -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Basic Example</h2>
            <p class="text-gray-600 mb-6">
              Simple dialog using the slot-based API for cleaner, more flexible content organization.
            </p>
            <.preview
              id="simple-example"
              example={@simple_example}
              props={%{show_simple_dialog: @show_simple_dialog}}
            />
          </section>
          
    <!-- Confirmation Dialog -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Confirmation Dialog</h2>
            <p class="text-gray-600 mb-6">
              A typical confirmation dialog with header containing title and description.
            </p>
            <.preview
              id="basic-preview"
              example={@basic_example}
              props={%{show_basic_dialog: @show_basic_dialog}}
            />
          </section>
          
    <!-- Sizes -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Sizes</h2>
            <p class="text-gray-600 mb-6">
              Different dialog sizes to accommodate various content layouts.
            </p>
            <.preview
              id="sizes-preview"
              example={@sizes_example}
              props={
                %{
                  show_small_dialog: @show_small_dialog,
                  show_medium_dialog: @show_medium_dialog,
                  show_large_dialog: @show_large_dialog,
                  show_xl_dialog: @show_xl_dialog
                }
              }
            />
          </section>
          
    <!-- Features -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Advanced Features</h2>
            <p class="text-gray-600 mb-6">
              Advanced dialog features including close buttons, backdrop control, and scrollable content.
            </p>
            <.preview
              id="features-preview"
              example={@features_example}
              props={
                %{
                  show_close_button_dialog: @show_close_button_dialog,
                  show_no_backdrop_dialog: @show_no_backdrop_dialog,
                  show_scrollable_dialog: @show_scrollable_dialog
                }
              }
            />
          </section>
          
    <!-- Form Dialog -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Form Dialog</h2>
            <p class="text-gray-600 mb-6">
              Dialog containing a form with proper spacing, layout, and close button using the slot API.
            </p>
            <.preview
              id="form-preview"
              example={@form_example}
              props={%{show_form_dialog: @show_form_dialog}}
            />
          </section>
        </div>
      </div>
    </Layouts.documentation>
    """
  end
end
