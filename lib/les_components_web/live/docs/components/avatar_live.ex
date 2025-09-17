defmodule LesComponentsWeb.Docs.Components.AvatarLive do
  use LesComponentsWeb, :live_view

  import LesComponentsWeb.Components.Preview

  # Compile all examples at compile time with avatar imports
  @simple_example compile_component(
                    """
                    <.avatar src="/images/avatars/male-professional.jpg" alt="User Avatar" />
                    """,
                    imports: [LesComponentsWeb.Components.Avatar]
                  )

  @sizes_example compile_component(
                   """
                   <div class="flex items-end gap-4">
                     <.avatar size="xs" src="/images/avatars/male-professional.jpg" alt="Extra Small" />
                     <.avatar size="sm" src="/images/avatars/male-professional.jpg" alt="Small" />
                     <.avatar size="md" src="/images/avatars/male-professional.jpg" alt="Medium" />
                     <.avatar size="lg" src="/images/avatars/male-professional.jpg" alt="Large" />
                     <.avatar size="xl" src="/images/avatars/male-professional.jpg" alt="Extra Large" />
                     <.avatar size="xxl" src="/images/avatars/male-professional.jpg" alt="Double Extra Large" />
                   </div>
                   """,
                   imports: [LesComponentsWeb.Components.Avatar]
                 )

  @fallbacks_example compile_component(
                       """
                       <div class="space-y-6">
                         <div>
                           <h4 class="text-sm font-medium text-gray-700 mb-3">With Initials</h4>
                           <div class="flex gap-4 items-center">
                             <.avatar initials="JD" />
                             <.avatar initials="AM" size="lg" />
                             <.avatar initials="SK" size="xl" class="bg-blue-100 text-blue-600" />
                           </div>
                         </div>
                         
                         <div>
                           <h4 class="text-sm font-medium text-gray-700 mb-3">With Custom Icon</h4>
                           <div class="flex gap-4 items-center">
                             <.avatar>
                               <.icon name="hero-user" class="w-5 h-5" />
                             </.avatar>
                             <.avatar size="lg" class="bg-green-100 text-green-600">
                               <.icon name="hero-user-group" class="w-6 h-6" />
                             </.avatar>
                             <.avatar size="xl" class="bg-purple-100 text-purple-600">
                               <.icon name="hero-building-office" class="w-8 h-8" />
                             </.avatar>
                           </div>
                         </div>
                         
                         <div>
                           <h4 class="text-sm font-medium text-gray-700 mb-3">Default Fallback</h4>
                           <div class="flex gap-4 items-center">
                             <.avatar />
                             <.avatar size="lg" />
                             <.avatar size="xl" />
                           </div>
                         </div>
                       </div>
                       """,
                       imports: [
                         LesComponentsWeb.Components.Avatar,
                         LesComponentsWeb.CoreComponents
                       ]
                     )

  @status_example compile_component(
                    """
                    <div class="space-y-6">
                      <div>
                        <h4 class="text-sm font-medium text-gray-700 mb-3">Status Indicators</h4>
                        <div class="flex gap-6 items-start">
                          <div class="text-center">
                            <.avatar 
                              src="/images/avatars/male-professional.jpg" 
                              alt="Online User"
                              status="online"
                              size="lg"
                            />
                            <p class="text-xs text-gray-600 mt-2">Online</p>
                          </div>
                          <div class="text-center">
                            <.avatar 
                              initials="AW"
                              status="away"
                              size="lg"
                            />
                            <p class="text-xs text-gray-600 mt-2">Away</p>
                          </div>
                          <div class="text-center">
                            <.avatar 
                              initials="BS"
                              status="busy"
                              size="lg"
                              class="bg-red-100 text-red-600"
                            />
                            <p class="text-xs text-gray-600 mt-2">Busy</p>
                          </div>
                          <div class="text-center">
                            <.avatar 
                              initials="OF"
                              status="offline"
                              size="lg"
                              class="bg-gray-200 text-gray-500"
                            />
                            <p class="text-xs text-gray-600 mt-2">Offline</p>
                          </div>
                        </div>
                      </div>
                    </div>
                    """,
                    imports: [LesComponentsWeb.Components.Avatar]
                  )

  @notification_example compile_component(
                          """
                          <div class="space-y-6">
                            <div>
                              <h4 class="text-sm font-medium text-gray-700 mb-3">Notification Badges</h4>
                              <div class="flex gap-6 items-start">
                                <div class="text-center">
                                  <.avatar 
                                    src="/images/avatars/female-professional.jpg"
                                    alt="User with 3 notifications"
                                    notification_count={3}
                                    size="lg"
                                  />
                                  <p class="text-xs text-gray-600 mt-2 leading-none">3 messages</p>
                                </div>
                                <div class="text-center">
                                  <.avatar 
                                    initials="AB"
                                    notification_count={12}
                                    size="lg"
                                  />
                                  <p class="text-xs text-gray-600 mt-2 leading-none">12 notifications</p>
                                </div>
                                <div class="text-center">
                                  <.avatar 
                                    initials="XY"
                                    notification_count={99}
                                    size="lg"
                                    class="bg-blue-100 text-blue-600"
                                  />
                                  <p class="text-xs text-gray-600 mt-2 leading-none">99 items</p>
                                </div>
                                <div class="text-center">
                                  <.avatar 
                                    initials="OP"
                                    notification_count={150}
                                    size="lg"
                                    class="bg-green-100 text-green-600"
                                  />
                                  <p class="text-xs text-gray-600 mt-2 leading-none">99+ items</p>
                                </div>
                              </div>
                            </div>
                          </div>
                          """,
                          imports: [LesComponentsWeb.Components.Avatar]
                        )

  @interactive_example compile_component(
                         """
                         <div class="space-y-6">
                           <div>
                             <h4 class="text-sm font-medium text-gray-700 mb-3">Clickable Avatars</h4>
                             <%= if @clicked_avatar do %>
                               <div class="mb-4 p-3 bg-blue-50 border border-blue-200 rounded-md">
                                 <p class="text-sm text-blue-800">
                                   <strong>Clicked:</strong> {@clicked_avatar}
                                 </p>
                               </div>
                             <% end %>
                             
                             <div class="flex gap-4 items-center">
                               <.avatar 
                                 src="/images/avatars/male-professional.jpg"
                                 alt="John Doe"
                                 phx-click="avatar_clicked"
                                 phx-value-name="John Doe"
                                 class="cursor-pointer hover:opacity-80 transition-opacity"
                                 size="lg"
                               />
                               <.avatar 
                                 initials="JA"
                                 phx-click="avatar_clicked"
                                 phx-value-name="Jane Anderson"
                                 class="cursor-pointer hover:opacity-80 transition-opacity bg-purple-100 text-purple-600"
                                 size="lg"
                               />
                               <.avatar 
                                 phx-click="avatar_clicked"
                                 phx-value-name="Guest User"
                                 class="cursor-pointer hover:opacity-80 transition-opacity"
                                 size="lg"
                               >
                                 <.icon name="hero-user" class="w-6 h-6" />
                               </.avatar>
                             </div>
                           </div>
                         </div>
                         """,
                         imports: [
                           LesComponentsWeb.Components.Avatar,
                           LesComponentsWeb.CoreComponents
                         ]
                       )

  @group_example compile_component(
                   """
                   <div class="space-y-6">
                     <div>
                       <h4 class="text-sm font-medium text-gray-700 mb-3">Avatar Groups</h4>
                       <div class="space-y-4">
                         <div>
                           <p class="text-sm text-gray-600 mb-2">Team members (normal spacing):</p>
                           <.avatar_group>
                             <.avatar src="/images/avatars/male-professional.jpg" alt="User 1" />
                             <.avatar src="/images/avatars/female-professional.jpg" alt="User 2" />
                             <.avatar src="/images/avatars/male-business.jpg" alt="User 3" />
                             <.avatar initials="+5" class="bg-gray-100 text-gray-600" />
                           </.avatar_group>
                         </div>
                         
                         <div>
                           <p class="text-sm text-gray-600 mb-2">Collaborators (tight spacing):</p>
                           <.avatar_group spacing="tight">
                             <.avatar initials="AB" class="bg-red-100 text-red-600" />
                             <.avatar initials="CD" class="bg-blue-100 text-blue-600" />
                             <.avatar initials="EF" class="bg-green-100 text-green-600" />
                             <.avatar initials="GH" class="bg-purple-100 text-purple-600" />
                           </.avatar_group>
                         </div>
                         
                         <div>
                           <p class="text-sm text-gray-600 mb-2">Large group with mixed content:</p>
                           <.avatar_group>
                             <.avatar size="lg" src="/images/avatars/male-professional.jpg" alt="Team Lead" />
                             <.avatar size="lg" initials="AM" class="bg-blue-100 text-blue-600" />
                             <.avatar size="lg" initials="SK" class="bg-green-100 text-green-600" />
                             <.avatar size="lg" class="bg-yellow-100 text-yellow-600">
                               <.icon name="hero-building-office" class="w-6 h-6" />
                             </.avatar>
                             <.avatar size="lg" initials="+12" class="bg-gray-100 text-gray-600" />
                           </.avatar_group>
                         </div>
                       </div>
                     </div>
                   </div>
                   """,
                   imports: [LesComponentsWeb.Components.Avatar, LesComponentsWeb.CoreComponents]
                 )

  @comprehensive_example compile_component(
                           """
                           <div class="space-y-8">
                             <div>
                               <h4 class="text-sm font-medium text-gray-700 mb-4">User Profiles</h4>
                               <div class="space-y-4">
                                 <div class="flex items-center gap-4 p-4 border border-gray-200 rounded-lg">
                                   <.avatar 
                                     src="/images/avatars/male-professional.jpg"
                                     alt="John Doe"
                                     size="xl"
                                     status="online"
                                     notification_count={3}
                                   />
                                   <div>
                                     <h3 class="font-medium text-gray-900">John Doe</h3>
                                     <p class="text-sm text-gray-600">Senior Developer</p>
                                     <div class="flex items-center gap-1 mt-1">
                                       <div class="w-2 h-2 bg-green-500 rounded-full"></div>
                                       <span class="text-xs text-gray-500">Online now</span>
                                     </div>
                                   </div>
                                 </div>
                                 
                                 <div class="flex items-center gap-4 p-4 border border-gray-200 rounded-lg">
                                   <.avatar 
                                     initials="JS"
                                     size="xl"
                                     status="away"
                                     class="bg-purple-100 text-purple-600"
                                   />
                                   <div>
                                     <h3 class="font-medium text-gray-900">Jane Smith</h3>
                                     <p class="text-sm text-gray-600">Product Manager</p>
                                     <div class="flex items-center gap-1 mt-1">
                                       <div class="w-2 h-2 bg-yellow-500 rounded-full"></div>
                                       <span class="text-xs text-gray-500">Away - Back in 10 min</span>
                                     </div>
                                   </div>
                                 </div>
                               </div>
                             </div>
                             
                             <div>
                               <h4 class="text-sm font-medium text-gray-700 mb-4">Project Team</h4>
                               <div class="p-4 border border-gray-200 rounded-lg">
                                 <div class="flex items-center justify-between mb-3">
                                   <h3 class="font-medium text-gray-900">React Dashboard Project</h3>
                                   <span class="text-sm text-gray-500">8 members</span>
                                 </div>
                                 <.avatar_group>
                                   <.avatar src="/images/avatars/male-professional.jpg" alt="Project Lead" />
                                   <.avatar initials="AM" class="bg-blue-100 text-blue-600" />
                                   <.avatar initials="SK" class="bg-green-100 text-green-600" />
                                   <.avatar initials="MJ" class="bg-red-100 text-red-600" />
                                   <.avatar initials="LW" class="bg-purple-100 text-purple-600" />
                                   <.avatar initials="+3" class="bg-gray-100 text-gray-600" />
                                 </.avatar_group>
                               </div>
                             </div>
                             
                             <div>
                               <h4 class="text-sm font-medium text-gray-700 mb-4">Message Thread</h4>
                               <div class="space-y-3">
                                 <div class="flex items-start gap-3">
                                   <.avatar 
                                     src="/images/avatars/female-professional.jpg"
                                     alt="Sarah"
                                     size="sm"
                                     status="online"
                                   />
                                   <div class="flex-1 min-w-0">
                                     <div class="flex items-center gap-2">
                                       <span class="font-medium text-gray-900 text-sm">Sarah Wilson</span>
                                       <span class="text-xs text-gray-500">2 min ago</span>
                                     </div>
                                     <p class="text-sm text-gray-700 mt-1">Hey team, the new designs are ready for review!</p>
                                   </div>
                                 </div>
                                 
                                 <div class="flex items-start gap-3">
                                   <.avatar 
                                     initials="MK"
                                     size="sm"
                                     class="bg-green-100 text-green-600"
                                   />
                                   <div class="flex-1 min-w-0">
                                     <div class="flex items-center gap-2">
                                       <span class="font-medium text-gray-900 text-sm">Mike Kumar</span>
                                       <span class="text-xs text-gray-500">5 min ago</span>
                                     </div>
                                     <p class="text-sm text-gray-700 mt-1">Great! I'll take a look this afternoon.</p>
                                   </div>
                                 </div>
                               </div>
                             </div>
                           </div>
                           """,
                           imports: [
                             LesComponentsWeb.Components.Avatar,
                             LesComponentsWeb.CoreComponents
                           ]
                         )

  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:clicked_avatar, nil)
     |> assign(:page_title, "Avatar Component")
     |> assign(:simple_example, @simple_example)
     |> assign(:sizes_example, @sizes_example)
     |> assign(:fallbacks_example, @fallbacks_example)
     |> assign(:status_example, @status_example)
     |> assign(:notification_example, @notification_example)
     |> assign(:interactive_example, @interactive_example)
     |> assign(:group_example, @group_example)
     |> assign(:comprehensive_example, @comprehensive_example)}
  end

  def handle_event("avatar_clicked", %{"name" => name}, socket) do
    {:noreply, assign(socket, :clicked_avatar, name)}
  end

  def render(assigns) do
    ~H"""
    <Layouts.documentation flash={@flash} current_page="avatar">
      <div class="max-w-6xl mx-auto">
        <div class="mb-8">
          <h1 class="text-4xl font-bold text-gray-900 mb-4">Avatar</h1>
          <p class="text-lg text-gray-600 mb-6">
            Display user profile pictures, initials, or placeholder icons with status indicators and notifications.
          </p>
        </div>

        <div class="space-y-12">
          <!-- Basic Example -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Basic Example</h2>
            <.preview id="basic-example" example={@simple_example} />
          </section>
          
    <!-- Sizes -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Sizes</h2>
            <p class="text-gray-600 mb-6">
              Different sizes for various contexts and visual hierarchy needs.
            </p>
            <.preview id="sizes-preview" example={@sizes_example} />
          </section>
          
    <!-- Fallbacks -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Fallback Options</h2>
            <p class="text-gray-600 mb-6">
              When images aren't available, display initials, custom icons, or default user icons.
            </p>
            <.preview id="fallbacks-preview" example={@fallbacks_example} />
          </section>
          
    <!-- Status Indicators -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Status Indicators</h2>
            <p class="text-gray-600 mb-6">
              Show user presence and availability with colored status indicators.
            </p>
            <.preview id="status-preview" example={@status_example} />
          </section>
          
    <!-- Notification Badges -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Notification Badges</h2>
            <p class="text-gray-600 mb-6">
              Display unread counts and notifications with numbered badges.
            </p>
            <.preview id="notification-preview" example={@notification_example} />
          </section>
          
    <!-- Interactive -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Interactive Avatars</h2>
            <p class="text-gray-600 mb-6">
              Make avatars clickable for profile views, user selection, or other actions.
            </p>
            <.preview
              id="interactive-preview"
              example={@interactive_example}
              props={%{clicked_avatar: @clicked_avatar}}
            />
          </section>
          
    <!-- Avatar Groups -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Avatar Groups</h2>
            <p class="text-gray-600 mb-6">
              Display multiple users in overlapping groups with proper spacing and visual hierarchy.
            </p>
            <.preview id="group-preview" example={@group_example} />
          </section>
          
    <!-- Comprehensive -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Real-world Examples</h2>
            <p class="text-gray-600 mb-6">
              Common patterns and use cases for avatars in typical application interfaces.
            </p>
            <.preview id="comprehensive-preview" example={@comprehensive_example} />
          </section>
        </div>
      </div>
    </Layouts.documentation>
    """
  end
end
