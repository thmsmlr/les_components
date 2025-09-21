defmodule LesComponentsWeb.Docs.Components.CalloutLive do
  use LesComponentsWeb, :live_view

  import LesComponentsWeb.Components.Preview

  @basic_example compile_component(
                   """
                   <.callout
                     title="Update available"
                     description="Install the latest release to stay current with performance improvements and new features."
                   />
                   """,
                   imports: [LesComponentsWeb.Components.Callout]
                 )

  @variant_example compile_component(
                     """
                     <div class="space-y-4">
                       <.callout title="Secondary">
                         <:text>The default callout is great for neutral announcements and onboarding notes.</:text>
                       </.callout>

                       <.callout variant="success" icon_name="hero-check-circle" title="Ready to launch">
                         <:text>Your deploy finished successfully. Keep an eye on metrics as traffic ramps up.</:text>
                       </.callout>

                       <.callout variant="warning" icon_name="hero-exclamation-triangle" title="Payments delayed">
                         <:text>We are retrying pending transactions. No action required unless you see declines.</:text>
                       </.callout>

                       <.callout variant="danger" icon_name="hero-fire" title="Incident in progress">
                         <:text>We detected elevated error rates. Engineers are actively investigating.</:text>
                       </.callout>
                     </div>
                     """,
                     imports: [LesComponentsWeb.Components.Callout]
                   )

  @actions_example compile_component(
                     """
                     <.callout
                       title="Finish setting up your workspace"
                       description="Invite teammates, connect integrations, and configure SSO to get the most out of your account."
                     >
                       <:actions class="mt-4 flex flex-nowrap items-center gap-2">
                         <.button size="sm">Invite teammates</.button>
                         <.button variant="outline" size="sm">Browse integrations</.button>
                       </:actions>
                     </.callout>
                     """,
                     imports: [
                       LesComponentsWeb.Components.Callout,
                       LesComponentsWeb.Components.Button
                     ]
                   )

  @inline_actions_example compile_component(
                            """
                            <.callout inline color="violet" icon_name="hero-sparkles">
                              <:heading>Upgrade to Pro</:heading>
                              <:text>Unlock unlimited projects, private components, and priority support.</:text>
                              <:actions class="flex flex-nowrap items-center gap-2 justify-start">
                                <.button size="sm">Start 14-day trial</.button>
                                <.button variant="outline" size="sm">Compare plans</.button>
                              </:actions>
                              <:controls>
                                <button class="text-xs font-semibold uppercase tracking-wide text-violet-600 dark:text-violet-200">Dismiss</button>
                              </:controls>
                            </.callout>
                            """,
                            imports: [
                              LesComponentsWeb.Components.Callout,
                              LesComponentsWeb.Components.Button
                            ]
                          )

  @dismissible_example compile_component(
                         """
                         <div class="space-y-4">
                           <.callout
                             id="session-callout"
                             dismissible
                             title="Session expiring soon"
                             description="We'll automatically sign you out in two minutes to keep your account secure."
                             on_dismiss="acknowledge_session_callout"
                             on_dismiss_payload={%{callout_id: "session-callout"}}
                           >
                             <:actions>
                               <.button size="sm">Stay signed in</.button>
                             </:actions>
                           </.callout>

                           <.callout
                             id="beta-callout"
                             dismissible
                             inline
                             color="sky"
                             icon_name="hero-information-circle"
                             title="Beta available"
                             description="Love trying new things? Switch to the beta dashboard any time."
                             dismiss_label="Close callout"
                             on_dismiss={Phoenix.LiveView.JS.push("callout_dismissed", value: %{id: "beta-callout"})}
                           >
                             <:actions>
                               <.button size="sm">Try the beta</.button>
                             </:actions>
                           </.callout>
                         </div>
                         """,
                         imports: [
                           LesComponentsWeb.Components.Callout,
                           LesComponentsWeb.Components.Button
                         ]
                       )

  @custom_color_example compile_component(
                          """
                          <div class="space-y-4">
                            <.callout color="emerald" icon_name="hero-leaf" title="Sustainability report">
                              <:text>Download the 2024 ESG summary to see how we reduced emissions by 28%. </:text>
                            </.callout>

                            <.callout color="cyan" title="API usage" icon_name="hero-chart-bar">
                              <:text>You're at 72% of this month's allocation. Configure alerts to avoid throttling.</:text>
                              <:actions>
                                <.button size="sm" variant="outline">Set usage alert</.button>
                              </:actions>
                            </.callout>
                          </div>
                          """,
                          imports: [
                            LesComponentsWeb.Components.Callout,
                            LesComponentsWeb.Components.Button
                          ]
                        )

  @rich_content_example compile_component(
                          """
                          <.callout icon_name="hero-academic-cap" title="Campus onboarding">
                            <:text>Here's what new students should complete this week.</:text>
                            <ul class="space-y-2 text-sm text-inherit">
                              <li class="flex items-start gap-2">
                                <span class="mt-1 h-1.5 w-1.5 flex-none rounded-full bg-blue-500"></span>
                                Submit housing preferences and confirm your move-in slot.
                              </li>
                              <li class="flex items-start gap-2">
                                <span class="mt-1 h-1.5 w-1.5 flex-none rounded-full bg-blue-500"></span>
                                Upload vaccination records to the health portal.
                              </li>
                              <li class="flex items-start gap-2">
                                <span class="mt-1 h-1.5 w-1.5 flex-none rounded-full bg-blue-500"></span>
                                RSVP for the orientation kickoff on September 2nd.
                              </li>
                            </ul>
                            <:actions>
                              <.button size="sm">View checklist</.button>
                            </:actions>
                          </.callout>
                          """,
                          imports: [
                            LesComponentsWeb.Components.Callout,
                            LesComponentsWeb.Components.Button
                          ]
                        )

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Callout Component")
     |> assign(:basic_example, @basic_example)
     |> assign(:variant_example, @variant_example)
     |> assign(:actions_example, @actions_example)
     |> assign(:inline_actions_example, @inline_actions_example)
     |> assign(:dismissible_example, @dismissible_example)
     |> assign(:custom_color_example, @custom_color_example)
     |> assign(:rich_content_example, @rich_content_example)}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.documentation flash={@flash} current_page="callout">
      <div class="space-y-12">
        <section class="space-y-4">
          <h1 class="text-4xl font-bold text-gray-900">Callout</h1>
          <p class="text-lg text-gray-600">
            Highlight contextual information, announcements, or guidance with a flexible callout that supports icons, actions, and semantic color palettes.
          </p>
        </section>

        <section class="space-y-4">
          <h2 class="text-2xl font-semibold text-gray-900">Basic usage</h2>
          <p class="text-gray-600">
            Provide a heading and optional body text using attributes for straightforward announcements.
          </p>
          <.preview id="callout-basic" example={@basic_example} />
        </section>

        <section class="space-y-4">
          <h2 class="text-2xl font-semibold text-gray-900">Variants</h2>
          <p class="text-gray-600">
            Choose from semantic variants to convey status. Each variant sets a coordinated background, border, and icon color.
          </p>
          <.preview id="callout-variants" example={@variant_example} />
        </section>

        <section class="space-y-4">
          <h2 class="text-2xl font-semibold text-gray-900">Actions</h2>
          <p class="text-gray-600">
            Stack call-to-action buttons below the content or keep them inline for compact layouts.
          </p>
          <.preview id="callout-actions" example={@actions_example} />
          <.preview id="callout-inline-actions" example={@inline_actions_example} />
        </section>

        <section class="space-y-4">
          <h2 class="text-2xl font-semibold text-gray-900">Dismissible callouts</h2>
          <p class="text-gray-600">
            Toggle the built-in close affordance with <code class="font-mono text-xs text-gray-500">dismissible</code>.
            Without a handler the callout removes itself with an animated collapse.
            Provide <code class="font-mono text-xs text-gray-500">on_dismiss</code>
            to push LiveView events or run
            <code class="font-mono text-xs text-gray-500">Phoenix.LiveView.JS</code>
            commands, and <code class="font-mono text-xs text-gray-500">on_dismiss_payload</code>
            to attach <code class="font-mono text-xs text-gray-500">phx-value-*</code>
            attributes. Set <code class="font-mono text-xs text-gray-500">auto_dismiss={false}</code>
            when you prefer to keep the callout visible until the server responds with
            updated assigns.
          </p>
          <.preview id="callout-dismissible" example={@dismissible_example} />
        </section>

        <section class="space-y-4">
          <h2 class="text-2xl font-semibold text-gray-900">Custom colors</h2>
          <p class="text-gray-600">
            Override the default palette to match product themes or categorize content.
          </p>
          <.preview id="callout-custom-colors" example={@custom_color_example} />
        </section>

        <section class="space-y-4">
          <h2 class="text-2xl font-semibold text-gray-900">Rich layouts</h2>
          <p class="text-gray-600">
            Use slots to mix headings, supporting text, custom markup, and actions for detailed guidance blocks.
          </p>
          <.preview id="callout-rich-content" example={@rich_content_example} />
        </section>
      </div>
    </Layouts.documentation>
    """
  end

  @impl true
  def handle_event("acknowledge_session_callout", _params, socket) do
    {:noreply, socket}
  end

  @impl true
  def handle_event("callout_dismissed", _params, socket) do
    {:noreply, socket}
  end
end
