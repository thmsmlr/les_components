defmodule LesComponentsWeb.Docs.Components.BreadcrumbLive do
  use LesComponentsWeb, :live_view

  import LesComponentsWeb.Components.Preview

  # Compile all examples at compile time with breadcrumb imports
  @basic_example compile_component(
                   """
                   <.breadcrumb>
                     <.breadcrumb_item href="/">Home</.breadcrumb_item>
                     <.breadcrumb_separator type="chevron" />
                     <.breadcrumb_item href="/products">Products</.breadcrumb_item>
                     <.breadcrumb_separator type="chevron" />
                     <.breadcrumb_item>Laptops</.breadcrumb_item>
                   </.breadcrumb>
                   """,
                   imports: [LesComponentsWeb.Components.Breadcrumb]
                 )

  @variants_example compile_component(
                      """
                      <div class="space-y-6">
                        <div>
                          <h4 class="text-sm font-medium text-gray-700 mb-3">Default</h4>
                          <.breadcrumb variant="default">
                            <.breadcrumb_item href="/">Home</.breadcrumb_item>
                            <.breadcrumb_separator type="chevron" />
                            <.breadcrumb_item href="/docs">Docs</.breadcrumb_item>
                            <.breadcrumb_separator type="chevron" />
                            <.breadcrumb_item>Components</.breadcrumb_item>
                          </.breadcrumb>
                        </div>
                        
                        <div>
                          <h4 class="text-sm font-medium text-gray-700 mb-3">Minimal</h4>
                          <.breadcrumb variant="minimal">
                            <.breadcrumb_item href="/">Home</.breadcrumb_item>
                            <.breadcrumb_separator type="chevron" />
                            <.breadcrumb_item href="/docs">Docs</.breadcrumb_item>
                            <.breadcrumb_separator type="chevron" />
                            <.breadcrumb_item>Components</.breadcrumb_item>
                          </.breadcrumb>
                        </div>
                        
                        <div>
                          <h4 class="text-sm font-medium text-gray-700 mb-3">Bordered</h4>
                          <.breadcrumb variant="bordered">
                            <.breadcrumb_item href="/">Home</.breadcrumb_item>
                            <.breadcrumb_separator type="chevron" />
                            <.breadcrumb_item href="/docs">Docs</.breadcrumb_item>
                            <.breadcrumb_separator type="chevron" />
                            <.breadcrumb_item>Components</.breadcrumb_item>
                          </.breadcrumb>
                        </div>
                      </div>
                      """,
                      imports: [LesComponentsWeb.Components.Breadcrumb]
                    )

  @separators_example compile_component(
                        """
                        <div class="space-y-6">
                          <div>
                            <h4 class="text-sm font-medium text-gray-700 mb-3">Chevron (Default)</h4>
                            <.breadcrumb separator="chevron">
                              <.breadcrumb_item href="/">Home</.breadcrumb_item>
                              <.breadcrumb_separator type="chevron" />
                              <.breadcrumb_item href="/products">Products</.breadcrumb_item>
                              <.breadcrumb_separator type="chevron" />
                              <.breadcrumb_item>Electronics</.breadcrumb_item>
                            </.breadcrumb>
                          </div>
                          
                          <div>
                            <h4 class="text-sm font-medium text-gray-700 mb-3">Slash</h4>
                            <.breadcrumb separator="slash">
                              <.breadcrumb_item href="/">Home</.breadcrumb_item>
                              <.breadcrumb_separator type="slash" />
                              <.breadcrumb_item href="/products">Products</.breadcrumb_item>
                              <.breadcrumb_separator type="slash" />
                              <.breadcrumb_item>Electronics</.breadcrumb_item>
                            </.breadcrumb>
                          </div>
                          
                          <div>
                            <h4 class="text-sm font-medium text-gray-700 mb-3">Arrow</h4>
                            <.breadcrumb separator="arrow">
                              <.breadcrumb_item href="/">Home</.breadcrumb_item>
                              <.breadcrumb_separator type="arrow" />
                              <.breadcrumb_item href="/products">Products</.breadcrumb_item>
                              <.breadcrumb_separator type="arrow" />
                              <.breadcrumb_item>Electronics</.breadcrumb_item>
                            </.breadcrumb>
                          </div>
                          
                          <div>
                            <h4 class="text-sm font-medium text-gray-700 mb-3">Dot</h4>
                            <.breadcrumb separator="dot">
                              <.breadcrumb_item href="/">Home</.breadcrumb_item>
                              <.breadcrumb_separator type="dot" />
                              <.breadcrumb_item href="/products">Products</.breadcrumb_item>
                              <.breadcrumb_separator type="dot" />
                              <.breadcrumb_item>Electronics</.breadcrumb_item>
                            </.breadcrumb>
                          </div>
                        </div>
                        """,
                        imports: [LesComponentsWeb.Components.Breadcrumb]
                      )

  @navigation_example compile_component(
                        """
                        <div class="space-y-6">
                          <div>
                            <h4 class="text-sm font-medium text-gray-700 mb-3">Regular Links</h4>
                            <.breadcrumb>
                              <.breadcrumb_item href="/">Home</.breadcrumb_item>
                              <.breadcrumb_separator type="chevron" />
                              <.breadcrumb_item href="/dashboard">Dashboard</.breadcrumb_item>
                              <.breadcrumb_separator type="chevron" />
                              <.breadcrumb_item href="/settings">Settings</.breadcrumb_item>
                              <.breadcrumb_separator type="chevron" />
                              <.breadcrumb_item>Profile</.breadcrumb_item>
                            </.breadcrumb>
                          </div>
                          
                          <div>
                            <h4 class="text-sm font-medium text-gray-700 mb-3">LiveView Navigation</h4>
                            <.breadcrumb>
                              <.breadcrumb_item navigate="/">Home</.breadcrumb_item>
                              <.breadcrumb_separator type="chevron" />
                              <.breadcrumb_item navigate="/docs/components/button">Button Docs</.breadcrumb_item>
                              <.breadcrumb_separator type="chevron" />
                              <.breadcrumb_item>Current Page</.breadcrumb_item>
                            </.breadcrumb>
                          </div>
                        </div>
                        """,
                        imports: [LesComponentsWeb.Components.Breadcrumb]
                      )

  @interactive_example compile_component(
                         """
                         <div class="space-y-4">
                           <%= if @current_path do %>
                             <div class="mb-4 p-3 bg-blue-50 border border-blue-200 rounded-md">
                               <p class="text-sm text-blue-800">
                                 <strong>Navigation:</strong> You're viewing <%= @current_path %>
                               </p>
                             </div>
                           <% end %>

                           <.breadcrumb>
                             <.breadcrumb_item phx-click="navigate_to" phx-value-path="Home" class="cursor-pointer">
                               Home
                             </.breadcrumb_item>
                             <.breadcrumb_separator type="chevron" />
                             <.breadcrumb_item phx-click="navigate_to" phx-value-path="Dashboard" class="cursor-pointer">
                               Dashboard
                             </.breadcrumb_item>
                             <.breadcrumb_separator type="chevron" />
                             <.breadcrumb_item phx-click="navigate_to" phx-value-path="Settings" class="cursor-pointer">
                               Settings
                             </.breadcrumb_item>
                             <.breadcrumb_separator type="chevron" />
                             <.breadcrumb_item>Current Page</.breadcrumb_item>
                           </.breadcrumb>
                         </div>
                         """,
                         imports: [LesComponentsWeb.Components.Breadcrumb]
                       )

  @list_example compile_component(
                  """
                  <div class="space-y-6">
                    <div>
                      <h4 class="text-sm font-medium text-gray-700 mb-3">Using breadcrumb_list helper</h4>
                      <.breadcrumb_list
                        items={[
                          %{text: "Home", href: "/"},
                          %{text: "Products", href: "/products"},
                          %{text: "Electronics", href: "/products/electronics"},
                          %{text: "Laptops"}
                        ]}
                      />
                    </div>
                    
                    <div>
                      <h4 class="text-sm font-medium text-gray-700 mb-3">With different separator</h4>
                      <.breadcrumb_list
                        separator="slash"
                        variant="bordered"
                        items={[
                          %{text: "Home", navigate: "/"},
                          %{text: "Documentation", navigate: "/docs"},
                          %{text: "Components", navigate: "/docs/components"},
                          %{text: "Breadcrumb"}
                        ]}
                      />
                    </div>
                  </div>
                  """,
                  imports: [LesComponentsWeb.Components.Breadcrumb]
                )

  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:current_path, nil)
     |> assign(:page_title, "Breadcrumb Component")
     |> assign(:basic_example, @basic_example)
     |> assign(:variants_example, @variants_example)
     |> assign(:separators_example, @separators_example)
     |> assign(:navigation_example, @navigation_example)
     |> assign(:interactive_example, @interactive_example)
     |> assign(:list_example, @list_example)}
  end

  def handle_event("navigate_to", %{"path" => path}, socket) do
    {:noreply, assign(socket, :current_path, path)}
  end

  def render(assigns) do
    ~H"""
    <Layouts.documentation flash={@flash} current_page="breadcrumb">
      <div class="max-w-6xl mx-auto">
        <div class="mb-8">
          <h1 class="text-4xl font-bold text-gray-900 mb-4">Breadcrumb</h1>
          <p class="text-lg text-gray-600 mb-6">
            Displays hierarchical navigation with proper accessibility support and customizable separators.
            Perfect for showing the current page's location within your application's navigation structure.
          </p>
        </div>

        <div class="space-y-12">
          <!-- Basic Example -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Basic Example</h2>
            <p class="text-gray-600 mb-6">
              A simple breadcrumb showing the navigation hierarchy. The last item typically represents the current page and is not clickable.
            </p>
            <.preview id="basic-example" example={@basic_example} />
          </section>
          
    <!-- Variants -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Variants</h2>
            <p class="text-gray-600 mb-6">
              Different visual styles to match your application's design system.
            </p>
            <.preview id="variants-preview" example={@variants_example} />
          </section>
          
    <!-- Separators -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Separators</h2>
            <p class="text-gray-600 mb-6">
              Different separator styles to customize the visual connection between breadcrumb items.
            </p>
            <.preview id="separators-preview" example={@separators_example} />
          </section>
          
    <!-- Navigation Types -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Navigation Types</h2>
            <p class="text-gray-600 mb-6">
              Breadcrumbs support both regular links and LiveView navigation methods.
            </p>
            <.preview id="navigation-preview" example={@navigation_example} />
          </section>
          
    <!-- Interactive Example -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Interactive Example</h2>
            <p class="text-gray-600 mb-6">
              Click on breadcrumb items to see live interaction feedback.
            </p>
            <.preview
              id="interactive-preview"
              example={@interactive_example}
              props={%{current_path: @current_path}}
            />
          </section>
          
    <!-- List Helper -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">List Helper</h2>
            <p class="text-gray-600 mb-6">
              Use the <code class="px-2 py-1 bg-gray-100 rounded text-sm">breadcrumb_list</code>
              helper function
              for programmatic breadcrumb generation from data structures.
            </p>
            <.preview id="list-preview" example={@list_example} />
          </section>
          
    <!-- Usage Guidelines -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Usage Guidelines</h2>
            <div class="prose prose-gray max-w-none">
              <h3 class="text-lg font-semibold text-gray-900">Accessibility</h3>
              <ul class="text-gray-600">
                <li>
                  Breadcrumbs include proper ARIA labels and structured data markup for screen readers
                </li>
                <li>
                  The current page item includes <code>aria-current="page"</code> for accessibility
                </li>
                <li>Focus management is handled automatically for keyboard navigation</li>
              </ul>

              <h3 class="text-lg font-semibold text-gray-900 mt-6">Best Practices</h3>
              <ul class="text-gray-600">
                <li>Always include "Home" or your site's root as the first breadcrumb item</li>
                <li>Make the current page item non-clickable (no href/navigate/patch attributes)</li>
                <li>Keep breadcrumb labels short and descriptive</li>
                <li>Consider mobile responsiveness - breadcrumbs can get long on small screens</li>
                <li>Use consistent separator styles throughout your application</li>
              </ul>

              <h3 class="text-lg font-semibold text-gray-900 mt-6">When to Use</h3>
              <ul class="text-gray-600">
                <li>Multi-level navigation hierarchies (3+ levels deep)</li>
                <li>E-commerce product categories and subcategories</li>
                <li>Documentation sites with nested sections</li>
                <li>Admin panels with complex navigation structures</li>
              </ul>
            </div>
          </section>
        </div>
      </div>
    </Layouts.documentation>
    """
  end
end
