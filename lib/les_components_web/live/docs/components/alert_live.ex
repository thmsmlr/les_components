defmodule LesComponentsWeb.Docs.Components.AlertLive do
  use LesComponentsWeb, :live_view

  import LesComponentsWeb.Components.Preview

  # Compile all examples at compile time
  @basic_example compile_component(
                   """
                   <.alert>This is a default alert message.</.alert>
                   """,
                   imports: [LesComponentsWeb.Components.Alert]
                 )

  @variants_example compile_component(
                      """
                      <div class="space-y-4">
                        <.alert variant="default">Default alert message</.alert>
                        <.alert variant="primary">Primary alert message</.alert>
                        <.alert variant="info">Info alert message</.alert>
                        <.alert variant="success">Success alert message</.alert>
                        <.alert variant="warning">Warning alert message</.alert>
                        <.alert variant="danger">Danger alert message</.alert>
                      </div>
                      """,
                      imports: [LesComponentsWeb.Components.Alert]
                    )

  @with_title_example compile_component(
                        """
                        <div class="space-y-4">
                          <.alert variant="success" title="Success!">
                            Your changes have been saved successfully.
                          </.alert>
                          
                          <.alert variant="warning" title="Attention Required">
                            Please review the following items before continuing.
                          </.alert>
                          
                          <.alert variant="danger" title="Error Occurred">
                            Something went wrong while processing your request.
                          </.alert>
                        </div>
                        """,
                        imports: [LesComponentsWeb.Components.Alert]
                      )

  @with_subtitle_example compile_component(
                           """
                           <div class="space-y-4">
                             <.alert variant="warning" title="Scheduled Maintenance" subtitle="System Update">
                               The system will be unavailable on Saturday from 2 AM to 4 AM.
                             </.alert>
                             
                             <.alert variant="info" title="New Feature Available" subtitle="Beta Release">
                               Try out our new dashboard with enhanced analytics and reporting.
                             </.alert>
                           </div>
                           """,
                           imports: [LesComponentsWeb.Components.Alert]
                         )

  @custom_icons_example compile_component(
                          """
                          <div class="space-y-4">
                            <.alert variant="primary">
                              <:icon>
                                <.icon name="hero-light-bulb" class="w-5 h-5" />
                              </:icon>
                              Custom lightbulb icon for tips and suggestions.
                            </.alert>
                            
                            <.alert variant="success">
                              <:icon>
                                <.icon name="hero-trophy" class="w-5 h-5" />
                              </:icon>
                              Achievement unlocked! You've completed all tasks.
                            </.alert>
                            
                            <.alert variant="warning">
                              <:icon>
                                <.icon name="hero-clock" class="w-5 h-5" />
                              </:icon>
                              Your session will expire in 5 minutes.
                            </.alert>
                          </div>
                          """,
                          imports: [
                            LesComponentsWeb.Components.Alert,
                            LesComponentsWeb.CoreComponents
                          ]
                        )

  @hide_icon_example compile_component(
                       """
                       <div class="space-y-4">
                         <.alert variant="primary" hide_icon>
                           This alert has no icon displayed.
                         </.alert>
                         
                         <.alert variant="success" hide_icon title="Clean Design">
                           Sometimes less is more - no icon needed here.
                         </.alert>
                       </div>
                       """,
                       imports: [LesComponentsWeb.Components.Alert]
                     )

  @hide_close_example compile_component(
                        """
                        <div class="space-y-4">
                          <.alert variant="warning" hide_close title="Important Notice">
                            This important alert cannot be closed.
                          </.alert>
                          
                          <.alert variant="info" hide_close>
                            Persistent information that should always be visible.
                          </.alert>
                        </div>
                        """,
                        imports: [LesComponentsWeb.Components.Alert]
                      )

  @interactive_content_example compile_component(
                                 """
                                 <div class="space-y-4">
                                   <.alert variant="warning" title="Unsaved Changes">
                                     <p>You have unsaved changes that will be lost.</p>
                                     <div class="mt-3 flex gap-2">
                                       <.button variant="outline" size="sm">Save Changes</.button>
                                       <.button variant="ghost" size="sm">Discard</.button>
                                     </div>
                                   </.alert>
                                   
                                   <.alert variant="info" title="Account Upgrade">
                                     <p>Upgrade to Pro for unlimited access to all features.</p>
                                     <div class="mt-3">
                                       <.button size="sm">Upgrade Now</.button>
                                     </div>
                                   </.alert>
                                 </div>
                                 """,
                                 imports: [
                                   LesComponentsWeb.Components.Alert,
                                   LesComponentsWeb.Components.Button
                                 ]
                               )

  @complex_content_example compile_component(
                             """
                             <div class="space-y-4">
                               <.alert variant="primary" title="Pro Tip">
                                 <p class="mt-1">You can use keyboard shortcuts to navigate faster:</p>
                                 <ul class="mt-2 list-disc list-inside space-y-1">
                                   <li><kbd class="px-1 py-0.5 bg-black/10 rounded text-xs">Ctrl</kbd> + <kbd class="px-1 py-0.5 bg-black/10 rounded text-xs">K</kbd> to open search</li>
                                   <li><kbd class="px-1 py-0.5 bg-black/10 rounded text-xs">Esc</kbd> to close modals</li>
                                 </ul>
                               </.alert>
                               
                               <.alert variant="success" title="Order Confirmed" subtitle="#12345">
                                 <p class="mt-2">Your order has been confirmed and will be shipped within 2-3 business days.</p>
                                 <div class="mt-3 text-sm">
                                   <strong>Items:</strong>
                                   <ul class="mt-1 list-disc list-inside">
                                     <li>Premium T-Shirt - Size L</li>
                                     <li>Wireless Headphones</li>
                                   </ul>
                                 </div>
                                 <div class="mt-3">
                                   <.button variant="outline" size="sm">Track Order</.button>
                                 </div>
                               </.alert>
                             </div>
                             """,
                             imports: [
                               LesComponentsWeb.Components.Alert,
                               LesComponentsWeb.Components.Button
                             ]
                           )

  @banner_style_example compile_component(
                          """
                          <div class="space-y-4">
                            <.alert variant="info" style="banner">
                              Special offer: Get 50% off your first month! Use code <strong>WELCOME50</strong>.
                              <.button variant="outline" size="sm" class="ml-2">Learn More</.button>
                            </.alert>
                            
                            <.alert variant="warning" style="banner" hide_close>
                              🚧 Maintenance scheduled for tonight 11 PM - 2 AM PST
                            </.alert>
                          </div>
                          """,
                          imports: [
                            LesComponentsWeb.Components.Alert,
                            LesComponentsWeb.Components.Button
                          ]
                        )

  @custom_styling_example compile_component(
                            """
                            <div class="space-y-4">
                              <.alert variant="success" style="accent">
                                Custom styled alert with left border accent.
                              </.alert>
                              
                              <.alert variant="warning" style="rounded">
                                Alert with custom rounded corners and shadow.
                              </.alert>
                              
                              <.alert variant="primary" style="accent" title="Featured">
                                Left accent border draws attention to important information.
                              </.alert>
                            </div>
                            """,
                            imports: [LesComponentsWeb.Components.Alert]
                          )

  @form_validation_example compile_component(
                             """
                             <.alert variant="danger" title="Please fix the following errors:">
                               <ul class="mt-2 list-disc list-inside space-y-1">
                                 <li>Email is required</li>
                                 <li>Password must be at least 8 characters</li>
                                 <li>Name cannot be blank</li>
                                 <li>Phone number format is invalid</li>
                               </ul>
                             </.alert>
                             """,
                             imports: [LesComponentsWeb.Components.Alert]
                           )

  @dismissible_example compile_component(
                         """
                         <%= if @show_dismissible_alerts do %>
                           <div class="space-y-4">
                             <%= if @show_alert_1 do %>
                               <.alert 
                                 variant="info" 
                                 title="Dismissible Alert"
                                 on_close="dismiss_alert"
                               phx-value-alert="1"
                               >
                                 Click the X button to dismiss this alert.
                               </.alert>
                             <% end %>
                             
                             <%= if @show_alert_2 do %>
                               <.alert 
                                 variant="success" 
                                 on_close="dismiss_alert"
                               phx-value-alert="2"
                               >
                                 This alert can also be dismissed.
                               </.alert>
                             <% end %>
                             
                             <%= if @show_alert_3 do %>
                               <.alert 
                                 variant="warning"
                                 title="Auto-dismiss Feature" 
                                 subtitle="Will disappear in 5 seconds"
                                 on_close="dismiss_alert"
                               phx-value-alert="3"
                               >
                                 This alert will auto-dismiss or you can close it manually.
                               </.alert>
                             <% end %>
                           </div>
                         <% else %>
                           <div class="text-center p-6 border border-dashed border-gray-300 rounded-lg">
                             <p class="text-gray-500 mb-4">All alerts have been dismissed!</p>
                             <.button phx-click="reset_alerts" variant="outline">
                               Show Alerts Again
                             </.button>
                           </div>
                         <% end %>
                         """,
                         imports: [
                           LesComponentsWeb.Components.Alert,
                           LesComponentsWeb.Components.Button
                         ]
                       )

  @auto_dismiss_example compile_component(
                          """
                          <div class="space-y-4">
                            <.alert variant="info">
                              This alert will auto-dismiss when you click the X button.
                            </.alert>
                            
                            <.alert variant="success" title="Auto-Dismiss Alert">
                              <p>Click the close button to see the smooth dismiss animation.</p>
                              <p class="mt-2 text-sm opacity-75">No custom handlers required!</p>
                            </.alert>
                            
                            <.alert variant="warning" style="accent">
                              Auto-dismiss works with all alert styles and variants.
                            </.alert>
                          </div>
                          """,
                          imports: [LesComponentsWeb.Components.Alert]
                        )

  @js_commands_example compile_component(
                         """
                         <div class="space-y-4">
                           <.alert 
                             variant="info" 
                             title="JS Commands Example"
                             on_close={Phoenix.LiveView.JS.exec("console.log('Alert closed with JS!')")}
                           >
                             This alert uses JS commands for close handling.
                           </.alert>
                           
                           <.alert 
                             variant="success"
                             on_close={Phoenix.LiveView.JS.exec("alert('Alert was closed!')")}
                           >
                             This will show a browser alert when closed.
                           </.alert>
                           
                           <.alert 
                             variant="warning"
                             on_close={Phoenix.LiveView.JS.exec("document.body.style.backgroundColor = 'yellow'; setTimeout(() => document.body.style.backgroundColor = '', 1000)")}
                           >
                             This will flash the page yellow when closed.
                           </.alert>
                         </div>
                         """,
                         imports: [LesComponentsWeb.Components.Alert]
                       )

  def mount(_params, _session, socket) do
    # Auto-dismiss alert 3 after 5 seconds
    Process.send_after(self(), :auto_dismiss_alert_3, 5000)

    {:ok,
     socket
     |> assign(:page_title, "Alert Component")
     |> assign(:show_alert_1, true)
     |> assign(:show_alert_2, true)
     |> assign(:show_alert_3, true)
     |> assign(:show_dismissible_alerts, true)
     |> assign(:basic_example, @basic_example)
     |> assign(:variants_example, @variants_example)
     |> assign(:with_title_example, @with_title_example)
     |> assign(:with_subtitle_example, @with_subtitle_example)
     |> assign(:custom_icons_example, @custom_icons_example)
     |> assign(:hide_icon_example, @hide_icon_example)
     |> assign(:hide_close_example, @hide_close_example)
     |> assign(:interactive_content_example, @interactive_content_example)
     |> assign(:complex_content_example, @complex_content_example)
     |> assign(:banner_style_example, @banner_style_example)
     |> assign(:custom_styling_example, @custom_styling_example)
     |> assign(:form_validation_example, @form_validation_example)
     |> assign(:auto_dismiss_example, @auto_dismiss_example)
     |> assign(:js_commands_example, @js_commands_example)
     |> assign(:dismissible_example, @dismissible_example)}
  end

  def handle_event("dismiss_alert", %{"alert" => alert_id}, socket) do
    alert_key = String.to_atom("show_alert_#{alert_id}")

    socket = assign(socket, alert_key, false)

    # Check if all alerts are dismissed
    all_dismissed =
      not (socket.assigns.show_alert_1 or socket.assigns.show_alert_2 or
             socket.assigns.show_alert_3)

    {:noreply, assign(socket, :show_dismissible_alerts, not all_dismissed)}
  end

  def handle_event("reset_alerts", _params, socket) do
    {:noreply,
     socket
     |> assign(:show_alert_1, true)
     |> assign(:show_alert_2, true)
     |> assign(:show_alert_3, true)
     |> assign(:show_dismissible_alerts, true)}
  end

  def handle_info(:auto_dismiss_alert_3, socket) do
    socket = assign(socket, :show_alert_3, false)

    # Check if all alerts are dismissed
    all_dismissed =
      not (socket.assigns.show_alert_1 or socket.assigns.show_alert_2 or
             socket.assigns.show_alert_3)

    {:noreply, assign(socket, :show_dismissible_alerts, not all_dismissed)}
  end

  def render(assigns) do
    ~H"""
    <Layouts.documentation flash={@flash} current_page="alert">
      <div class="max-w-6xl mx-auto">
        <div class="mb-8">
          <h1 class="text-4xl font-bold text-gray-900 mb-4">Alert</h1>
          <p class="text-lg text-gray-600 mb-6">
            Display important messages, notifications, and status updates with flexible alert components supporting multiple variants, styles, and interactive content.
          </p>
        </div>

        <div class="space-y-12">
          <!-- Basic Example -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Basic Example</h2>
            <.preview id="basic-example" example={@basic_example} />
          </section>
          
    <!-- Variants -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Color Variants</h2>
            <p class="text-gray-600 mb-6">
              Different color variants to convey different types of messages and urgency levels.
            </p>
            <.preview id="variants-preview" example={@variants_example} />
          </section>
          
    <!-- With Title -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">With Title</h2>
            <p class="text-gray-600 mb-6">
              Add titles to provide clear context and improve the hierarchy of your alert messages.
            </p>
            <.preview id="with-title-preview" example={@with_title_example} />
          </section>
          
    <!-- With Title & Subtitle -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">With Title & Subtitle</h2>
            <p class="text-gray-600 mb-6">
              Use subtitles to provide additional context or categorization for your alerts.
            </p>
            <.preview id="with-subtitle-preview" example={@with_subtitle_example} />
          </section>
          
    <!-- Custom Icons -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Custom Icons</h2>
            <p class="text-gray-600 mb-6">
              Replace default icons with custom ones to better match your content and design.
            </p>
            <.preview id="custom-icons-preview" example={@custom_icons_example} />
          </section>
          
    <!-- Hide Icon -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Hide Icon</h2>
            <p class="text-gray-600 mb-6">
              Remove icons entirely for a cleaner, text-focused appearance.
            </p>
            <.preview id="hide-icon-preview" example={@hide_icon_example} />
          </section>
          
    <!-- Hide Close -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Non-dismissible Alerts</h2>
            <p class="text-gray-600 mb-6">
              Hide the close button for persistent alerts that should always remain visible.
            </p>
            <.preview id="hide-close-preview" example={@hide_close_example} />
          </section>
          
    <!-- Interactive Content -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Interactive Content</h2>
            <p class="text-gray-600 mb-6">
              Include buttons and other interactive elements within alerts for actionable messages.
            </p>
            <.preview id="interactive-content-preview" example={@interactive_content_example} />
          </section>
          
    <!-- Complex Content -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Complex Content</h2>
            <p class="text-gray-600 mb-6">
              Rich content with lists, formatted text, and multiple sections for comprehensive information.
            </p>
            <.preview id="complex-content-preview" example={@complex_content_example} />
          </section>
          
    <!-- Banner Style -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Banner Style</h2>
            <p class="text-gray-600 mb-6">
              Edge-to-edge banner alerts for site-wide announcements and important notices.
            </p>
            <.preview id="banner-style-preview" example={@banner_style_example} />
          </section>
          
    <!-- Custom Styling -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Custom Styling</h2>
            <p class="text-gray-600 mb-6">
              Special styling options including accent borders and enhanced visual treatment.
            </p>
            <.preview id="custom-styling-preview" example={@custom_styling_example} />
          </section>
          
    <!-- Form Validation -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Form Validation</h2>
            <p class="text-gray-600 mb-6">
              Perfect for displaying form errors and validation messages in a clear, structured way.
            </p>
            <.preview id="form-validation-preview" example={@form_validation_example} />
          </section>
          
    <!-- Auto-Dismiss -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Auto-Dismiss</h2>
            <p class="text-gray-600 mb-6">
              Alerts automatically dismiss with smooth animations when the close button is clicked. No custom handlers required!
            </p>
            <.preview id="auto-dismiss-preview" example={@auto_dismiss_example} />
          </section>
          
    <!-- JS Commands -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">JS Commands</h2>
            <p class="text-gray-600 mb-6">
              Use Phoenix LiveView JS commands for client-side close handling without server round-trips.
            </p>
            <.preview id="js-commands-preview" example={@js_commands_example} />
          </section>
          
    <!-- Dismissible Alerts -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Dismissible Alerts</h2>
            <p class="text-gray-600 mb-6">
              Interactive alerts that users can dismiss, with support for auto-dismiss functionality.
            </p>
            <.preview
              id="dismissible-preview"
              example={@dismissible_example}
              props={
                %{
                  show_dismissible_alerts: @show_dismissible_alerts,
                  show_alert_1: @show_alert_1,
                  show_alert_2: @show_alert_2,
                  show_alert_3: @show_alert_3
                }
              }
            />
          </section>
        </div>
      </div>
    </Layouts.documentation>
    """
  end
end
