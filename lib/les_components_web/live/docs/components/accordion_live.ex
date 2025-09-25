defmodule LesComponentsWeb.Docs.Components.AccordionLive do
  use LesComponentsWeb, :live_view

  import LesComponentsWeb.Components.Preview

  # Compile all examples at compile time with accordion imports
  @basic_example compile_component(
                   """
                   <.accordion id="basic-accordion">
                     <.accordion_item value="item-1">
                       <:trigger>Is it accessible?</:trigger>
                       Yes. It adheres to the WAI-ARIA design pattern and supports keyboard navigation.
                     </.accordion_item>
                     
                     <.accordion_item value="item-2">
                       <:trigger>Is it styled?</:trigger>
                       Yes. It comes with default styles that match the shadcn/ui design system.
                     </.accordion_item>
                     
                     <.accordion_item value="item-3">
                       <:trigger>Is it animated?</:trigger>
                       Yes. The content expands and collapses with smooth native browser transitions.
                     </.accordion_item>
                   </.accordion>
                   """,
                   imports: [LesComponentsWeb.Components.Accordion]
                 )

  @types_example compile_component(
                   """
                   <div class="space-y-8">
                     <div>
                       <h4 class="text-sm font-medium text-gray-700 mb-3">Multiple Items</h4>
                       <.accordion id="multiple-accordion" type={:multiple}>
                         <.accordion_item value="multi-1">
                           <:trigger>First item</:trigger>
                           Multiple items can be open simultaneously.
                         </.accordion_item>
                         
                         <.accordion_item value="multi-2">
                           <:trigger>Second item</:trigger>
                           This item can be open at the same time as others.
                         </.accordion_item>
                         
                         <.accordion_item value="multi-3">
                           <:trigger>Third item</:trigger>
                           Perfect for FAQ sections or content comparison.
                         </.accordion_item>
                       </.accordion>
                     </div>
                   </div>
                   """,
                   imports: [LesComponentsWeb.Components.Accordion]
                 )

  @default_open_example compile_component(
                          """
                          <div class="space-y-8">
                            <div>
                              <h4 class="text-sm font-medium text-gray-700 mb-3">Default Open Items</h4>
                              <.accordion id="default-accordion">
                                <.accordion_item value="default-1" open={true}>
                                  <:trigger>Pre-opened item</:trigger>
                                  This item is open by default when the accordion loads.
                                </.accordion_item>
                                
                                <.accordion_item value="default-2">
                                  <:trigger>Closed item</:trigger>
                                  This item starts closed and can be opened by clicking.
                                </.accordion_item>
                              </.accordion>
                            </div>
                          </div>
                          """,
                          imports: [LesComponentsWeb.Components.Accordion]
                        )

  @complex_content_example compile_component(
                             """
                             <.accordion id="complex-content-accordion">
                               <.accordion_item value="complex-1">
                                 <:trigger>Rich Content Example</:trigger>
                                 <div class="space-y-4">
                                   <p class="text-gray-700">
                                     This accordion can contain any type of content, including:
                                   </p>
                                   <ul class="list-disc list-inside text-gray-600 space-y-1">
                                     <li>Unordered lists like this one</li>
                                     <li>Images and media</li>
                                     <li>Forms and interactive elements</li>
                                     <li>Code blocks and preformatted text</li>
                                   </ul>
                                   <div class="bg-gray-100 p-4 rounded-md">
                                     <code class="text-sm text-gray-800">console.log("Hello from accordion!");</code>
                                   </div>
                                 </div>
                               </.accordion_item>
                               
                               <.accordion_item value="complex-2">
                                 <:trigger>Interactive Content</:trigger>
                                 <div class="space-y-4">
                                   <p class="text-gray-700">You can even include interactive elements:</p>
                                   <div class="flex gap-2">
                                     <.button variant="outline" size="sm">Button 1</.button>
                                     <.button variant="outline" size="sm">Button 2</.button>
                                   </div>
                                   <div class="border border-gray-200 rounded-md p-4">
                                     <h5 class="font-medium text-gray-900 mb-2">Quick Form</h5>
                                     <div class="space-y-2">
                                       <.input name="quick_name" placeholder="Your name" />
                                       <textarea placeholder="Your message" rows="3" class="w-full px-3 py-2 border border-gray-300 rounded-md text-sm"></textarea>
                                     </div>
                                   </div>
                                 </div>
                               </.accordion_item>
                             </.accordion>
                             """,
                             imports: [
                               LesComponentsWeb.Components.Accordion,
                               LesComponentsWeb.Components.Button,
                               LesComponentsWeb.Components.Input
                             ]
                           )

  @simple_example compile_component(
                    """
                    <.accordion id="simple-accordion">
                      <.accordion_item value="item-1">
                        <:trigger>Click to expand</:trigger>
                        This is the content that will be revealed when you click the trigger above.
                      </.accordion_item>
                    </.accordion>
                    """,
                    imports: [LesComponentsWeb.Components.Accordion]
                  )

  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Accordion Component")
     |> assign(:simple_example, @simple_example)
     |> assign(:basic_example, @basic_example)
     |> assign(:types_example, @types_example)
     |> assign(:default_open_example, @default_open_example)
     |> assign(:complex_content_example, @complex_content_example)}
  end

  def render(assigns) do
    ~H"""
    <Layouts.documentation flash={@flash} current_page="accordion">
      <div class="max-w-6xl mx-auto">
        <div class="mb-8">
          <h1 class="text-4xl font-bold text-gray-900 mb-4">Accordion</h1>
          <p class="text-lg text-gray-600 mb-6">
            A vertically stacked set of interactive headings that each reveal an associated section of content.
            Built with accessible button + panel markup and animated entirely with Tailwind CSS classes plus a lightweight hook.
          </p>
        </div>

        <div class="space-y-12">
          <!-- Basic Example -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Basic Example</h2>
            <.preview id="basic-example" example={@simple_example} />
          </section>
          
    <!-- Full Example -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Full Example</h2>
            <p class="text-gray-600 mb-6">
              A complete accordion with multiple items demonstrating the default single-expand behavior.
            </p>
            <.preview id="full-example" example={@basic_example} />
          </section>
          
    <!-- Types -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Expansion Types</h2>
            <p class="text-gray-600 mb-6">
              Choose between single expansion (one item at a time) or multiple expansion (several items can be open simultaneously).
            </p>
            <.preview id="types-preview" example={@types_example} />
          </section>
          
    <!-- Default Open -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Default Open Items</h2>
            <p class="text-gray-600 mb-6">
              Set items to be open by default when the accordion first loads.
            </p>
            <.preview id="default-open-preview" example={@default_open_example} />
          </section>
          
    <!-- Complex Content -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Complex Content</h2>
            <p class="text-gray-600 mb-6">
              Accordion content can include any HTML elements, from simple text to interactive forms and media.
            </p>
            <.preview id="complex-content-preview" example={@complex_content_example} />
          </section>
        </div>
      </div>
    </Layouts.documentation>
    """
  end
end
