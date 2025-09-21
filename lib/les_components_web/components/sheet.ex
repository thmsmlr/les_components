defmodule LesComponentsWeb.Components.Sheet do
  @moduledoc """
  Responsive sheet (off-canvas panel) component modeled after Fluxon UI's Sheet.
  """
  use LesComponentsWeb, :html

  alias Phoenix.LiveView.JS

  @placements [:right, :left, :top, :bottom]

  @doc """
  Renders a sheet panel.

  ## Slots
    * `:inner_block` – primary content (required)
    * `:header` – optional header block rendered above the content
    * `:footer` – optional footer block rendered below the content

  ## Options
    * `:id` – unique DOM id (required)
    * `:open` – when true, the sheet renders visible on first load (default: false)
    * `:placement` – where the sheet enters from (`"right" | "left" | "top" | "bottom"`), default `"right"`
    * `:backdrop` – render a backdrop element (default: true)
    * `:close_on_backdrop_click?` – close when the backdrop is clicked (default: true)
    * `:close_on_escape?` – close on Escape key (default: true)
    * `:panel_class`, `:backdrop_class`, `:content_class` – additional Tailwind classes
  """
  attr :id, :string, required: true
  attr :open, :boolean, default: false
  attr :placement, :string, default: "right", values: ~w(right left top bottom)
  attr :backdrop, :boolean, default: true
  attr :close_on_backdrop_click?, :boolean, default: true
  attr :close_on_escape?, :boolean, default: true
  attr :panel_class, :any, default: []
  attr :backdrop_class, :any, default: []
  attr :content_class, :any, default: []
  attr :rest, :global

  slot :header
  slot :inner_block, required: true
  slot :footer

  def sheet(assigns) do
    placement_atom = placement_to_atom(assigns.placement)

    show_command = maybe_open(assigns.open, assigns.id, placement_atom)
    hide_command = close_sheet_js(assigns.id, placement_atom)

    assigns =
      assigns
      |> assign(:placement_atom, placement_atom)
      |> assign(:backdrop_id, backdrop_id(assigns.id))
      |> assign(:panel_hidden_class, panel_hidden_class(placement_atom))
      |> assign(:panel_position_class, panel_position_class(placement_atom))
      |> assign(:panel_size_class, panel_size_class(placement_atom))
      |> assign(:show_command, show_command)
      |> assign(:hide_command, hide_command)

    ~H"""
    <div
      id={"#{@id}-container"}
      class="relative"
      phx-mounted={@show_command}
      phx-remove={@hide_command}
    >
      <div
        :if={@backdrop}
        id={@backdrop_id}
        class={[
          "fixed inset-0 z-40 bg-slate-900/45 transition-opacity duration-200 ease-out opacity-0 pointer-events-none dark:bg-slate-950/60",
          @backdrop_class
        ]}
        aria-hidden="true"
        phx-click={if(@close_on_backdrop_click?, do: @hide_command, else: nil)}
      />

      <div
        id={@id}
        role="dialog"
        aria-modal="true"
        class={[
          "fixed z-50 flex h-full flex-col bg-surface shadow-2xl transition-transform duration-500 ease-out will-change-transform focus:outline-none hidden pointer-events-none",
          @panel_position_class,
          @panel_size_class,
          @panel_hidden_class,
          @panel_class
        ]}
        phx-window-keydown={if(@close_on_escape?, do: @hide_command, else: nil)}
        phx-key="escape"
        tabindex="-1"
        {@rest}
      >
        <div class="flex h-full flex-col">
          <div :if={@header != []} class="border-b border-subtle px-6 py-4">
            {render_slot(@header)}
          </div>

          <div class={[
            "flex-1 overflow-y-auto px-6 py-5",
            @content_class
          ]}>
            {render_slot(@inner_block)}
          </div>

          <div :if={@footer != []} class="border-t border-subtle px-6 py-4">
            {render_slot(@footer)}
          </div>
        </div>
      </div>
    </div>
    """
  end

  @doc """
  Returns a `Phoenix.LiveView.JS` command that opens the sheet.
  """
  def open_sheet_js(id), do: open_sheet_js(id, :right)

  @doc """
  Returns a `Phoenix.LiveView.JS` command that opens the sheet.

  This is a convenience wrapper used by documentation previews.
  """
  def open_sheet(id), do: open_sheet_js(id)

  def open_sheet(id, placement) when placement in @placements do
    open_sheet_js(id, placement)
  end

  def open_sheet_js(id, placement) when placement in @placements do
    panel = "##{id}"
    backdrop = "##{backdrop_id(id)}"
    hidden_class = panel_hidden_class(placement)

    %JS{}
    |> JS.remove_class("hidden", to: panel)
    |> JS.show(
      to: panel,
      display: "flex",
      transition: {"transition-transform ease-out duration-500", hidden_class, ""}
    )
    |> JS.remove_class("pointer-events-none", to: panel)
    |> JS.remove_class("pointer-events-none", to: backdrop)
    |> JS.remove_class("opacity-0", to: backdrop)
    |> JS.add_class("opacity-100", to: backdrop)
    |> JS.focus(to: panel)
  end

  @doc """
  Returns a `Phoenix.LiveView.JS` command that closes the sheet.
  """
  def close_sheet_js(id), do: close_sheet_js(id, :right)

  @doc """
  Returns a `Phoenix.LiveView.JS` command that closes the sheet.

  This is a convenience wrapper used by documentation previews.
  """
  def close_sheet(id), do: close_sheet_js(id)

  def close_sheet(id, placement) when placement in @placements do
    close_sheet_js(id, placement)
  end

  def close_sheet_js(id, placement) when placement in @placements do
    panel = "##{id}"
    backdrop = "##{backdrop_id(id)}"
    hidden_class = panel_hidden_class(placement)

    %JS{}
    |> JS.add_class("pointer-events-none", to: panel)
    |> JS.hide(
      to: panel,
      transition: {"transition-transform ease-in duration-200", "", hidden_class}
    )
    |> JS.add_class("pointer-events-none", to: backdrop)
    |> JS.remove_class("opacity-100", to: backdrop)
    |> JS.add_class("opacity-0", to: backdrop)
  end

  defp maybe_open(true, id, placement), do: open_sheet_js(id, placement)
  defp maybe_open(false, _id, _placement), do: nil

  defp backdrop_id(id), do: "#{id}-backdrop"

  defp placement_to_atom("right"), do: :right
  defp placement_to_atom("left"), do: :left
  defp placement_to_atom("top"), do: :top
  defp placement_to_atom("bottom"), do: :bottom

  defp panel_hidden_class(:right), do: "translate-x-full"
  defp panel_hidden_class(:left), do: "-translate-x-full"
  defp panel_hidden_class(:top), do: "-translate-y-full"
  defp panel_hidden_class(:bottom), do: "translate-y-full"

  defp panel_position_class(:right), do: "inset-y-0 right-0"
  defp panel_position_class(:left), do: "inset-y-0 left-0"
  defp panel_position_class(:top), do: "inset-x-0 top-0"
  defp panel_position_class(:bottom), do: "inset-x-0 bottom-0"

  defp panel_size_class(:top), do: "h-auto max-h-[90vh]"
  defp panel_size_class(:bottom), do: "h-auto max-h-[90vh]"
  defp panel_size_class(_side), do: "w-full max-w-md"
end
