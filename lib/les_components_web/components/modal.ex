defmodule LesComponentsWeb.Components.Modal do
  @moduledoc """
  Modal component inspired by Phoenix's legacy `live_modal` helper.

  Render the modal conditionally in your template. Once mounted, control visibility
  entirely through the bundled `show/2` and `hide/2` helpers so animations always run
  whether the modal is toggled by the server or the client.
  """

  use Phoenix.Component

  import LesComponentsWeb.CoreComponents, only: [icon: 1]
  alias Phoenix.LiveView.JS

  # -----------------------------------------------------------------------------
  # API
  # -----------------------------------------------------------------------------

  @default_transition %{
    enter: %{
      wrapper: %{classes: "ease-out duration-150", from: "opacity-0", to: "opacity-100"},
      panel: %{
        classes: "ease-out duration-150",
        from: "opacity-0 scale-95",
        to: "opacity-100 scale-100"
      }
    },
    leave: %{
      wrapper: %{classes: "ease-in duration-150", from: "opacity-100", to: "opacity-0"},
      panel: %{
        classes: "ease-in duration-150",
        from: "opacity-100 scale-100",
        to: "opacity-95 scale-95"
      }
    }
  }

  attr :id, :string, required: true
  attr :show, :boolean, default: true
  attr :dismissible?, :boolean, default: true
  attr :class, :string, default: ""
  attr :panel_class, :string, default: ""
  attr :transition, :map, default: @default_transition
  attr :on_dismiss, :string, default: nil
  attr :on_dismiss_payload, :map, default: %{}
  attr :rest, :global

  slot :title
  slot :subtitle
  slot :footer
  slot :close

  def modal(assigns) do
    inner_block = Map.get(assigns, :inner_block)

    transition =
      assigns
      |> Map.get(:transition, @default_transition)
      |> normalize_transition()

    show_command = maybe_show(assigns.show, assigns.id, transition)

    hide_command =
      hide(assigns.id, transition)
      |> maybe_with_dismiss(assigns.on_dismiss, assigns.on_dismiss_payload)

    dismiss_command =
      maybe_dismiss(
        assigns.dismissible?,
        assigns.id,
        transition,
        assigns.on_dismiss,
        assigns.on_dismiss_payload
      )

    assigns =
      assigns
      |> assign(:transition, transition)
      |> assign(:show_command, show_command)
      |> assign(:hide_command, hide_command)
      |> assign(:inner_block, inner_block)
      |> assign(:has_inner_block?, not is_nil(inner_block))
      |> assign(:title_id, title_id(assigns))
      |> assign(:description_id, description_id(assigns))
      |> assign(:click_away, dismiss_command)
      |> assign(:esc_command, dismiss_command)
      |> assign(:has_close_slot?, assigns.close != [])

    ~H"""
    <div
      id={@id}
      class={[
        "hidden fixed inset-0 z-50 flex items-center justify-center p-4 sm:p-6",
        "bg-black/50 backdrop-blur-sm",
        @class
      ]}
      phx-mounted={@show_command}
      phx-remove={@hide_command}
      phx-window-keydown={@dismissible? && @esc_command}
      phx-key={@dismissible? && "escape"}
      role="presentation"
      {@rest}
    >
      <div
        id={panel_id(@id)}
        class={[
          "hidden relative w-full max-w-lg rounded-xl border border-border bg-white shadow-2xl dark:bg-white",
          @panel_class
        ]}
        role="dialog"
        aria-modal="true"
        aria-labelledby={@title != [] && @title_id}
        aria-describedby={description_aria(@subtitle, @has_inner_block?, @description_id)}
        phx-click-away={@click_away}
      >
        <button
          :if={@dismissible? && !@has_close_slot?}
          type="button"
          class="absolute right-4 top-4 rounded-full p-2 text-muted-foreground transition hover:text-foreground hover:bg-muted"
          phx-click={@hide_command}
          aria-label="Close modal"
        >
          <.icon name="hero-x-mark" class="h-4 w-4" />
        </button>

        <div :if={@has_close_slot?} class="absolute right-4 top-4">
          {render_slot(@close, hide: @hide_command)}
        </div>

        <div :if={@title != []} class="px-6 pt-6">
          <h2 id={@title_id} class="text-lg font-semibold leading-7 text-foreground">
            {render_slot(@title)}
          </h2>
          <p :if={@subtitle != []} class="mt-1 text-sm text-muted-foreground" id={@description_id}>
            {render_slot(@subtitle)}
          </p>
        </div>

        <div id={@subtitle == [] && @description_id} class={body_classes(@title, @subtitle)}>
          {render_slot(@inner_block, hide: @hide_command)}
        </div>

        <div
          :if={@footer != []}
          class="px-6 pb-6 pt-4 flex flex-col-reverse gap-2 sm:flex-row sm:justify-end sm:gap-3"
        >
          {render_slot(@footer, hide: @hide_command)}
        </div>
      </div>
    </div>
    """
  end

  # -----------------------------------------------------------------------------
  # Public helpers
  # -----------------------------------------------------------------------------

  @doc """
  Returns a `Phoenix.LiveView.JS` pipeline that reveals the modal overlay and
  panel. Use in `phx-click` handlers (`phx-click={Modal.show("modal-id")}`).
  """
  def show(id) when is_binary(id), do: show(%JS{}, id, default_transition(), [])

  def show(id, opts) when is_binary(id) and is_list(opts),
    do: show(%JS{}, id, default_transition(), opts)

  def show(id, transition) when is_binary(id) and is_map(transition),
    do: show(%JS{}, id, transition, [])

  def show(%JS{} = js, id) when is_binary(id), do: show(js, id, default_transition(), [])

  def show(id, transition, opts) when is_binary(id) and is_map(transition) and is_list(opts),
    do: show(%JS{}, id, transition, opts)

  def show(%JS{} = js, id, transition) when is_binary(id) and is_map(transition),
    do: show(js, id, transition, [])

  def show(%JS{} = js, id, transition, opts)
      when is_binary(id) and is_map(transition) and is_list(opts) do
    transition = normalize_transition(transition)

    js
    |> JS.show(
      to: selector(id),
      display: "flex",
      transition: to_js_transition(transition.enter.wrapper)
    )
    |> JS.show(to: panel_selector(id), transition: to_js_transition(transition.enter.panel))
  end

  @doc """
  Returns a `Phoenix.LiveView.JS` pipeline that hides the modal overlay and
  panel with the configured leave animations.
  """
  def hide(id) when is_binary(id), do: hide(%JS{}, id, default_transition())
  def hide(%JS{} = js, id) when is_binary(id), do: hide(js, id, default_transition())

  def hide(id, transition) when is_binary(id) and is_map(transition),
    do: hide(%JS{}, id, transition)

  def hide(%JS{} = js, id, transition) when is_binary(id) and is_map(transition) do
    transition = normalize_transition(transition)

    js
    |> JS.hide(to: panel_selector(id), transition: to_js_transition(transition.leave.panel))
    |> JS.hide(to: selector(id), transition: to_js_transition(transition.leave.wrapper))
  end

  # -----------------------------------------------------------------------------
  # Private helpers
  # -----------------------------------------------------------------------------

  defp maybe_show(true, id, transition), do: show(id, transition)
  defp maybe_show(false, _id, _transition), do: nil

  defp maybe_dismiss(false, _id, _transition, _event, _payload), do: nil

  defp maybe_dismiss(true, id, transition, event, payload) do
    hide(id, transition) |> maybe_with_dismiss(event, payload)
  end

  defp maybe_with_dismiss(js, nil, _payload), do: js

  defp maybe_with_dismiss(js, event, payload) do
    JS.push(js, event, value: payload)
  end

  defp title_id(assigns), do: "#{assigns.id}-title"

  defp description_id(assigns), do: "#{assigns.id}-description"

  defp description_aria(subtitle, has_inner_block?, description_id) do
    cond do
      subtitle != [] -> description_id
      has_inner_block? -> description_id
      true -> nil
    end
  end

  defp body_classes(title, subtitle) do
    padding_top = if title == [] && subtitle == [], do: "pt-6", else: "pt-4"
    "px-6 #{padding_top} pb-6 text-sm text-foreground"
  end

  defp selector(id), do: "##{id}"

  defp panel_selector(id), do: "##{panel_id(id)}"

  defp panel_id(id), do: "#{id}-panel"

  defp normalize_transition(%{enter: enter, leave: leave} = _transition) do
    %{
      enter: %{
        wrapper: normalize_segment(enter[:wrapper], @default_transition.enter.wrapper),
        panel: normalize_segment(enter[:panel], @default_transition.enter.panel)
      },
      leave: %{
        wrapper: normalize_segment(leave[:wrapper], @default_transition.leave.wrapper),
        panel: normalize_segment(leave[:panel], @default_transition.leave.panel)
      }
    }
  end

  defp normalize_transition(_), do: @default_transition

  defp normalize_segment(nil, fallback), do: fallback

  defp normalize_segment(%{classes: _classes, from: _from, to: _to} = segment, _fallback),
    do: segment

  defp normalize_segment(segment, fallback) when is_map(segment) do
    %{
      classes: Map.get(segment, :classes, fallback.classes),
      from: Map.get(segment, :from, fallback.from),
      to: Map.get(segment, :to, fallback.to)
    }
  end

  defp normalize_segment(_, fallback), do: fallback

  defp to_js_transition(%{classes: classes, from: from, to: to}) do
    {classes, from, to}
  end

  defp default_transition, do: @default_transition
end
