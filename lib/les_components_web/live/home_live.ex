defmodule LesComponentsWeb.HomeLive do
  use LesComponentsWeb, :live_view

  import LesComponentsWeb.Components.Dropdown

  def mount(_params, _session, socket) do
    {:ok, assign(socket, selected_item: nil)}
  end

  def handle_event("item_selected", %{"item" => item}, socket) do
    {:noreply, assign(socket, selected_item: item)}
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <div class="p-8 max-w-4xl mx-auto">
        <h1 class="text-3xl font-bold mb-8">Component Demos</h1>


      </div>
    </Layouts.app>
    """
  end
end
