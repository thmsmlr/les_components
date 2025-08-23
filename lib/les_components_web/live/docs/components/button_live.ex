defmodule LesComponentsWeb.Docs.Components.ButtonLive do
  use LesComponentsWeb, :live_view

  import LesComponentsWeb.Components.Preview

  # Compile all examples at compile time with button imports
  @variants_example compile_component(
                      """
                      <div class="flex gap-4 flex-wrap items-center">
                        <.button variant="default">Default</.button>
                        <.button variant="destructive">Destructive</.button>
                        <.button variant="outline">Outline</.button>
                        <.button variant="secondary">Secondary</.button>
                        <.button variant="ghost">Ghost</.button>
                        <.button variant="link">Link</.button>
                      </div>
                      """,
                      imports: [LesComponentsWeb.Components.Button]
                    )

  @sizes_example compile_component(
                   """
                   <div class="flex gap-4 flex-wrap items-center">
                     <.button size="sm">Small</.button>
                     <.button size="default">Default</.button>
                     <.button size="lg">Large</.button>
                     <.button size="icon" aria-label="Settings">
                       <svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                         <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10.325 4.317c.426-1.756 2.924-1.756 3.35 0a1.724 1.724 0 002.573 1.066c1.543-.94 3.31.826 2.37 2.37a1.724 1.724 0 001.065 2.572c1.756.426 1.756 2.924 0 3.35a1.724 1.724 0 00-1.066 2.573c.94 1.543-.826 3.31-2.37 2.37a1.724 1.724 0 00-2.572 1.065c-.426 1.756-2.924 1.756-3.35 0a1.724 1.724 0 00-2.573-1.066c-1.543.94-3.31-.826-2.37-2.37a1.724 1.724 0 00-1.065-2.572c-1.756-.426-1.756-2.924 0-3.35a1.724 1.724 0 001.066-2.573c-.94-1.543.826-3.31 2.37-2.37.996.608 2.296.07 2.572-1.065z" />
                         <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                       </svg>
                     </.button>
                   </div>
                   """,
                   imports: [LesComponentsWeb.Components.Button]
                 )

  @states_example compile_component(
                    """
                    <div class="space-y-6">
                      <div>
                        <h4 class="text-sm font-medium text-gray-700 mb-3">Basic States</h4>
                        <div class="flex gap-4 flex-wrap items-center">
                          <.button>Normal</.button>
                          <.button disabled>Disabled</.button>
                        </div>
                      </div>
                      
                      <div>
                        <h4 class="text-sm font-medium text-gray-700 mb-3">Manual Loading (Controlled)</h4>
                        <div class="flex gap-4 flex-wrap items-center">
                          <.button loading={false}>Not Loading</.button>
                          <.button loading={true}>Loading</.button>
                          <.button loading={true} loading_text="Saving...">Custom Text</.button>
                        </div>
                      </div>
                      
                      <div>
                        <h4 class="text-sm font-medium text-gray-700 mb-3">Enhanced phx-click-loading</h4>
                        <div class="flex gap-4 flex-wrap items-center">
                          <.button loading="phx-click-loading" phx-click="demo_action">
                            Easy Auto Loading
                          </.button>
                          <.button loading="phx-click-loading" loading_text="Saving..." phx-click="demo_action">
                            Custom Loading Text
                          </.button>
                          <.button loading="phx-click-loading" variant="destructive" phx-click="demo_action">
                            Delete Item
                          </.button>
                        </div>
                      </div>
                      
                      <div>
                        <h4 class="text-sm font-medium text-gray-700 mb-3">Advanced phx-click-loading (Manual CSS)</h4>
                        <div class="flex gap-4 flex-wrap items-center">
                          <.button phx-click="demo_action" class="phx-click-loading:opacity-50 phx-click-loading:cursor-wait">
                            <span class="phx-click-loading:hidden">Advanced Control</span>
                            <span class="hidden phx-click-loading:inline-flex phx-click-loading:items-center">
                              <svg class="animate-spin -ml-1 mr-2 h-4 w-4" fill="none" viewBox="0 0 24 24">
                                <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                                <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4z"></path>
                              </svg>
                              Processing...
                            </span>
                          </.button>
                        </div>
                      </div>
                    </div>
                    """,
                    imports: [LesComponentsWeb.Components.Button]
                  )

  @interactive_example compile_component(
                         """
                         <div class="flex gap-4 flex-wrap items-center">
                           <%= if @clicked_button do %>
                             <div class="w-full mb-4 p-3 bg-blue-50 border border-blue-200 rounded-md">
                               <p class="text-sm text-blue-800">
                                 <strong>Clicked:</strong> <%= @clicked_button %>
                               </p>
                             </div>
                           <% end %>

                           <.button phx-click="button_clicked" phx-value-button="Primary Action">
                             Primary Action
                           </.button>
                           <.button variant="outline" phx-click="button_clicked" phx-value-button="Secondary">
                             Secondary
                           </.button>
                           <.button variant="destructive" phx-click="button_clicked" phx-value-button="Delete">
                             Delete
                           </.button>
                         </div>
                         """,
                         imports: [LesComponentsWeb.Components.Button]
                       )

  @simple_example compile_component(
                    """
                    <.button>Click me</.button>
                    """,
                    imports: [LesComponentsWeb.Components.Button]
                  )

  @button_groups_example compile_component(
                           """
                           <div class="space-y-8">
                             <div>
                               <h4 class="text-sm font-medium text-gray-700 mb-3">Horizontal Button Group</h4>
                               <.button_group>
                                 <.button variant="outline">Left</.button>
                                 <.button variant="outline">Center</.button>
                                 <.button variant="outline">Right</.button>
                               </.button_group>
                             </div>

                             <div>
                               <h4 class="text-sm font-medium text-gray-700 mb-3">Vertical Button Group</h4>
                               <.button_group orientation="vertical">
                                 <.button variant="outline">Top</.button>
                                 <.button variant="outline">Middle</.button>
                                 <.button variant="outline">Bottom</.button>
                               </.button_group>
                             </div>

                             <div>
                               <h4 class="text-sm font-medium text-gray-700 mb-3">Mixed Variants Group</h4>
                               <.button_group>
                                 <.button variant="secondary">Edit</.button>
                                 <.button variant="secondary">View</.button>
                                 <.button variant="destructive">Delete</.button>
                               </.button_group>
                             </div>

                             <div>
                               <h4 class="text-sm font-medium text-gray-700 mb-3">Icon Button Group</h4>
                               <.button_group>
                                 <.button variant="outline" size="icon" aria-label="Bold">
                                   <svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                     <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 4h8a4 4 0 1 1 0 8H6z" />
                                     <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 12h9a4 4 0 1 1 0 8H6z" />
                                   </svg>
                                 </.button>
                                 <.button variant="outline" size="icon" aria-label="Italic">
                                   <svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                     <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 4h-9m4 16H5m4-8h6m-5 4h6" />
                                   </svg>
                                 </.button>
                                 <.button variant="outline" size="icon" aria-label="Underline">
                                   <svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                     <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 19h12M8 4v8a4 4 0 1 0 8 0V4" />
                                   </svg>
                                 </.button>
                               </.button_group>
                             </div>

                             <div>
                               <h4 class="text-sm font-medium text-gray-700 mb-3">Button Group with Dropdown</h4>
                               <.button_group>
                                 <.button variant="outline">New</.button>
                                 <.button variant="outline">Save</.button>
                                 <.dropdown id="actions-dropdown" class="inline-flex">
                                   <:trigger :let={attrs}>
                                     <.button variant="outline" {attrs}>
                                       Actions
                                       <svg class="ml-1 h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                         <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7" />
                                       </svg>
                                     </.button>
                                   </:trigger>
                                   <.dropdown_item>Export</.dropdown_item>
                                   <.dropdown_item>Import</.dropdown_item>
                                   <.dropdown_separator />
                                   <.dropdown_item>Settings</.dropdown_item>
                                 </.dropdown>
                               </.button_group>
                             </div>

                             <div>
                               <h4 class="text-sm font-medium text-gray-700 mb-3">Split Button with Dropdown</h4>
                               <.button_group>
                                 <.button variant="default">Deploy Now</.button>
                                 <.dropdown id="deploy-options-dropdown" class="inline-flex">
                                   <:trigger :let={attrs}>
                                     <.button variant="default" size="icon" {attrs} aria-label="Deploy options">
                                       <svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                         <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7" />
                                       </svg>
                                     </.button>
                                   </:trigger>
                                   <.dropdown_item>Deploy to Staging</.dropdown_item>
                                   <.dropdown_item>Deploy to Production</.dropdown_item>
                                   <.dropdown_separator />
                                   <.dropdown_item>Rollback</.dropdown_item>
                                 </.dropdown>
                               </.button_group>
                             </div>
                           </div>
                           """,
                           imports: [
                             LesComponentsWeb.Components.Button,
                             LesComponentsWeb.Components.Dropdown
                           ]
                         )

  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:clicked_button, nil)
     |> assign(:page_title, "Button Component")
     |> assign(:simple_example, @simple_example)
     |> assign(:variants_example, @variants_example)
     |> assign(:sizes_example, @sizes_example)
     |> assign(:states_example, @states_example)
     |> assign(:interactive_example, @interactive_example)
     |> assign(:button_groups_example, @button_groups_example)}
  end

  def handle_event("button_clicked", %{"button" => button_name}, socket) do
    {:noreply, assign(socket, :clicked_button, button_name)}
  end

  def handle_event("demo_action", _params, socket) do
    # Simulate some async work
    Process.sleep(1500)
    {:noreply, socket}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={nil}>
      <div class="max-w-6xl mx-auto px-4 py-8">
        <div class="mb-8">
          <h1 class="text-4xl font-bold text-gray-900 mb-4">Button</h1>
          <p class="text-lg text-gray-600 mb-6">
            Displays a clickable button component with multiple variants, sizes, and states following shadcn/ui design patterns.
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
              Different visual styles for various use cases and contexts.
            </p>
            <.preview id="variants-preview" example={@variants_example} />
          </section>
          
    <!-- Sizes -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Sizes</h2>
            <p class="text-gray-600 mb-6">
              Different sizes for various layout needs and visual hierarchy.
            </p>
            <.preview id="sizes-preview" example={@sizes_example} />
          </section>
          
    <!-- States -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">States</h2>
            <p class="text-gray-600 mb-6">
              Different button states including disabled and loading.
            </p>
            <.preview id="states-preview" example={@states_example} />
          </section>
          
    <!-- Interactive -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Interactive Example</h2>
            <p class="text-gray-600 mb-6">
              Buttons with LiveView event handlers that respond to clicks.
            </p>
            <.preview
              id="interactive-preview"
              example={@interactive_example}
              clicked_button={@clicked_button}
            />
          </section>
          
    <!-- Button Groups -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Button Groups</h2>
            <p class="text-gray-600 mb-6">
              Group related buttons together with seamless borders and consistent styling. Supports both horizontal and vertical orientations.
            </p>
            <.preview id="button-groups-preview" example={@button_groups_example} />
          </section>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
