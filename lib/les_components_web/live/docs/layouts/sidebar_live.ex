defmodule LesComponentsWeb.Docs.Layouts.SidebarLive do
  use LesComponentsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, :page_title, "Sidebar")}
  end

  def render(assigns) do
    ~H"""
    <Layouts.documentation flash={@flash} current_page="sidebar">
      <div class="space-y-12"></div>
    </Layouts.documentation>
    """
  end
end
