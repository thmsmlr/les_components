defmodule LesComponentsWeb.Docs.Components.CopyToClipboardButtonLive do
  use LesComponentsWeb, :live_view

  import LesComponentsWeb.Components.Preview

  # Compile all examples at compile time with component imports
  @basic_example compile_component(
                   """
                   <.copy_to_clipboard_button text="Hello, World!" label="Copy" />
                   """,
                   imports: [LesComponentsWeb.Components.CopyToClipboardButton]
                 )

  @variants_example compile_component(
                      """
                      <div class="flex gap-4 flex-wrap items-center">
                        <.copy_to_clipboard_button text="Default variant" variant="default" label="Default" />
                        <.copy_to_clipboard_button text="Outline variant" variant="outline" label="Outline" />
                        <.copy_to_clipboard_button text="Secondary variant" variant="secondary" label="Secondary" />
                        <.copy_to_clipboard_button text="Ghost variant" variant="ghost" label="Ghost" />
                        <.copy_to_clipboard_button text="Link variant" variant="link" label="Link" />
                      </div>
                      """,
                      imports: [LesComponentsWeb.Components.CopyToClipboardButton]
                    )

  @sizes_example compile_component(
                   """
                   <div class="flex gap-4 flex-wrap items-center">
                     <.copy_to_clipboard_button text="Small button" size="sm" label="Small" />
                     <.copy_to_clipboard_button text="Default size" size="default" label="Default" />
                     <.copy_to_clipboard_button text="Extra small" size="xs" label="XS" />
                     <.copy_to_clipboard_button text="Icon only" />
                   </div>
                   """,
                   imports: [LesComponentsWeb.Components.CopyToClipboardButton]
                 )

  @use_cases_example compile_component(
                       """
                       <div class="space-y-6">
                         <div>
                           <h4 class="text-sm font-medium text-gray-700 mb-3">API Key</h4>
                           <div class="flex items-center gap-3">
                             <code class="px-3 py-2 bg-gray-100 rounded font-mono text-sm">sk-1234567890abcdef</code>
                             <.copy_to_clipboard_button 
                               text="sk-1234567890abcdef" 
                               variant="ghost"
                             />
                           </div>
                         </div>
                         <div>
                           <h4 class="text-sm font-medium text-gray-700 mb-3">Installation Command</h4>
                           <div class="flex items-center gap-3">
                             <code class="px-3 py-2 bg-gray-900 text-white rounded font-mono text-sm">npm install my-package</code>
                             <.copy_to_clipboard_button 
                               text="npm install my-package" 
                               label="Copy" 
                               size="sm"
                             />
                           </div>
                         </div>
                         <div>
                           <h4 class="text-sm font-medium text-gray-700 mb-3">Share URL</h4>
                           <div class="flex items-center gap-3">
                             <.input
                               name="share_url"
                               value="https://example.com/shared/document/123"
                               readonly
                               class="flex-1"
                             />
                             <.copy_to_clipboard_button 
                               text="https://example.com/shared/document/123" 
                               label="Copy Link"
                               success_text="Link copied!"
                             />
                           </div>
                         </div>
                       </div>
                       """,
                       imports: [
                         LesComponentsWeb.Components.CopyToClipboardButton,
                         LesComponentsWeb.Components.Input
                       ]
                     )

  @custom_messages_example compile_component(
                             """
                             <div class="flex gap-4 flex-wrap items-center">
                               <.copy_to_clipboard_button 
                                 text="Default messages" 
                                 label="Default"
                               />
                               <.copy_to_clipboard_button 
                                 text="Custom success message" 
                                 label="Custom Success"
                                 success_text="✅ Copied!"
                               />
                               <.copy_to_clipboard_button 
                                 text="Custom error message" 
                                 label="Custom Error"
                                 error_text="❌ Copy failed"
                               />
                               <.copy_to_clipboard_button 
                                 text="Both custom" 
                                 label="Both Custom"
                                 success_text="Perfect! 🎉"
                                 error_text="Oops! 😓"
                               />
                             </div>
                             """,
                             imports: [LesComponentsWeb.Components.CopyToClipboardButton]
                           )

  @interactive_example compile_component(
                         """
                         <div class="space-y-4">
                           <div class="flex gap-4 flex-wrap items-center">
                             <.copy_to_clipboard_button 
                               text="First example text" 
                               label="Copy Text 1"
                             />
                             <.copy_to_clipboard_button 
                               text="Second example text" 
                               label="Copy Text 2"
                               variant="outline"
                             />
                             <.copy_to_clipboard_button 
                               text="Third example text" 
                               label="Copy Text 3"
                               variant="secondary"
                             />
                           </div>
                         </div>
                         """,
                         imports: [LesComponentsWeb.Components.CopyToClipboardButton]
                       )

  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Copy to Clipboard Button Component")
     |> assign(:basic_example, @basic_example)
     |> assign(:variants_example, @variants_example)
     |> assign(:sizes_example, @sizes_example)
     |> assign(:use_cases_example, @use_cases_example)
     |> assign(:custom_messages_example, @custom_messages_example)
     |> assign(:interactive_example, @interactive_example)}
  end

  def render(assigns) do
    ~H"""
    <Layouts.documentation flash={@flash} current_page="copy_to_clipboard_button">
      <div class="space-y-12">
        <section class="space-y-4">
          <h1 class="text-4xl font-bold text-gray-900">Copy to Clipboard Button</h1>
          <p class="text-lg text-gray-600">
            A button component that copies text to the clipboard with visual feedback states and fallback support for older browsers.
          </p>
        </section>

        <div class="space-y-12">
          <!-- Basic Example -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Basic Example</h2>
            <p class="text-gray-600 mb-6">
              Simple copy-to-clipboard button with default styling and behavior.
            </p>
            <.preview id="basic-example" example={@basic_example} />
          </section>
          
    <!-- Variants -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Variants</h2>
            <p class="text-gray-600 mb-6">
              Different visual styles to match various design contexts and button hierarchies.
            </p>
            <.preview id="variants-preview" example={@variants_example} />
          </section>
          
    <!-- Sizes -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Sizes</h2>
            <p class="text-gray-600 mb-6">
              Various sizes including an icon-only variant for compact layouts.
            </p>
            <.preview id="sizes-preview" example={@sizes_example} />
          </section>
          
    <!-- Use Cases -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Common Use Cases</h2>
            <p class="text-gray-600 mb-6">
              Real-world examples showing how to integrate the copy button with different UI patterns.
            </p>
            <.preview id="use-cases-preview" example={@use_cases_example} />
          </section>
          
    <!-- Custom Messages -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Custom Messages</h2>
            <p class="text-gray-600 mb-6">
              Customize the success and error messages shown during copy operations.
            </p>
            <.preview id="custom-messages-preview" example={@custom_messages_example} />
          </section>
          
    <!-- Interactive Example -->
          <section>
            <h2 class="text-2xl font-semibold text-gray-900 mb-4">Interactive Example</h2>
            <p class="text-gray-600 mb-6">
              Try copying different texts and see the visual feedback states in action.
            </p>
            <.preview id="interactive-preview" example={@interactive_example} />
          </section>
        </div>
      </div>
    </Layouts.documentation>
    """
  end
end
