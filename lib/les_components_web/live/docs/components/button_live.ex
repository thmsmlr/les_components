defmodule LesComponentsWeb.Docs.Components.ButtonLive do
  use LesComponentsWeb, :live_view

  # Compiled examples import the button component directly
  import LesComponentsWeb.Components.Preview

  # Compile all examples at compile time with button imports
  @basic_example compile_component(
                   """
                   <div class="flex items-center gap-4 flex-wrap">
                     <.button>Default (outline)</.button>
                     <.button variant="primary">Primary</.button>
                     <.button variant="filled">Filled</.button>
                     <.button variant="danger">Danger</.button>
                     <.button variant="ghost">Ghost</.button>
                     <.button variant="subtle">Subtle</.button>
                   </div>
                   """,
                   imports: [LesComponentsWeb.Components.Button]
                 )

  @colors_example compile_component(
                    """
                    <div class="flex flex-wrap gap-2">
                      <.button variant="primary" color="zinc">Zinc</.button>
                      <.button variant="primary" color="red">Red</.button>
                      <.button variant="primary" color="emerald">Emerald</.button>
                      <.button variant="primary" color="sky">Sky</.button>
                      <.button variant="primary" color="violet">Violet</.button>
                      <.button variant="primary" color="rose">Rose</.button>
                    </div>
                    """,
                    imports: [LesComponentsWeb.Components.Button]
                  )

  @sizes_example compile_component(
                   """
                   <div class="flex items-center gap-4 flex-wrap">
                     <.button size="base">Base</.button>
                     <.button size="sm">Small</.button>
                     <.button size="xs">Extra small</.button>
                   </div>
                   """,
                   imports: [LesComponentsWeb.Components.Button, LesComponentsWeb.CoreComponents]
                 )

  @icons_example compile_component(
                   """
                   <div class="flex items-center gap-4 flex-wrap">
                     <.button square aria-label="More options">
                       <:leading icon="hero-ellipsis-horizontal" />
                     </.button>
                     <.button>
                       <:leading><.icon name="hero-arrow-down-tray" class="size-4 shrink-0" /></:leading>
                       Export
                     </.button>
                     <.button>
                       Open
                       <:trailing><.icon name="hero-chevron-down" class="size-4 shrink-0" /></:trailing>
                     </.button>
                     <.button variant="primary">
                       <:leading><.icon name="hero-plus" class="size-4 shrink-0" /></:leading>
                       Add Item
                     </.button>
                   </div>
                   """,
                   imports: [LesComponentsWeb.Components.Button, LesComponentsWeb.CoreComponents]
                 )

  @loading_example compile_component(
                     """
                     <div class="flex items-center gap-4 flex-wrap">
                       <%= if @clicked_save do %>
                         <div class="w-full mb-4 p-3 bg-green-50 border border-green-200 rounded-md">
                           <p class="text-sm text-green-800">
                             Save button was clicked! The uncontrolled loading state (:auto) was shown during the event.
                           </p>
                         </div>
                       <% end %>

                       <!-- Default: no loading -->
                       <.button>Default (no loading)</.button>

                       <!-- Uncontrolled (auto) - shows spinner during phx-click/submit -->
                       <.button loading="auto" phx-click="save" variant="primary">
                         Uncontrolled (auto)
                       </.button>

                       <!-- Controlled ON (true) - forced spinner/disabled -->
                       <.button loading={true} variant="outline">
                         <:spinner><.icon name="hero-arrow-path" class="size-4 animate-spin" /></:spinner>
                         Controlled (true)
                       </.button>

                       <!-- Controlled OFF (false) - explicitly not loading -->
                       <.button loading={false} variant="outline">Controlled (false)</.button>
                     </div>
                     """,
                     imports: [
                       LesComponentsWeb.Components.Button,
                       LesComponentsWeb.CoreComponents
                     ]
                   )

  @disable_with_example compile_component(
                          """
                          <.form for={%{}} as={:demo} phx-submit="save">
                            <.button loading="auto" type="submit" disable_with="Saving…" variant="primary">
                              <:leading icon="hero-arrow-path" />
                              Save with disable_with
                            </.button>
                          </.form>
                          """,
                          imports: [
                            LesComponentsWeb.Components.Button,
                            LesComponentsWeb.CoreComponents
                          ]
                        )

  @links_example compile_component(
                   """
                   <div class="flex items-center gap-4 flex-wrap">
                     <.button href="https://example.com">
                       External Link
                       <:trailing><.icon name="hero-arrow-up-right" class="size-4 shrink-0" /></:trailing>
                     </.button>
                     <.button navigate="/docs/components/dropdown" variant="primary">View Dropdown Docs</.button>
                     <.button patch="/docs/components/button?demo=patch" variant="ghost">
                       <:leading><.icon name="hero-arrow-path" class="size-4 shrink-0" /></:leading>
                       Patch Demo
                     </.button>
                   </div>
                   """,
                   imports: [LesComponentsWeb.Components.Button, LesComponentsWeb.CoreComponents]
                 )

  @full_width_example compile_component(
                        """
                        <div class="w-full max-w-sm">
                          <.button variant="primary" class="w-full">
                            <:leading><.icon name="hero-arrow-path" class="size-4 shrink-0" /></:leading>
                            Send invite
                          </.button>
                        </div>
                        """,
                        imports: [
                          LesComponentsWeb.Components.Button,
                          LesComponentsWeb.CoreComponents
                        ]
                      )

  @button_groups_example compile_component(
                           """
                           <div class="space-y-4">
                             <.button_group>
                               <.button>Oldest</.button>
                               <.button>Newest</.button>
                               <.button>Top</.button>
                             </.button_group>

                             <.button_group>
                               <.button square aria-label="Left align"> <:leading><.icon name="hero-bars-3-bottom-left" class="size-4 shrink-0" /></:leading> </.button>
                               <.button square aria-label="Center align"> <:leading><.icon name="hero-bars-3" class="size-4 shrink-0" /></:leading> </.button>
                               <.button square aria-label="Right align"> <:leading><.icon name="hero-bars-3-bottom-right" class="size-4 shrink-0" /></:leading> </.button>
                             </.button_group>

                             <.button_group>
                               <.button variant="primary"> <:leading><.icon name="hero-arrow-path" class="size-4 shrink-0" /></:leading> New product </.button>
                               <.button square variant="primary" aria-label="More options"> <:leading><.icon name="hero-chevron-down" class="size-4 shrink-0" /></:leading> </.button>
                             </.button_group>
                           </div>
                           """,
                           imports: [
                             LesComponentsWeb.Components.Button,
                             LesComponentsWeb.CoreComponents
                           ]
                         )

  @square_inset_example compile_component(
                          """
                          <div class="flex items-center gap-4 flex-wrap">
                            <.button square aria-label="Close"> <:leading><.icon name="hero-x-mark" class="size-4 shrink-0" /></:leading> </.button>
                            <.button variant="ghost" inset aria-label="Close (inset)"> <:leading><.icon name="hero-x-mark" class="size-4 shrink-0" /></:leading> </.button>
                            <.button variant="ghost" inset="right" aria-label="Next (inset right)"> <:leading><.icon name="hero-chevron-right" class="size-4 shrink-0" /></:leading> </.button>
                            <.button variant="subtle" inset="left" aria-label="Previous (inset left)"> <:leading><.icon name="hero-chevron-left" class="size-4 shrink-0" /></:leading> </.button>
                          </div>
                          """,
                          imports: [
                            LesComponentsWeb.Components.Button,
                            LesComponentsWeb.CoreComponents
                          ]
                        )

  def mount(_params, _session, socket) do
    {:ok,
     assign(socket,
       clicked_save: false,
       basic_example: @basic_example,
       colors_example: @colors_example,
       sizes_example: @sizes_example,
       icons_example: @icons_example,
       loading_example: @loading_example,
       disable_with_example: @disable_with_example,
       links_example: @links_example,
       full_width_example: @full_width_example,
       button_groups_example: @button_groups_example,
       square_inset_example: @square_inset_example
     )}
  end

  def handle_event("save", _params, socket) do
    # Simulate some processing time to show loading state
    Process.sleep(1000)
    {:noreply, assign(socket, clicked_save: true)}
  end

  def handle_event("save_no_loading", _params, socket) do
    # Simulate some processing time but no loading indicator
    Process.sleep(1000)
    {:noreply, assign(socket, clicked_save: true)}
  end

  def render(assigns) do
    ~H"""
    <Layouts.documentation flash={@flash} current_page="button">
      <div class="max-w-4xl mx-auto p-6 space-y-8">
        <div class="space-y-2">
          <h1 class="text-3xl font-bold tracking-tight">Button</h1>
          <p class="text-lg text-muted-foreground">
            A versatile button component with variants, sizes, icons, and controlled/uncontrolled loading states for Phoenix LiveView.
          </p>
        </div>
        
    <!-- Examples Section -->
        <section class="space-y-4">
          <h2 class="text-2xl font-semibold tracking-tight">Examples</h2>
          <.preview id="button-variants" example={@basic_example} />
        </section>
        
    <!-- Installation Section -->
        <section class="space-y-4">
          <h2 class="text-2xl font-semibold tracking-tight">Installation</h2>
          <div class="space-y-4">
            <p class="text-gray-600">
              Copy and paste the following code into your project.
            </p>

            <div class="bg-gray-900 text-gray-100 rounded-lg p-4 overflow-x-auto">
              <pre class="text-sm"><code phx-no-curly-interpolation>import LesComponentsWeb.Components.Button</code></pre>
            </div>
          </div>
        </section>
        
    <!-- Usage Section -->
        <section class="space-y-6">
          <h2 class="text-2xl font-semibold tracking-tight">Usage</h2>
          
    <!-- Variants -->
          <div class="space-y-4">
            <h3 class="text-xl font-medium">Variants</h3>
            <p class="text-sm text-gray-600">
              Use the <code class="bg-gray-100 px-1 rounded">variant</code>
              attribute to change the visual appearance.
            </p>
            <.preview id="button-variants-detail" example={@basic_example} />
          </div>
          
    <!-- Colors -->
          <div class="space-y-4">
            <h3 class="text-xl font-medium">Colors (Primary Variant)</h3>
            <p class="text-sm text-gray-600">
              The <code class="bg-gray-100 px-1 rounded">color</code>
              attribute only affects the <code class="bg-gray-100 px-1 rounded">primary</code>
              variant.
            </p>
            <.preview id="button-colors" example={@colors_example} />
          </div>
          
    <!-- Sizes -->
          <div class="space-y-4">
            <h3 class="text-xl font-medium">Sizes</h3>
            <p class="text-sm text-gray-600">
              Available sizes: <code class="bg-gray-100 px-1 rounded">base</code>
              (default), <code class="bg-gray-100 px-1 rounded">sm</code>, and <code class="bg-gray-100 px-1 rounded">xs</code>.
            </p>
            <.preview id="button-sizes" example={@sizes_example} />
          </div>
          
    <!-- Icons -->
          <div class="space-y-4">
            <h3 class="text-xl font-medium">Icons</h3>
            <p class="text-sm text-gray-600">
              Prefer the named slots <code class="bg-gray-100 px-1 rounded">&lt;:leading&gt;</code>
              and <code class="bg-gray-100 px-1 rounded">&lt;:trailing&gt;</code>.
              For convenience, you can pass an icon directly on the slot
              (e.g., <code class="bg-gray-100 px-1 rounded">&lt;:leading icon="hero-ellipsis-horizontal" /&gt;</code>)
              or provide arbitrary content inside the slot. Use
              <code class="bg-gray-100 px-1 rounded">square</code>
              for icon-only buttons.
            </p>
            <.preview id="button-icons" example={@icons_example} />
          </div>
          
    <!-- Loading States -->
          <div class="space-y-4">
            <h3 class="text-xl font-medium">Loading States</h3>
            <p class="text-sm text-gray-600">
              Loading is opt-in. Use <code class="bg-gray-100 px-1 rounded">loading="auto"</code>
              for LiveView-driven loading,
              or control explicitly with <code class="bg-gray-100 px-1 rounded">loading={true}</code>
              / <code class="bg-gray-100 px-1 rounded">loading={false}</code>.
              Add <code class="bg-gray-100 px-1 rounded">disable_with</code>
              to customize the loading text.
            </p>
            <.preview
              id="button-loading"
              example={@loading_example}
              props={%{clicked_save: @clicked_save}}
            />
            <div class="text-sm text-gray-600">
              <p class="mt-4">
                Add <code class="bg-gray-100 px-1 rounded">disable_with</code>
                to show custom text during loading while preserving the spinner:
              </p>
            </div>
            <.preview id="button-disable-with" example={@disable_with_example} />
          </div>
          
    <!-- Links -->
          <div class="space-y-4">
            <h3 class="text-xl font-medium">As Links</h3>
            <p class="text-sm text-gray-600">
              Use <code class="bg-gray-100 px-1 rounded">href</code>
              for external links, <code class="bg-gray-100 px-1 rounded">navigate</code>
              for LiveView navigation, or <code class="bg-gray-100 px-1 rounded">patch</code>
              for LiveView patches.
            </p>
            <.preview id="button-links" example={@links_example} />
          </div>
          
    <!-- Full Width -->
          <div class="space-y-4">
            <h3 class="text-xl font-medium">Full Width</h3>
            <p class="text-sm text-gray-600">
              Use <code class="bg-gray-100 px-1 rounded">class="w-full"</code> for full-width buttons.
            </p>
            <.preview id="button-full-width" example={@full_width_example} />
          </div>
          
    <!-- Button Groups -->
          <div class="space-y-4">
            <h3 class="text-xl font-medium">Button Groups</h3>
            <p class="text-sm text-gray-600">
              Group related buttons using
              <code class="bg-gray-100 px-1 rounded">&lt;.button_group&gt;</code>
              for shared borders.
            </p>
            <.preview id="button-groups" example={@button_groups_example} />
          </div>
          
    <!-- Square and Inset -->
          <div class="space-y-4">
            <h3 class="text-xl font-medium">Square and Inset</h3>
            <p class="text-sm text-gray-600">
              Use <code class="bg-gray-100 px-1 rounded">square</code>
              for equal width/height and <code class="bg-gray-100 px-1 rounded">inset</code>
              to negate padding on ghost/subtle variants.
            </p>
            <.preview id="button-square-inset" example={@square_inset_example} />
          </div>
        </section>
        
    <!-- API Reference -->
        <section class="space-y-6">
          <h2 class="text-2xl font-semibold tracking-tight">API Reference</h2>
          
    <!-- Button Component -->
          <div class="space-y-4">
            <h3 class="text-xl font-medium">Button</h3>
            <div class="border rounded-lg overflow-hidden">
              <table class="w-full text-sm">
                <thead class="bg-gray-50">
                  <tr>
                    <th class="px-4 py-3 text-left font-medium text-gray-900">Prop</th>
                    <th class="px-4 py-3 text-left font-medium text-gray-900">Type</th>
                    <th class="px-4 py-3 text-left font-medium text-gray-900">Default</th>
                    <th class="px-4 py-3 text-left font-medium text-gray-900">Description</th>
                  </tr>
                </thead>
                <tbody class="divide-y divide-gray-200">
                  <tr>
                    <td class="px-4 py-3 font-mono text-sm">as</td>
                    <td class="px-4 py-3 text-gray-600">atom</td>
                    <td class="px-4 py-3 text-gray-600">:button</td>
                    <td class="px-4 py-3 text-gray-600">HTML tag to render (:button, :a, :div)</td>
                  </tr>
                  <tr class="bg-gray-50">
                    <td class="px-4 py-3 font-mono text-sm">href</td>
                    <td class="px-4 py-3 text-gray-600">string</td>
                    <td class="px-4 py-3 text-gray-600">nil</td>
                    <td class="px-4 py-3 text-gray-600">External link URL (renders as anchor)</td>
                  </tr>
                  <tr>
                    <td class="px-4 py-3 font-mono text-sm">navigate</td>
                    <td class="px-4 py-3 text-gray-600">string</td>
                    <td class="px-4 py-3 text-gray-600">nil</td>
                    <td class="px-4 py-3 text-gray-600">LiveView navigation path</td>
                  </tr>
                  <tr class="bg-gray-50">
                    <td class="px-4 py-3 font-mono text-sm">patch</td>
                    <td class="px-4 py-3 text-gray-600">string</td>
                    <td class="px-4 py-3 text-gray-600">nil</td>
                    <td class="px-4 py-3 text-gray-600">LiveView patch path</td>
                  </tr>
                  <tr>
                    <td class="px-4 py-3 font-mono text-sm">variant</td>
                    <td class="px-4 py-3 text-gray-600">string</td>
                    <td class="px-4 py-3 text-gray-600">"outline"</td>
                    <td class="px-4 py-3 text-gray-600">
                      Visual variant (outline, primary, filled, danger, ghost, subtle)
                    </td>
                  </tr>
                  <tr class="bg-gray-50">
                    <td class="px-4 py-3 font-mono text-sm">color</td>
                    <td class="px-4 py-3 text-gray-600">string</td>
                    <td class="px-4 py-3 text-gray-600">"zinc"</td>
                    <td class="px-4 py-3 text-gray-600">Tailwind color name for primary variant</td>
                  </tr>
                  <tr>
                    <td class="px-4 py-3 font-mono text-sm">size</td>
                    <td class="px-4 py-3 text-gray-600">string</td>
                    <td class="px-4 py-3 text-gray-600">"base"</td>
                    <td class="px-4 py-3 text-gray-600">Button size (base, sm, xs)</td>
                  </tr>

                  <tr class="bg-gray-50">
                    <td class="px-4 py-3 font-mono text-sm">square</td>
                    <td class="px-4 py-3 text-gray-600">boolean</td>
                    <td class="px-4 py-3 text-gray-600">false</td>
                    <td class="px-4 py-3 text-gray-600">Make width equal height</td>
                  </tr>
                  <tr>
                    <td class="px-4 py-3 font-mono text-sm">loading</td>
                    <td class="px-4 py-3 text-gray-600">true | false | "auto" | :auto | nil</td>
                    <td class="px-4 py-3 text-gray-600">nil</td>
                    <td class="px-4 py-3 text-gray-600">
                      Loading control: controlled on/off (true/false), uncontrolled ("auto" or :auto), or none (nil)
                    </td>
                  </tr>
                  <tr class="bg-gray-50">
                    <td class="px-4 py-3 font-mono text-sm">disable_with</td>
                    <td class="px-4 py-3 text-gray-600">string</td>
                    <td class="px-4 py-3 text-gray-600">nil</td>
                    <td class="px-4 py-3 text-gray-600">
                      Text to show when button is disabled during loading
                    </td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>
          
    <!-- Slots -->
          <div class="space-y-4">
            <h3 class="text-xl font-medium">Slots</h3>
            <div class="border rounded-lg overflow-hidden">
              <table class="w-full text-sm">
                <thead class="bg-gray-50">
                  <tr>
                    <th class="px-4 py-3 text-left font-medium text-gray-900">Slot</th>
                    <th class="px-4 py-3 text-left font-medium text-gray-900">Required</th>
                    <th class="px-4 py-3 text-left font-medium text-gray-900">Description</th>
                  </tr>
                </thead>
                <tbody class="divide-y divide-gray-200">
                  <tr>
                    <td class="px-4 py-3 font-mono text-sm">leading</td>
                    <td class="px-4 py-3 text-gray-600">No</td>
                    <td class="px-4 py-3 text-gray-600">
                      Content before the label (e.g., icon). Supports
                      <code class="bg-gray-100 px-1 rounded">icon</code>
                      and <code class="bg-gray-100 px-1 rounded">class</code>
                      attributes.
                    </td>
                  </tr>
                  <tr class="bg-gray-50">
                    <td class="px-4 py-3 font-mono text-sm">trailing</td>
                    <td class="px-4 py-3 text-gray-600">No</td>
                    <td class="px-4 py-3 text-gray-600">
                      Content after the label (e.g., icon). Supports
                      <code class="bg-gray-100 px-1 rounded">icon</code>
                      and <code class="bg-gray-100 px-1 rounded">class</code>
                      attributes.
                    </td>
                  </tr>
                  <tr>
                    <td class="px-4 py-3 font-mono text-sm">spinner</td>
                    <td class="px-4 py-3 text-gray-600">No</td>
                    <td class="px-4 py-3 text-gray-600">
                      Optional content rendered when loading (overrides default spinner)
                    </td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>
          
    <!-- Button Group Component -->
          <div class="space-y-4">
            <h3 class="text-xl font-medium">Button Group</h3>
            <div class="border rounded-lg overflow-hidden">
              <table class="w-full text-sm">
                <thead class="bg-gray-50">
                  <tr>
                    <th class="px-4 py-3 text-left font-medium text-gray-900">Prop</th>
                    <th class="px-4 py-3 text-left font-medium text-gray-900">Type</th>
                    <th class="px-4 py-3 text-left font-medium text-gray-900">Default</th>
                    <th class="px-4 py-3 text-left font-medium text-gray-900">Description</th>
                  </tr>
                </thead>
                <tbody class="divide-y divide-gray-200">
                  <tr>
                    <td class="px-4 py-3 font-mono text-sm">class</td>
                    <td class="px-4 py-3 text-gray-600">string</td>
                    <td class="px-4 py-3 text-gray-600">""</td>
                    <td class="px-4 py-3 text-gray-600">Additional CSS classes</td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>
        </section>
        
    <!-- Accessibility -->
        <section class="space-y-4">
          <h2 class="text-2xl font-semibold tracking-tight">Accessibility</h2>
          <div class="prose max-w-none text-gray-600">
            <ul class="space-y-2">
              <li>• Uses semantic HTML (&lt;button&gt; or &lt;a&gt; as appropriate)</li>
              <li>• Proper keyboard navigation support</li>
              <li>• Focus-visible ring for keyboard users</li>
              <li>• Automatic disabled state handling</li>
              <li>• Use aria-label on icon-only buttons</li>
              <li>• Loading states preserve button accessibility</li>
            </ul>
          </div>
        </section>
        
    <!-- Notes -->
        <section class="space-y-4">
          <h2 class="text-2xl font-semibold tracking-tight">Notes</h2>
          <div class="prose max-w-none text-gray-600">
            <ul class="space-y-2">
              <li>• No icon-* sizes - use base/sm/xs with square for icon-only buttons</li>
              <li>• Color attribute only affects the primary variant</li>
              <li>• Uncontrolled loading (:auto) works with phx-click and phx-submit</li>
              <li>• Button groups handle border management automatically</li>
              <li>• Inset utility only applies to ghost and subtle variants</li>
            </ul>
          </div>
        </section>
      </div>
    </Layouts.documentation>
    """
  end
end
