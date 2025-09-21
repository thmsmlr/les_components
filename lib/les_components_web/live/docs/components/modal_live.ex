defmodule LesComponentsWeb.Docs.Components.ModalLive do
  use LesComponentsWeb, :live_view

  import LesComponentsWeb.Components.Preview

  @basic_example compile_component(
                   """
                     <div class="space-y-4">
                       <.button phx-click="open_basic_modal">Invite teammates</.button>

                       <.modal
                         :if={@show_basic_modal}
                         id="basic-modal"
                         show_on_mount={true}
                         on_dismiss="close_basic_modal"
                       >
                       <:title>Invite teammates</:title>
                       <:subtitle>Send an invite to collaborate with your project.</:subtitle>

                       <div class="space-y-3">
                         <.input name="invite_email" type="email" label="Email" placeholder="name@example.com" />
                         <.input name="role" type="text" label="Role" placeholder="Product designer" />
                       </div>

                       <:footer>
                         <.button variant="ghost"
                           phx-click={
                             LesComponentsWeb.Components.Modal.hide("basic-modal")
                             |> Phoenix.LiveView.JS.push("close_basic_modal")
                           }
                         >
                           Cancel
                         </.button>
                         <.button
                           phx-click={
                             LesComponentsWeb.Components.Modal.hide("basic-modal")
                             |> Phoenix.LiveView.JS.push("send_invite")
                           }
                         >
                           Send invite
                         </.button>
                       </:footer>
                     </.modal>
                   </div>
                   """,
                   imports: [
                     LesComponentsWeb.Components.Modal,
                     LesComponentsWeb.Components.Button,
                     LesComponentsWeb.Components.Input
                   ]
                 )

  @mounted_example compile_component(
                     """
                     <div class="space-y-4">
                       <.button phx-click={LesComponentsWeb.Components.Modal.show("mounted-modal")}>Show modal</.button>
                       <.button variant="ghost"
                         phx-click={
                           LesComponentsWeb.Components.Modal.hide("mounted-modal")
                         }
                       >
                         Hide modal
                       </.button>

                       <.modal id="mounted-modal" show_on_mount={false}>
                         <:title>Always mounted modal</:title>
                         <:subtitle>The markup stays rendered; use `Modal.show/2` anywhere.</:subtitle>

                         <div class="space-y-3">
                           <label class="text-sm font-medium text-foreground" for="mounted-name">Name</label>
                           <input id="mounted-name" type="text" class="w-full rounded-lg border border-border px-3 py-2 text-sm" placeholder="Ada Lovelace" />
                         </div>

                         <:footer>
                           <.button variant="ghost"
                             phx-click={LesComponentsWeb.Components.Modal.hide("mounted-modal")}
                           >
                             Close
                           </.button>
                         </:footer>
                       </.modal>
                     </div>
                     """,
                     imports: [
                       LesComponentsWeb.Components.Modal,
                       LesComponentsWeb.Components.Button
                     ]
                   )

  @non_dismissible_example compile_component(
                             """
                             <div class="space-y-4">
                               <.button phx-click="open_lock_modal">Show non-dismissible modal</.button>

                               <%= if @show_lock_modal do %>
                                 <.modal
                                   id="lock-modal"
                                   show_on_mount={true}
                                   backdrop_close={false}
                                   on_dismiss="close_lock_modal"
                                   transition={%{
                                     enter: %{
                                       wrapper: %{classes: "ease-out duration-200", from: "opacity-0", to: "opacity-100"},
                                       panel: %{classes: "ease-out duration-200", from: "opacity-0 translate-y-4", to: "opacity-100 translate-y-0"}
                                     },
                                     leave: %{
                                       wrapper: %{classes: "ease-in duration-150", from: "opacity-100", to: "opacity-0"},
                                       panel: %{classes: "ease-in duration-150", from: "opacity-100 translate-y-0", to: "opacity-0 translate-y-4"}
                                     }
                                   }}
                                 >
                                   <:title>Confirm destructive action</:title>
                                   <:subtitle>This modal requires an explicit confirmation before it can close.</:subtitle>

                                   <p>
                                     Enter <strong>DELETE</strong> to confirm you understand this action removes all project data permanently.
                                   </p>
                                   <.input name="confirmation" label="Type DELETE" />

                                   <:footer>
                                     <.button variant="ghost"
                                       phx-click={
                                         LesComponentsWeb.Components.Modal.hide("lock-modal")
                                         |> Phoenix.LiveView.JS.push("close_lock_modal")
                                       }
                                     >
                                       Go back
                                     </.button>
                                     <.button variant="danger"
                                       phx-click={
                                         LesComponentsWeb.Components.Modal.hide("lock-modal")
                                         |> Phoenix.LiveView.JS.push("confirm_lock_modal")
                                       }
                                     >
                                       I understand
                                     </.button>
                                   </:footer>
                                 </.modal>
                               <% end %>
                             </div>
                             """,
                             imports: [
                               LesComponentsWeb.Components.Modal,
                               LesComponentsWeb.Components.Button,
                               LesComponentsWeb.Components.Input
                             ]
                           )

  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Modal Component")
     |> assign(:show_basic_modal, false)
     |> assign(:show_lock_modal, false)
     |> assign(:basic_example, @basic_example)
     |> assign(:mounted_example, @mounted_example)
     |> assign(:non_dismissible_example, @non_dismissible_example)}
  end

  # Basic modal events
  def handle_event("open_basic_modal", _params, socket) do
    {:noreply, assign(socket, :show_basic_modal, true)}
  end

  def handle_event("close_basic_modal", _params, socket) do
    {:noreply, assign(socket, :show_basic_modal, false)}
  end

  def handle_event("send_invite", _params, socket) do
    {:noreply,
     socket
     |> assign(:show_basic_modal, false)
     |> put_flash(:info, "Invite sent")}
  end

  # Non-dismissible modal events
  def handle_event("open_lock_modal", _params, socket) do
    {:noreply, assign(socket, :show_lock_modal, true)}
  end

  def handle_event("close_lock_modal", _params, socket) do
    {:noreply, assign(socket, :show_lock_modal, false)}
  end

  def handle_event("confirm_lock_modal", _params, socket) do
    {:noreply,
     socket
     |> assign(:show_lock_modal, false)
     |> put_flash(:info, "Important action confirmed")}
  end

  def handle_event("modal_content_click", _params, socket) do
    {:noreply, socket}
  end

  def render(assigns) do
    ~H"""
    <Layouts.documentation flash={@flash} current_page="modal">
      <div class="mx-auto max-w-6xl space-y-14">
        <header class="flex flex-col gap-3">
          <h1 class="text-4xl font-bold tracking-tight text-foreground">Modal</h1>
          <p class="text-lg text-muted-foreground max-w-3xl">
            A composable modal component controlled with Phoenix LiveView JS commands. Render it conditionally, use the `show` flag for initial visibility, and re-open it from anywhere with `Modal.show/2`.
          </p>
        </header>

        <section class="space-y-6">
          <div>
            <h2 class="text-2xl font-semibold text-foreground">Server-controlled modal</h2>
            <p class="text-muted-foreground">
              Render the modal when your LiveView decides it should exist. The `on_dismiss` callback keeps your assigns in sync when users close with backdrop clicks or the Escape key.
            </p>
          </div>
          <.preview
            id="modal-basic"
            example={@basic_example}
            props={%{show_basic_modal: @show_basic_modal}}
          />
        </section>

        <section class="space-y-6">
          <div>
            <h2 class="text-2xl font-semibold text-foreground">Always-mounted modal</h2>
            <p class="text-muted-foreground">
              Keep the modal in the DOM and rely purely on `Modal.show/2` and `Modal.hide/2` to control it. Great for global hotkeys or nav-level triggers.
            </p>
          </div>
          <.preview id="modal-mounted" example={@mounted_example} />
        </section>

        <section class="space-y-6">
          <div>
            <h2 class="text-2xl font-semibold text-foreground">
              Custom transitions &amp; dismiss rules
            </h2>
            <p class="text-muted-foreground">
              Override the transition map and disable light-dismiss to require explicit acknowledgement.
            </p>
          </div>
          <.preview
            id="modal-non-dismissible"
            example={@non_dismissible_example}
            props={%{show_lock_modal: @show_lock_modal}}
          />
        </section>
      </div>
    </Layouts.documentation>
    """
  end
end
