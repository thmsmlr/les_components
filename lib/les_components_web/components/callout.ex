defmodule LesComponentsWeb.Components.Callout do
  @moduledoc """
  A versatile callout component for highlighting key information, inspired by the
  Flux UI callout patterns.

  The callout supports semantic variants, custom color palettes, optional icons,
  flexible title/body slots, inline or stacked actions, and dedicated control
  areas for toggles or dismiss buttons.

  ## Usage

      <.callout title="Update available" description="Install the latest release to get new features." />

      <.callout variant="success" icon_name="hero-check-circle" title="Launch complete">
        <:text>Your deployment finished without any issues.</:text>
        <:actions>
          <.button size="sm">View logs</.button>
        </:actions>
      </.callout>

      <.callout color="violet" inline icon_name="hero-sparkles" dismissible>
        <:heading>Upgrade to Pro</:heading>
        <:text>Unlock unlimited projects, priority support, and custom domains.</:text>
        <:actions>
          <.button size="sm">Start trial</.button>
          <.button variant="outline" size="sm">Compare plans</.button>
        </:actions>
      </.callout>

  """
  use Phoenix.Component

  import LesComponentsWeb.CoreComponents, only: [icon: 1]
  alias Phoenix.LiveView.JS

  @variants ~w(secondary success warning danger)

  @palettes %{
    "zinc" => %{
      background: "bg-zinc-50 dark:bg-zinc-900/40",
      border: "border-zinc-200 dark:border-zinc-800/70",
      text: "text-zinc-950 dark:text-zinc-100",
      muted: "text-zinc-600 dark:text-zinc-300",
      icon_container:
        "bg-zinc-100 dark:bg-zinc-900/60 border border-zinc-200 dark:border-zinc-800/80 text-zinc-600 dark:text-zinc-300",
      icon_color: "text-zinc-500 dark:text-zinc-300"
    },
    "blue" => %{
      background: "bg-blue-50 dark:bg-blue-950/30",
      border: "border-blue-200 dark:border-blue-900/60",
      text: "text-blue-950 dark:text-blue-100",
      muted: "text-blue-700 dark:text-blue-300",
      icon_container:
        "bg-blue-100 dark:bg-blue-950/50 border border-blue-200 dark:border-blue-900/70 text-blue-600 dark:text-blue-200",
      icon_color: "text-blue-600 dark:text-blue-200"
    },
    "sky" => %{
      background: "bg-sky-50 dark:bg-sky-950/30",
      border: "border-sky-200 dark:border-sky-900/60",
      text: "text-sky-950 dark:text-sky-100",
      muted: "text-sky-700 dark:text-sky-300",
      icon_container:
        "bg-sky-100 dark:bg-sky-950/50 border border-sky-200 dark:border-sky-900/70 text-sky-600 dark:text-sky-200",
      icon_color: "text-sky-600 dark:text-sky-200"
    },
    "indigo" => %{
      background: "bg-indigo-50 dark:bg-indigo-950/30",
      border: "border-indigo-200 dark:border-indigo-900/60",
      text: "text-indigo-950 dark:text-indigo-100",
      muted: "text-indigo-700 dark:text-indigo-300",
      icon_container:
        "bg-indigo-100 dark:bg-indigo-950/50 border border-indigo-200 dark:border-indigo-900/70 text-indigo-600 dark:text-indigo-200",
      icon_color: "text-indigo-600 dark:text-indigo-200"
    },
    "violet" => %{
      background: "bg-violet-50 dark:bg-violet-950/30",
      border: "border-violet-200 dark:border-violet-900/60",
      text: "text-violet-950 dark:text-violet-100",
      muted: "text-violet-700 dark:text-violet-300",
      icon_container:
        "bg-violet-100 dark:bg-violet-950/50 border border-violet-200 dark:border-violet-900/70 text-violet-600 dark:text-violet-200",
      icon_color: "text-violet-600 dark:text-violet-200"
    },
    "purple" => %{
      background: "bg-purple-50 dark:bg-purple-950/30",
      border: "border-purple-200 dark:border-purple-900/60",
      text: "text-purple-950 dark:text-purple-100",
      muted: "text-purple-700 dark:text-purple-300",
      icon_container:
        "bg-purple-100 dark:bg-purple-950/50 border border-purple-200 dark:border-purple-900/70 text-purple-600 dark:text-purple-200",
      icon_color: "text-purple-600 dark:text-purple-200"
    },
    "fuchsia" => %{
      background: "bg-fuchsia-50 dark:bg-fuchsia-950/30",
      border: "border-fuchsia-200 dark:border-fuchsia-900/60",
      text: "text-fuchsia-950 dark:text-fuchsia-100",
      muted: "text-fuchsia-700 dark:text-fuchsia-300",
      icon_container:
        "bg-fuchsia-100 dark:bg-fuchsia-950/50 border border-fuchsia-200 dark:border-fuchsia-900/70 text-fuchsia-600 dark:text-fuchsia-200",
      icon_color: "text-fuchsia-600 dark:text-fuchsia-200"
    },
    "pink" => %{
      background: "bg-pink-50 dark:bg-pink-950/30",
      border: "border-pink-200 dark:border-pink-900/60",
      text: "text-pink-950 dark:text-pink-100",
      muted: "text-pink-700 dark:text-pink-300",
      icon_container:
        "bg-pink-100 dark:bg-pink-950/50 border border-pink-200 dark:border-pink-900/70 text-pink-600 dark:text-pink-200",
      icon_color: "text-pink-600 dark:text-pink-200"
    },
    "rose" => %{
      background: "bg-rose-50 dark:bg-rose-950/30",
      border: "border-rose-200 dark:border-rose-900/60",
      text: "text-rose-950 dark:text-rose-100",
      muted: "text-rose-700 dark:text-rose-300",
      icon_container:
        "bg-rose-100 dark:bg-rose-950/50 border border-rose-200 dark:border-rose-900/70 text-rose-600 dark:text-rose-200",
      icon_color: "text-rose-600 dark:text-rose-200"
    },
    "red" => %{
      background: "bg-red-50 dark:bg-red-950/30",
      border: "border-red-200 dark:border-red-900/60",
      text: "text-red-950 dark:text-red-100",
      muted: "text-red-700 dark:text-red-300",
      icon_container:
        "bg-red-100 dark:bg-red-950/50 border border-red-200 dark:border-red-900/70 text-red-600 dark:text-red-200",
      icon_color: "text-red-600 dark:text-red-200"
    },
    "orange" => %{
      background: "bg-orange-50 dark:bg-orange-950/30",
      border: "border-orange-200 dark:border-orange-900/60",
      text: "text-orange-950 dark:text-orange-100",
      muted: "text-orange-700 dark:text-orange-300",
      icon_container:
        "bg-orange-100 dark:bg-orange-950/50 border border-orange-200 dark:border-orange-900/70 text-orange-600 dark:text-orange-200",
      icon_color: "text-orange-600 dark:text-orange-200"
    },
    "amber" => %{
      background: "bg-amber-50 dark:bg-amber-950/30",
      border: "border-amber-200 dark:border-amber-900/60",
      text: "text-amber-950 dark:text-amber-100",
      muted: "text-amber-700 dark:text-amber-300",
      icon_container:
        "bg-amber-100 dark:bg-amber-950/50 border border-amber-200 dark:border-amber-900/70 text-amber-600 dark:text-amber-200",
      icon_color: "text-amber-600 dark:text-amber-200"
    },
    "yellow" => %{
      background: "bg-yellow-50 dark:bg-yellow-950/25",
      border: "border-yellow-200 dark:border-yellow-900/60",
      text: "text-yellow-950 dark:text-yellow-100",
      muted: "text-yellow-700 dark:text-yellow-300",
      icon_container:
        "bg-yellow-100 dark:bg-yellow-950/40 border border-yellow-200 dark:border-yellow-900/70 text-yellow-600 dark:text-yellow-200",
      icon_color: "text-yellow-600 dark:text-yellow-200"
    },
    "lime" => %{
      background: "bg-lime-50 dark:bg-lime-950/25",
      border: "border-lime-200 dark:border-lime-900/60",
      text: "text-lime-950 dark:text-lime-100",
      muted: "text-lime-700 dark:text-lime-300",
      icon_container:
        "bg-lime-100 dark:bg-lime-950/40 border border-lime-200 dark:border-lime-900/70 text-lime-600 dark:text-lime-200",
      icon_color: "text-lime-600 dark:text-lime-200"
    },
    "green" => %{
      background: "bg-green-50 dark:bg-green-950/30",
      border: "border-green-200 dark:border-green-900/60",
      text: "text-green-950 dark:text-green-100",
      muted: "text-green-700 dark:text-green-300",
      icon_container:
        "bg-green-100 dark:bg-green-950/50 border border-green-200 dark:border-green-900/70 text-green-600 dark:text-green-200",
      icon_color: "text-green-600 dark:text-green-200"
    },
    "emerald" => %{
      background: "bg-emerald-50 dark:bg-emerald-950/30",
      border: "border-emerald-200 dark:border-emerald-900/60",
      text: "text-emerald-950 dark:text-emerald-100",
      muted: "text-emerald-700 dark:text-emerald-300",
      icon_container:
        "bg-emerald-100 dark:bg-emerald-950/50 border border-emerald-200 dark:border-emerald-900/70 text-emerald-600 dark:text-emerald-200",
      icon_color: "text-emerald-600 dark:text-emerald-200"
    },
    "teal" => %{
      background: "bg-teal-50 dark:bg-teal-950/30",
      border: "border-teal-200 dark:border-teal-900/60",
      text: "text-teal-950 dark:text-teal-100",
      muted: "text-teal-700 dark:text-teal-300",
      icon_container:
        "bg-teal-100 dark:bg-teal-950/50 border border-teal-200 dark:border-teal-900/70 text-teal-600 dark:text-teal-200",
      icon_color: "text-teal-600 dark:text-teal-200"
    },
    "cyan" => %{
      background: "bg-cyan-50 dark:bg-cyan-950/30",
      border: "border-cyan-200 dark:border-cyan-900/60",
      text: "text-cyan-950 dark:text-cyan-100",
      muted: "text-cyan-700 dark:text-cyan-300",
      icon_container:
        "bg-cyan-100 dark:bg-cyan-950/50 border border-cyan-200 dark:border-cyan-900/70 text-cyan-600 dark:text-cyan-200",
      icon_color: "text-cyan-600 dark:text-cyan-200"
    }
  }

  @allowed_colors Map.keys(@palettes)

  @variant_colors %{
    "secondary" => "zinc",
    "success" => "emerald",
    "warning" => "amber",
    "danger" => "red"
  }

  attr :variant, :string,
    default: "secondary",
    values: @variants,
    doc: "Semantic variant that maps to a default color palette"

  attr :color, :string,
    default: nil,
    values: [nil | @allowed_colors],
    doc: "Override the callout color palette"

  attr :icon_name, :string,
    default: nil,
    doc: "Optional icon to display inside the callout"

  attr :title, :string,
    default: nil,
    doc: "Shorthand heading text"

  attr :description, :string,
    default: nil,
    doc: "Shorthand body text"

  attr :inline, :boolean,
    default: false,
    doc: "Display actions inline with content (otherwise stack below)"

  attr :dismissible, :boolean,
    default: false,
    doc: "Show a dismiss control that removes the callout when clicked"

  attr :dismiss_label, :string,
    default: "Dismiss",
    doc: "Accessible label for the dismiss button"

  attr :on_dismiss, :any,
    default: nil,
    doc: "Optional dismiss handler (string event or JS command)"

  attr :on_dismiss_payload, :map,
    default: %{},
    doc: "Additional payload applied as `phx-value-*` attributes on the dismiss button"

  attr :auto_dismiss, :boolean,
    default: true,
    doc: "Automatically collapse the callout after the dismiss control runs"

  attr :id, :string,
    default: "",
    doc: "DOM id for the callout container"

  attr :class, :string,
    default: "",
    doc: "Additional CSS classes"

  attr :rest, :global, doc: "Additional HTML attributes"

  slot :icon, doc: "Custom icon slot"
  slot :heading, doc: "Custom heading content"
  slot :text, doc: "Supporting text content"

  slot :actions, doc: "Call-to-action buttons or links" do
    attr :class, :string
  end

  slot :controls, doc: "Optional controls such as dismiss buttons or toggles"
  slot :inner_block, doc: "Additional body content", required: false

  def callout(assigns) do
    color_name = resolve_color(assigns[:color], assigns.variant)
    palette = palette(color_name)
    dismiss_attrs = build_dismiss_attrs(assigns.on_dismiss, assigns.on_dismiss_payload)

    has_heading_slot? = slot_assigned?(assigns.heading)
    has_text_slot? = slot_assigned?(assigns.text)
    has_icon_slot? = slot_assigned?(assigns.icon)
    has_actions? = slot_assigned?(assigns.actions)
    has_controls? = slot_assigned?(assigns.controls)
    has_inner_block? = slot_assigned?(assigns.inner_block)

    actions_class_override = actions_slot_class(assigns.actions)

    callout_id =
      case assigns[:id] do
        id when is_binary(id) and id != "" -> id
        _ -> "callout-#{System.unique_integer()}"
      end

    assigns =
      assigns
      |> assign(:id, callout_id)
      |> assign(:palette, palette)
      |> assign(:color_name, color_name)
      |> assign(:has_heading_slot?, has_heading_slot?)
      |> assign(:has_text_slot?, has_text_slot?)
      |> assign(:has_icon_slot?, has_icon_slot?)
      |> assign(:has_icon?, has_icon_slot? or not is_nil(assigns.icon_name))
      |> assign(:has_actions?, has_actions?)
      |> assign(:has_controls?, has_controls?)
      |> assign(:inline_actions?, assigns.inline and has_actions?)
      |> assign(:has_inner_block?, has_inner_block?)
      |> assign(:dismiss_attrs, dismiss_attrs)
      |> assign(:dismissible?, assigns.dismissible)
      |> assign(:auto_dismiss?, assigns.auto_dismiss)
      |> assign(:actions_class_override, actions_class_override)

    ~H"""
    <section
      role="status"
      id={@id}
      phx-hook=".CalloutDismiss"
      class={[
        "relative w-full overflow-hidden rounded-xl border p-4 transition-colors",
        @palette.background,
        @palette.border,
        @palette.text,
        @class
      ]}
      {@rest}
    >
      <div class={[
        "flex w-full gap-4",
        @inline_actions? && "flex-wrap items-start md:items-center"
      ]}>
        <div class="flex flex-1 gap-3">
          <div
            :if={@has_icon?}
            class={[
              "flex h-10 w-10 shrink-0 items-center justify-center rounded-lg border text-base",
              @palette.icon_container
            ]}
          >
            <%= if @has_icon_slot? do %>
              {render_slot(@icon)}
            <% else %>
              <%= if @icon_name do %>
                <.icon name={@icon_name} class={"h-5 w-5 #{@palette.icon_color}"} />
              <% end %>
            <% end %>
          </div>

          <div class="flex-1 min-w-0 space-y-2 text-sm">
            <%= if @has_heading_slot? do %>
              {render_slot(@heading, %{class: heading_class(@palette)})}
            <% else %>
              <%= if @title do %>
                <h3 class={heading_class(@palette)}>{@title}</h3>
              <% end %>
            <% end %>

            <%= if @has_text_slot? do %>
              {render_slot(@text, %{class: text_class(@palette)})}
            <% else %>
              <%= if @description do %>
                <p class={text_class(@palette)}>{@description}</p>
              <% end %>
            <% end %>

            <div :if={@has_inner_block?} class="space-y-2 text-sm text-inherit">
              {render_slot(@inner_block)}
            </div>
          </div>
        </div>

        <div :if={@has_controls? or @dismissible?} class="ml-auto flex items-start gap-2 text-sm">
          {render_slot(@controls)}
          <button
            :if={@dismissible?}
            type="button"
            class="inline-flex size-8 items-center justify-center rounded-md border border-transparent text-sm font-medium text-inherit/70 hover:bg-black/5 focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2"
            aria-label={@dismiss_label}
            {@dismiss_attrs}
            data-callout-dismiss
            data-callout-auto-dismiss={to_string(@auto_dismiss?)}
          >
            <.icon name="hero-x-mark" class="h-4 w-4" />
          </button>
        </div>

        <div
          :if={@inline_actions?}
          class={inline_actions_class(@actions_class_override)}
        >
          {render_slot(@actions)}
        </div>
      </div>

      <div
        :if={@has_actions? and not @inline_actions?}
        class={stacked_actions_class(@actions_class_override)}
      >
        {render_slot(@actions)}
      </div>
    </section>

    <script :type={Phoenix.LiveView.ColocatedHook} name=".CalloutDismiss">
      export default {
        mounted() {
          this.handleClick = (event) => {
            const dismiss = event.target.closest('[data-callout-dismiss]')
            if (!dismiss) return

            const autoDismiss = dismiss.dataset.calloutAutoDismiss !== 'false'

            if (dismiss.hasAttribute('phx-click')) {
              if (autoDismiss) {
                // Allow Phoenix to process the click before animating removal
                setTimeout(() => this.dismiss(), 0)
              }

              return
            }

            if (!autoDismiss) {
              return
            }

            event.preventDefault()
            this.dismiss()
          }

          this.el.addEventListener('click', this.handleClick)
        },

        destroyed() {
          this.cleanup()
        },

        cleanup() {
          if (this.handleClick) {
            this.el.removeEventListener('click', this.handleClick)
          }
        },

        dismiss() {
          const el = this.el
          if (!el) return

          el.style.transition = 'opacity 200ms ease, transform 200ms ease'
          el.style.opacity = '0'
          el.style.transform = 'translateY(-4px)'

          setTimeout(() => {
            el.style.height = el.offsetHeight + 'px'
            el.style.transition = 'height 200ms ease, margin 200ms ease, padding 200ms ease'
            el.style.overflow = 'hidden'
            requestAnimationFrame(() => {
              el.style.height = '0'
              el.style.margin = '0'
              el.style.paddingTop = '0'
              el.style.paddingBottom = '0'
            })

            setTimeout(() => {
              el.remove()
            }, 220)
          }, 200)
        }
      }
    </script>
    """
  end

  attr :class, :string, default: "", doc: "Additional classes for the heading element"
  slot :inner_block, required: true

  def callout_heading(assigns) do
    ~H"""
    <h3 class={["text-sm font-semibold leading-5", @class]}>
      {render_slot(@inner_block)}
    </h3>
    """
  end

  attr :class, :string, default: "", doc: "Additional classes for supporting text"
  slot :inner_block, required: true

  def callout_text(assigns) do
    ~H"""
    <p class={["text-sm leading-6", @class]}>
      {render_slot(@inner_block)}
    </p>
    """
  end

  defp build_dismiss_attrs(on_dismiss, payload) do
    base_attrs =
      cond do
        is_nil(on_dismiss) ->
          []

        match?(%JS{}, on_dismiss) ->
          [{"phx-click", on_dismiss}]

        is_list(on_dismiss) ->
          Enum.map(on_dismiss, fn
            {key, value} when is_atom(key) ->
              {normalize_attr_key(key), value}

            {key, value} ->
              {to_string(key), value}
          end)

        true ->
          [{"phx-click", on_dismiss}]
      end

    payload_attrs =
      payload
      |> Enum.map(fn {key, value} ->
        {"phx-value-#{normalize_attr_key(key)}", value}
      end)

    Map.new(base_attrs ++ payload_attrs)
  end

  defp normalize_attr_key(key) do
    key
    |> to_string()
    |> String.replace("_", "-")
  end

  defp actions_slot_class([]), do: nil

  defp actions_slot_class(actions) do
    actions
    |> Enum.find_value(& &1[:class])
  end

  defp inline_actions_class(nil) do
    "flex flex-wrap items-center gap-2 w-full justify-end md:w-auto"
  end

  defp inline_actions_class(class), do: class

  defp stacked_actions_class(nil) do
    "mt-4 flex w-full flex-wrap justify-end gap-2"
  end

  defp stacked_actions_class(class), do: class

  defp resolve_color(nil, variant), do: Map.fetch!(@variant_colors, variant)
  defp resolve_color(color, _variant) when color in @allowed_colors, do: color
  defp resolve_color(_color, variant), do: Map.fetch!(@variant_colors, variant)

  defp palette(color) do
    Map.fetch!(@palettes, color)
  end

  defp slot_assigned?(slot), do: match?([_ | _], slot)

  defp heading_class(palette) do
    ["text-sm font-semibold leading-5", palette.text]
  end

  defp text_class(palette) do
    ["text-sm leading-6", palette.muted]
  end
end
