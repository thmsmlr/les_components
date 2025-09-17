defmodule LesComponentsWeb.Docs.Components.InputLive do
  use LesComponentsWeb, :live_view

  import LesComponentsWeb.Components.Preview

  # Compile all examples at compile time with full module names to avoid conflicts
  @basic_example compile_component(
                   """
                   <div class="space-y-6 max-w-sm">
                     <.input name="full_name" label="Full name" placeholder="Enter your full name" />
                   </div>
                   """,
                   imports: [LesComponentsWeb.Components.Input]
                 )

  @label_description_help_example compile_component(
                                    """
                                    <div class="space-y-6 max-w-sm">
                                      <.input
                                        name="email"
                                        label="Email"
                                        description="We'll only use this to contact you."
                                        placeholder="you@example.com"
                                      />

                                      <.input
                                        name="legal_name"
                                        label="Full name"
                                        help_text="Enter your full legal name"
                                        placeholder="John Doe"
                                      />
                                    </div>
                                    """,
                                    imports: [LesComponentsWeb.Components.Input]
                                  )

  @sizes_example compile_component(
                   """
                   <div class="space-y-4 max-w-sm">
                     <.input name="sm" size="sm" label="Small" placeholder="Small input" />
                     <.input name="md" size="md" label="Medium" placeholder="Medium input" />
                     <.input name="lg" size="lg" label="Large" placeholder="Large input" />
                   </div>
                   """,
                   imports: [LesComponentsWeb.Components.Input]
                 )

  @disabled_example compile_component(
                      """
                      <div class="space-y-4 max-w-sm">
                        <.input name="company" label="Company" placeholder="Acme Inc." disabled />
                        <.input name="readonly" label="Read-only" value="Cannot be changed" disabled />
                      </div>
                      """,
                      imports: [LesComponentsWeb.Components.Input]
                    )

  @errors_example compile_component(
                    """
                    <div class="space-y-4 max-w-sm">
                      <.input
                        name="first_name"
                        placeholder="First name"
                        label="First name"
                        errors={["First name is required"]}
                      />

                      <.input
                        name="email"
                        label="Email"
                        value="invalid-email"
                        errors={["must be a valid email address", "must contain @ symbol"]}
                      />
                    </div>
                    """,
                    imports: [LesComponentsWeb.Components.Input]
                  )

  @inner_prefix_example compile_component(
                          """
                          <div class="space-y-4 max-w-sm">
                            <.input name="cc" placeholder="0000-0000-0000-0000" label="Credit Card">
                              <:inner_prefix>
                                <LesComponentsWeb.CoreComponents.icon name="hero-credit-card" class="size-4 text-zinc-400" />
                              </:inner_prefix>
                            </.input>

                            <.input name="username" placeholder="www.example.com" label="Website">
                              <:inner_prefix class="text-zinc-500">https://</:inner_prefix>
                            </.input>

                            <.input name="price" placeholder="0.00" label="Price">
                              <:inner_prefix class="text-zinc-500">$</:inner_prefix>
                            </.input>
                          </div>
                          """,
                          imports: [LesComponentsWeb.Components.Input]
                        )

  @inner_suffix_example compile_component(
                          """
                          <div class="space-y-4 max-w-sm">
                            <.input name="loading" label="With Loading" placeholder="Type something...">
                              <:inner_suffix>
                                <svg class="animate-spin size-4 text-gray-400" fill="none" viewBox="0 0 24 24">
                                  <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                                  <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4z"></path>
                                </svg>
                              </:inner_suffix>
                            </.input>

                            <.input name="password" label="Password" type="password" placeholder="Enter password">
                              <:inner_suffix class="text-zinc-400">
                                <.button type="button" variant="ghost" size="xs" class="text-zinc-500 hover:text-zinc-700">
                                  <LesComponentsWeb.CoreComponents.icon name="hero-eye" class="size-4" />
                                </.button>
                              </:inner_suffix>
                            </.input>

                            <.input name="email_error" label="Email with Error" value="invalid@" errors={["has already been taken"]}>
                              <:inner_suffix class="text-red-400">
                                <LesComponentsWeb.CoreComponents.icon name="hero-exclamation-circle" class="size-4" />
                              </:inner_suffix>
                            </.input>
                          </div>
                          """,
                          imports: [
                            LesComponentsWeb.Components.Input,
                            LesComponentsWeb.Components.Button
                          ]
                        )

  @outer_prefix_example compile_component(
                          """
                          <div class="space-y-4 max-w-md">
                            <.input name="url" label="Website URL" placeholder="example.com">
                              <:outer_prefix class="text-zinc-500 bg-zinc-100">https://</:outer_prefix>
                            </.input>

                            <.input name="price_with_currency" label="Price" placeholder="0.00">
                              <:inner_prefix class="text-zinc-500">$</:inner_prefix>
                              <:outer_prefix>
                                <select class="h-full w-full border-0 bg-transparent py-0 pl-2 pr-1 text-zinc-500 focus:ring-2 focus:ring-inset focus:ring-blue-600">
                                  <option value="USD">USD</option>
                                  <option value="BRL">BRL</option>
                                  <option value="EUR">EUR</option>
                                </select>
                              </:outer_prefix>
                            </.input>
                          </div>
                          """,
                          imports: [LesComponentsWeb.Components.Input]
                        )

  @outer_suffix_example compile_component(
                          """
                          <div class="space-y-4 max-w-md">
                            <.input name="handle" label="Username" placeholder="johndoe">
                              <:inner_prefix><LesComponentsWeb.CoreComponents.icon name="hero-at-symbol" class="size-4 text-zinc-400" /></:inner_prefix>
                              <:outer_suffix>
                                <.button>
                                  <LesComponentsWeb.CoreComponents.icon name="hero-paper-airplane" class="size-4" /> Invite
                                </.button>
                              </:outer_suffix>
                            </.input>

                            <.input name="refund_amount" label="Refund Amount" placeholder="0.00">
                              <:inner_prefix class="text-zinc-500">$</:inner_prefix>
                              <:outer_suffix>
                                <.button>
                                  Refund
                                </.button>
                              </:outer_suffix>
                            </.input>
                          </div>
                          """,
                          imports: [
                            LesComponentsWeb.Components.Input,
                            LesComponentsWeb.Components.Button
                          ]
                        )

  @form_integration_example compile_component(
                              """
                              <div class="max-w-md">
                                <div class="space-y-4">
                                  <.input name="name" label="Full Name" placeholder="Enter your name" />
                                  <.input name="email" label="Email" type="email" placeholder="you@example.com" />
                                  <.input name="phone" label="Phone" type="tel" placeholder="+1 (555) 000-0000">
                                    <:inner_prefix class="text-zinc-500">📞</:inner_prefix>
                                  </.input>
                                  <.input name="website" label="Website" placeholder="example.com">
                                    <:inner_prefix class="text-zinc-500">🌐</:inner_prefix>
                                    <:outer_prefix class="text-zinc-500 bg-zinc-100">https://</:outer_prefix>
                                  </.input>
                                </div>
                              </div>
                              """,
                              imports: [LesComponentsWeb.Components.Input]
                            )

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:basic_example, @basic_example)
     |> assign(:label_description_help_example, @label_description_help_example)
     |> assign(:sizes_example, @sizes_example)
     |> assign(:disabled_example, @disabled_example)
     |> assign(:errors_example, @errors_example)
     |> assign(:inner_prefix_example, @inner_prefix_example)
     |> assign(:inner_suffix_example, @inner_suffix_example)
     |> assign(:outer_prefix_example, @outer_prefix_example)
     |> assign(:outer_suffix_example, @outer_suffix_example)
     |> assign(:form_integration_example, @form_integration_example)}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.documentation flash={@flash} current_page="input">
      <div class="max-w-4xl mx-auto px-6 py-8">
        <div class="mb-8">
          <h1 class="text-3xl font-bold text-gray-900">Input</h1>
          <p class="mt-2 text-lg text-gray-600">
            Advanced input component with prefixes, suffixes, and comprehensive form integration.
          </p>
        </div>

        <div class="space-y-12">
          <!-- Basic -->
          <section>
            <h2 class="text-xl font-semibold text-gray-900 mb-4">Basic</h2>
            <p class="text-gray-600 mb-6">
              A simple input with label and placeholder.
            </p>
            <.preview example={@basic_example} />
          </section>
          
    <!-- Label, Description, Help Text -->
          <section>
            <h2 class="text-xl font-semibold text-gray-900 mb-4">Label, Description, Help Text</h2>
            <p class="text-gray-600 mb-6">
              Inputs with descriptive text and helpful guidance for users.
            </p>
            <.preview example={@label_description_help_example} />
          </section>
          
    <!-- Sizes -->
          <section>
            <h2 class="text-xl font-semibold text-gray-900 mb-4">Sizes</h2>
            <p class="text-gray-600 mb-6">
              Different input sizes for various use cases.
            </p>
            <.preview example={@sizes_example} />
          </section>
          
    <!-- Disabled -->
          <section>
            <h2 class="text-xl font-semibold text-gray-900 mb-4">Disabled</h2>
            <p class="text-gray-600 mb-6">
              Disabled inputs with appropriate visual feedback.
            </p>
            <.preview example={@disabled_example} />
          </section>
          
    <!-- Errors -->
          <section>
            <h2 class="text-xl font-semibold text-gray-900 mb-4">Errors</h2>
            <p class="text-gray-600 mb-6">
              Error states with helpful error messages. Works automatically with Phoenix forms.
            </p>
            <.preview example={@errors_example} />
          </section>
          
    <!-- Inner Prefix -->
          <section>
            <h2 class="text-xl font-semibold text-gray-900 mb-4">Inner Prefix</h2>
            <p class="text-gray-600 mb-6">
              Icons and text inside the input field on the left side. Don't forget to add appropriate padding!
            </p>
            <.preview example={@inner_prefix_example} />
          </section>
          
    <!-- Inner Suffix -->
          <section>
            <h2 class="text-xl font-semibold text-gray-900 mb-4">Inner Suffix</h2>
            <p class="text-gray-600 mb-6">
              Buttons, icons, and indicators inside the input field on the right side.
            </p>
            <.preview example={@inner_suffix_example} />
          </section>
          
    <!-- Outer Prefix -->
          <section>
            <h2 class="text-xl font-semibold text-gray-900 mb-4">Outer Prefix</h2>
            <p class="text-gray-600 mb-6">
              Attached elements on the left side of the input for selects and fixed text.
            </p>
            <.preview example={@outer_prefix_example} />
          </section>
          
    <!-- Outer Suffix -->
          <section>
            <h2 class="text-xl font-semibold text-gray-900 mb-4">Outer Suffix</h2>
            <p class="text-gray-600 mb-6">
              Action buttons and controls attached to the right side of the input.
            </p>
            <.preview example={@outer_suffix_example} />
          </section>
          
    <!-- Form Integration -->
          <section>
            <h2 class="text-xl font-semibold text-gray-900 mb-4">Form Integration</h2>
            <p class="text-gray-600 mb-6">
              Full Phoenix form integration with automatic error handling and field binding.
            </p>
            <.preview example={@form_integration_example} />
          </section>
          
    <!-- Usage Examples -->
          <section>
            <h2 class="text-xl font-semibold text-gray-900 mb-4">Usage</h2>
            <div class="bg-gray-50 rounded-lg p-6">
              <pre class="text-sm overflow-x-auto" phx-no-curly-interpolation><code class="language-elixir"># Basic input with label
    &lt;.input field={f[:email]} label="Email" /&gt;

    # Input with description and help text
    &lt;.input
    field={f[:email]}
    label="Email"
    description="We'll only use this to contact you."
    help_text="Enter a valid email address"
    /&gt;

    # Different sizes
    &lt;.input field={f[:name]} size="sm" label="Small" /&gt;
    &lt;.input field={f[:name]} size="md" label="Medium" /&gt;
    &lt;.input field={f[:name]} size="lg" label="Large" /&gt;

    # With inner prefix (remember to add padding!)
    &lt;.input field={f[:cc]} placeholder="0000-0000-0000-0000" class="pl-10"&gt;
    &lt;:inner_prefix&gt;
    &lt;.icon name="hero-credit-card" class="size-4 text-zinc-400" /&gt;
    &lt;/:inner_prefix&gt;
    &lt;/.input&gt;

    # With outer suffix (action button)
    &lt;.input field={f[:email]}&gt;
    &lt;:outer_suffix&gt;
    &lt;button type="button" class="..."&gt;Invite&lt;/button&gt;
    &lt;/:outer_suffix&gt;
    &lt;/.input&gt;

    # Manual errors (without field)
    &lt;.input
    name="email"
    label="Email"
    value="invalid-email"
    errors={["must be a valid email address"]}
    /&gt;</code></pre>
            </div>
          </section>
        </div>
      </div>
    </Layouts.documentation>
    """
  end
end
