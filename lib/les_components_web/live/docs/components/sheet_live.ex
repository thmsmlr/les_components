defmodule LesComponentsWeb.Docs.Components.SheetLive do
  use LesComponentsWeb, :live_view

  import LesComponentsWeb.Components.Preview

  @basic_example compile_component(
                   """
                   <div class="flex items-center gap-3">
                     <.button phx-click={LesComponentsWeb.Components.Sheet.open_sheet_js("sheet-basic")}>Open sheet</.button>
                     <span class="text-sm text-gray-500">Click to compose a quick update.</span>
                   </div>

                   <.sheet id="sheet-basic">
                     <:header>
                       <div class="flex items-center justify-between">
                         <div>
                           <p class="text-sm font-semibold text-gray-900">New message</p>
                           <p class="text-xs text-gray-500">Share progress with your team.</p>
                         </div>
                         <.button
                           variant="ghost"
                           size="sm"
                           square
                           icon="hero-x-mark"
                           phx-click={LesComponentsWeb.Components.Sheet.close_sheet_js("sheet-basic")}
                           aria-label="Close sheet"
                         />
                       </div>
                     </:header>

                     <div class="space-y-4">
                       <div>
                         <label class="text-sm font-medium text-gray-700">Subject</label>
                         <input
                           type="text"
                           class="mt-1 w-full rounded-md border border-gray-300 px-3 py-2 text-sm focus:border-blue-500 focus:outline-none focus:ring-2 focus:ring-blue-500"
                           placeholder="Sprint planning notes"
                         />
                       </div>

                       <div>
                         <label class="text-sm font-medium text-gray-700">Message</label>
                         <textarea
                           rows="4"
                           class="mt-1 w-full rounded-md border border-gray-300 px-3 py-2 text-sm focus:border-blue-500 focus:outline-none focus:ring-2 focus:ring-blue-500"
                           placeholder="Capture highlights, blockers, and next steps."
                         ></textarea>
                       </div>
                     </div>

                     <:footer>
                       <div class="flex items-center justify-end gap-2">
                         <.button
                           variant="ghost"
                           size="sm"
                           phx-click={LesComponentsWeb.Components.Sheet.close_sheet_js("sheet-basic")}
                         >
                           Cancel
                         </.button>
                         <.button size="sm">Send message</.button>
                       </div>
                     </:footer>
                   </.sheet>
                   """,
                   imports: [
                     LesComponentsWeb.Components.Sheet,
                     LesComponentsWeb.Components.Button
                   ]
                 )

  @placements_example compile_component(
                        """
                        <div class="grid gap-4 lg:grid-cols-2">
                          <div class="rounded-lg border border-gray-200 bg-white p-4">
                            <h4 class="text-sm font-semibold text-gray-900">From the left</h4>
                            <p class="text-xs text-gray-500">Use for navigation menus and filters.</p>
                            <.button
                              class="mt-3"
                              phx-click={LesComponentsWeb.Components.Sheet.open_sheet_js("sheet-left", :left)}
                            >
                              Open left sheet
                            </.button>

                            <.sheet id="sheet-left" placement="left" panel_class="w-full max-w-xs">
                              <:header>
                                <div class="flex items-center justify-between">
                                  <p class="text-sm font-semibold text-gray-900">Browse sections</p>
                                  <.button
                                    variant="ghost"
                                    size="sm"
                                    square
                                    icon="hero-x-mark"
                                    phx-click={LesComponentsWeb.Components.Sheet.close_sheet_js("sheet-left", :left)}
                                  />
                                </div>
                              </:header>

                              <ul class="space-y-2 text-sm text-gray-600">
                                <li><a href="#" class="block rounded-md px-3 py-2 hover:bg-gray-100">Overview</a></li>
                                <li><a href="#" class="block rounded-md px-3 py-2 hover:bg-gray-100">Billing</a></li>
                                <li><a href="#" class="block rounded-md px-3 py-2 hover:bg-gray-100">Integrations</a></li>
                              </ul>
                            </.sheet>
                          </div>

                          <div class="rounded-lg border border-gray-200 bg-white p-4">
                            <h4 class="text-sm font-semibold text-gray-900">From the right</h4>
                            <p class="text-xs text-gray-500">Great for contextual details.</p>
                            <.button
                              class="mt-3"
                              phx-click={LesComponentsWeb.Components.Sheet.open_sheet_js("sheet-right", :right)}
                            >
                              Open right sheet
                            </.button>

                            <.sheet id="sheet-right" placement="right">
                              <:header>
                                <div class="flex items-center justify-between">
                                  <p class="text-sm font-semibold text-gray-900">Profile</p>
                                  <.button
                                    variant="ghost"
                                    size="sm"
                                    square
                                    icon="hero-x-mark"
                                    phx-click={LesComponentsWeb.Components.Sheet.close_sheet_js("sheet-right", :right)}
                                  />
                                </div>
                              </:header>

                              <div class="space-y-3 text-sm text-gray-600">
                                <p><strong class="text-gray-900">Leslie Alexander</strong></p>
                                <p>leslie@example.com</p>
                                <p>Product Design Lead</p>
                              </div>
                            </.sheet>
                          </div>

                          <div class="rounded-lg border border-gray-200 bg-white p-4">
                            <h4 class="text-sm font-semibold text-gray-900">From the top</h4>
                            <p class="text-xs text-gray-500">Ideal for command palettes or global search.</p>
                            <.button
                              class="mt-3"
                              phx-click={LesComponentsWeb.Components.Sheet.open_sheet_js("sheet-top", :top)}
                            >
                              Open top sheet
                            </.button>

                            <.sheet id="sheet-top" placement="top" panel_class="w-full" content_class="px-6 py-6">
                              <:header>
                                <div class="flex items-center justify-between">
                                  <p class="text-sm font-semibold text-gray-900">Search the docs</p>
                                  <.button
                                    variant="ghost"
                                    size="sm"
                                    square
                                    icon="hero-x-mark"
                                    phx-click={LesComponentsWeb.Components.Sheet.close_sheet_js("sheet-top", :top)}
                                  />
                                </div>
                              </:header>

                              <div class="flex items-center gap-3">
                                <.icon name="hero-magnifying-glass" class="size-5 text-gray-400" />
                                <input
                                  type="text"
                                  class="flex-1 border-0 text-sm focus:outline-none"
                                  placeholder="Type a command..."
                                />
                              </div>
                            </.sheet>
                          </div>

                          <div class="rounded-lg border border-gray-200 bg-white p-4">
                            <h4 class="text-sm font-semibold text-gray-900">From the bottom</h4>
                            <p class="text-xs text-gray-500">Perfect for mobile-friendly confirmations.</p>
                            <.button
                              class="mt-3"
                              phx-click={LesComponentsWeb.Components.Sheet.open_sheet_js("sheet-bottom", :bottom)}
                            >
                              Open bottom sheet
                            </.button>

                            <.sheet id="sheet-bottom" placement="bottom" panel_class="w-full" content_class="px-6 py-6">
                              <:header>
                                <div class="flex items-center justify-between">
                                  <p class="text-sm font-semibold text-gray-900">Schedule deploy</p>
                                  <.button
                                    variant="ghost"
                                    size="sm"
                                    square
                                    icon="hero-x-mark"
                                    phx-click={LesComponentsWeb.Components.Sheet.close_sheet_js("sheet-bottom", :bottom)}
                                  />
                                </div>
                              </:header>

                              <div class="space-y-3 text-sm text-gray-600">
                                <p>Select a deployment window for this release.</p>
                                <.button size="sm" class="w-full justify-center">Confirm slot</.button>
                              </div>
                            </.sheet>
                          </div>
                        </div>
                        """,
                        imports: [
                          LesComponentsWeb.Components.Sheet,
                          LesComponentsWeb.Components.Button,
                          LesComponentsWeb.CoreComponents
                        ]
                      )

  @customization_example compile_component(
                           """
                           <div class="space-y-4">
                             <.button
                               phx-click={LesComponentsWeb.Components.Sheet.open_sheet_js("sheet-transparent", :right)}
                             >
                               Open minimal sheet
                             </.button>

                             <.sheet
                               id="sheet-transparent"
                               placement="right"
                               backdrop_class="bg-gray-900/20"
                               panel_class="w-full max-w-lg bg-white/80 backdrop-blur"
                               content_class="px-6 py-6"
                             >
                               <:header>
                                 <div class="flex items-center justify-between">
                                   <p class="text-sm font-semibold text-gray-900">Design tokens</p>
                                   <.button
                                     variant="ghost"
                                     size="sm"
                                     square
                                     icon="hero-x-mark"
                                     phx-click={LesComponentsWeb.Components.Sheet.close_sheet_js("sheet-transparent")}
                                   />
                                 </div>
                               </:header>

                               <div class="space-y-4 text-sm text-gray-700">
                                 <p>Adjust spacing, typography, and color ramps without leaving the page.</p>
                                 <dl class="grid grid-cols-2 gap-3">
                                   <div>
                                     <dt class="font-medium text-gray-900">Base spacing</dt>
                                     <dd>4px</dd>
                                   </div>
                                   <div>
                                     <dt class="font-medium text-gray-900">Font scale</dt>
                                     <dd>1.125</dd>
                                   </div>
                                 </dl>
                               </div>
                             </.sheet>
                           </div>
                           """,
                           imports: [
                             LesComponentsWeb.Components.Sheet,
                             LesComponentsWeb.Components.Button,
                             LesComponentsWeb.CoreComponents
                           ]
                         )

  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Sheet Component")
     |> assign(:basic_example, @basic_example)
     |> assign(:placements_example, @placements_example)
     |> assign(:customization_example, @customization_example)}
  end

  def render(assigns) do
    ~H"""
    <Layouts.documentation flash={@flash} current_page="sheet">
      <div class="max-w-6xl space-y-12">
        <section class="space-y-4">
          <h1 class="text-4xl font-bold text-gray-900">Sheet</h1>
          <p class="text-lg text-gray-600">
            A versatile sliding panel inspired by Fluxon UI's Sheet. Use it for navigation, detail drawers, or focused tasks without navigating away.
          </p>
        </section>

        <section class="space-y-4">
          <h2 class="text-2xl font-semibold text-gray-900">Basic usage</h2>
          <p class="text-gray-600">
            Trigger the sheet with <code>Sheet.open_sheet_js/2</code>
            and close it with <code>Sheet.close_sheet_js/2</code>. Slot content for the header and footer keeps actions aligned with your design system.
          </p>
          <.preview id="sheet-basic" example={@basic_example} />
        </section>

        <section class="space-y-4">
          <h2 class="text-2xl font-semibold text-gray-900">Placements</h2>
          <p class="text-gray-600">
            Choose between left, right, top, or bottom placement. Always pass the matching placement to the helper functions so transitions stay in sync.
          </p>
          <.preview id="sheet-placements" example={@placements_example} />
        </section>

        <section class="space-y-4">
          <h2 class="text-2xl font-semibold text-gray-900">Customization</h2>
          <p class="text-gray-600">
            Tailor the backdrop, panel styling, and content padding to match your brand. The component accepts Tailwind classes for quick theming.
          </p>
          <.preview id="sheet-customization" example={@customization_example} />
        </section>

        <section class="space-y-3">
          <h2 class="text-2xl font-semibold text-gray-900">Helper functions</h2>
          <div class="prose prose-gray max-w-none">
            <p>
              <code>Sheet.open_sheet_js/2</code>
              and <code>Sheet.close_sheet_js/2</code>
              return <code>Phoenix.LiveView.JS</code>
              commands, making it easy to integrate with buttons or LiveView events.
            </p>
            <pre phx-no-curly-interpolation><code class="elixir">alias LesComponentsWeb.Components.Sheet

    &lt;button phx-click={Sheet.open_sheet_js("account-sheet", :left)}&gt;
    Manage account
    &lt;/button&gt;</code></pre>
          </div>
        </section>
      </div>
    </Layouts.documentation>
    """
  end
end
