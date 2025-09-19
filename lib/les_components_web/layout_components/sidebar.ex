defmodule LesComponentsWeb.LayoutComponents.Sidebar do
  @moduledoc """
  Placeholder sidebar layout component.
  """
  use Phoenix.Component

  attr :id, :string, default: nil, doc: "Optional DOM id for the sidebar container"
  slot :inner_block

  def sidebar(assigns) do
    ~H"""
    <aside id={@id} class="sidebar-layout">
      {render_slot(@inner_block)}
    </aside>
    """
  end
end
