defmodule LesComponentsWeb.Docs.Components.CardLive do
  use LesComponentsWeb, :live_view

  import LesComponentsWeb.Components.Preview

  # Compile all examples at compile time with card imports
  @simple_example compile_component(
                    """
                    <.card>
                      <:title>Card Title</:title>
                      <:description>Card Description</:description>
                      <:content>
                        <p>Card Content</p>
                      </:content>
                    </.card>
                    """,
                    imports: [LesComponentsWeb.Components.Card]
                  )

  @variants_example compile_component(
                      """
                      <div class="grid gap-6 md:grid-cols-2">
                        <.card>
                          <:title>Default Card</:title>
                          <:description>
                            A basic card with header, content, and standard styling.
                          </:description>
                          <:content>
                            <p class="text-sm text-gray-600">
                              This is the default card appearance with subtle shadows and rounded corners.
                            </p>
                          </:content>
                        </.card>

                        <.card class="border-blue-200 bg-blue-50">
                          <:title class="text-blue-900">Colored Card</:title>
                          <:description class="text-blue-700">
                            Custom styling with colored background and border.
                          </:description>
                          <:content>
                            <p class="text-sm text-blue-800">
                              You can customize cards with your own color schemes and styling.
                            </p>
                          </:content>
                        </.card>
                      </div>
                      """,
                      imports: [LesComponentsWeb.Components.Card]
                    )

  @with_footer_example compile_component(
                         """
                         <div class="max-w-md">
                           <.card>
                             <:title>Settings</:title>
                             <:description>
                               Manage your account settings and preferences.
                             </:description>
                             <:content>
                               <div class="space-y-2">
                                 <div class="flex items-center justify-between">
                                   <span class="text-sm">Notifications</span>
                                   <input type="checkbox" class="rounded" checked />
                                 </div>
                                 <div class="flex items-center justify-between">
                                   <span class="text-sm">Marketing emails</span>
                                   <input type="checkbox" class="rounded" />
                                 </div>
                               </div>
                             </:content>
                             <:footer class="gap-2">
                               <.button variant="outline" class="flex-1">Cancel</.button>
                               <.button class="flex-1">Save</.button>
                             </:footer>
                           </.card>
                         </div>
                         """,
                         imports: [
                           LesComponentsWeb.Components.Card,
                           LesComponentsWeb.Components.Button
                         ]
                       )

  @interactive_example compile_component(
                         """
                         <div class="grid gap-4 md:grid-cols-3">
                           <%= for {title, description, index} <- [
                             {"Product A", "High-quality product with great features", 1},
                             {"Product B", "Affordable option with solid performance", 2}, 
                             {"Product C", "Premium choice for professionals", 3}
                           ] do %>
                             <.card 
                               class="cursor-pointer hover:shadow-lg transition-all duration-200 hover:-translate-y-1" 
                               phx-click="card_clicked" 
                               phx-value-card={index}
                             >
                               <:title><%= title %></:title>
                               <:description>
                                 <%= description %>
                               </:description>
                               <:content>
                                 <div class="flex items-center justify-between">
                                   <span class="text-2xl font-bold">$<%= index * 99 %></span>
                                   <span class="text-sm text-green-600 bg-green-100 px-2 py-1 rounded-full">
                                     Popular
                                   </span>
                                 </div>
                               </:content>
                               <:footer>
                                 <.button class="w-full">Select Plan</.button>
                               </:footer>
                             </.card>
                           <% end %>
                         </div>

                         <%= if @selected_card do %>
                           <div class="mt-6 p-4 bg-blue-50 border border-blue-200 rounded-lg">
                             <p class="text-sm text-blue-800">
                               <strong>Selected:</strong> Card #<%= @selected_card %>
                             </p>
                           </div>
                         <% end %>
                         """,
                         imports: [
                           LesComponentsWeb.Components.Card,
                           LesComponentsWeb.Components.Button
                         ]
                       )

  @layout_examples compile_component(
                     """
                     <div class="space-y-8">
                       <!-- Single Column Layout -->
                       <div>
                         <h4 class="text-lg font-medium mb-4">Single Column</h4>
                         <div class="max-w-md">
                           <.card>
                             <:title>Newsletter Signup</:title>
                             <:description>
                               Stay updated with our latest news and offers.
                             </:description>
                             <:content>
                               <div class="space-y-3">
                                 <input 
                                   type="email" 
                                   placeholder="Enter your email" 
                                   class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                                 />
                               </div>
                             </:content>
                             <:footer>
                               <.button class="w-full">Subscribe</.button>
                             </:footer>
                           </.card>
                         </div>
                       </div>

                       <!-- Grid Layout -->
                       <div>
                         <h4 class="text-lg font-medium mb-4">Grid Layout</h4>
                         <div class="grid gap-6 md:grid-cols-2 lg:grid-cols-3">
                           <%= for {icon, title, desc} <- [
                             {"⚡", "Fast", "Lightning-fast performance"},
                             {"🔒", "Secure", "Enterprise-grade security"},
                             {"🌍", "Global", "Worldwide availability"},
                             {"📱", "Mobile", "Mobile-first design"},
                             {"🎨", "Beautiful", "Stunning visual design"},
                             {"🚀", "Scalable", "Grows with your business"}
                           ] do %>
                             <.card>
                               <:content class="pt-6">
                                 <div class="text-center space-y-3">
                                   <div class="text-4xl"><%= icon %></div>
                                   <h3 class="text-lg font-semibold"><%= title %></h3>
                                   <p class="text-sm text-gray-600"><%= desc %></p>
                                 </div>
                               </:content>
                             </.card>
                           <% end %>
                         </div>
                       </div>

                       <!-- Dashboard Layout -->
                       <div>
                         <h4 class="text-lg font-medium mb-4">Dashboard Stats</h4>
                         <div class="grid gap-4 md:grid-cols-4">
                           <%= for {label, value, trend} <- [
                             {"Total Sales", "$24,500", "+12%"},
                             {"New Users", "1,234", "+5%"},
                             {"Conversion", "3.2%", "-2%"},
                             {"Revenue", "$12,345", "+8%"}
                           ] do %>
                             <.card>
                               <:content class="p-6">
                                 <div class="space-y-2">
                                   <p class="text-sm text-gray-600"><%= label %></p>
                                   <div class="space-y-1">
                                     <p class="text-2xl font-bold"><%= value %></p>
                                     <span class={[
                                       "inline-block text-xs px-2 py-1 rounded-full",
                                       if(String.starts_with?(trend, "+"), do: "text-green-600 bg-green-100", else: "text-red-600 bg-red-100")
                                     ]}>
                                       <%= trend %>
                                     </span>
                                   </div>
                                 </div>
                               </:content>
                             </.card>
                           <% end %>
                         </div>
                       </div>
                     </div>
                     """,
                     imports: [
                       LesComponentsWeb.Components.Card,
                       LesComponentsWeb.Components.Button
                     ]
                   )

  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:selected_card, nil)
     |> assign(:page_title, "Card Component")
     |> assign(:simple_example, @simple_example)
     |> assign(:variants_example, @variants_example)
     |> assign(:with_footer_example, @with_footer_example)
     |> assign(:interactive_example, @interactive_example)
     |> assign(:layout_examples, @layout_examples)}
  end

  def handle_event("card_clicked", %{"card" => card_id}, socket) do
    {:noreply, assign(socket, :selected_card, card_id)}
  end

  def render(assigns) do
    ~H"""
    <Layouts.documentation flash={@flash} current_page="card">
      <div class="max-w-6xl mx-auto">
        <div class="mb-8">
          <h1 class="text-4xl font-bold text-gray-900 mb-4">Card</h1>
          <p class="text-lg text-gray-600 mb-6">
            Displays content and actions on a single topic with consistent styling and flexible layout options following shadcn/ui design patterns.
          </p>
        </div>

        <div class="space-y-12">
          <!-- Basic Example -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Basic Example</h2>
            <p class="text-gray-600 mb-6">
              A simple card with header, title, description, and content.
            </p>
            <.preview id="basic-example" example={@simple_example} />
          </section>
          
    <!-- Variants -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Variants</h2>
            <p class="text-gray-600 mb-6">
              Cards can be customized with different styling, colors, and layouts.
            </p>
            <.preview id="variants-preview" example={@variants_example} />
          </section>
          
    <!-- With Footer -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">With Footer</h2>
            <p class="text-gray-600 mb-6">
              Cards can include a footer section for actions like buttons or additional information.
            </p>
            <.preview id="with-footer-preview" example={@with_footer_example} />
          </section>
          
    <!-- Interactive -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Interactive Cards</h2>
            <p class="text-gray-600 mb-6">
              Cards can be interactive with hover effects and click handlers for LiveView integration.
            </p>
            <.preview
              id="interactive-preview"
              example={@interactive_example}
              selected_card={@selected_card}
            />
          </section>
          
    <!-- Layout Examples -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Layout Examples</h2>
            <p class="text-gray-600 mb-6">
              Common card layout patterns for different use cases including forms, feature grids, and dashboard stats.
            </p>
            <.preview id="layout-examples-preview" example={@layout_examples} />
          </section>
        </div>
      </div>
    </Layouts.documentation>
    """
  end
end
