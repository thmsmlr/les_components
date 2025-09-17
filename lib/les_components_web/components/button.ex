defmodule LesComponentsWeb.Components.Button do
  use Phoenix.Component

  @doc """
  Renders a semantic button component with support for variants, sizes, icons, and loading states.

  This component renders a semantic `<button>` by default but switches to `<a>` when linking.
  It supports visual variants, color palette, sizes, icons, and loading states (controlled or
  LiveView-driven via `phx-*-loading`).

  ## Features
  - Semantic HTML (button/anchor based on usage)
  - Visual variants: outline, primary, filled, danger, ghost, subtle
  - Color palette for primary variant (Tailwind colors)
  - Standard sizes: base, sm, xs
  - Icon support via named slots or convenience props
  - Loading states: controlled and LiveView-driven (uncontrolled)
  - Square layout for icon-only buttons
  - Inset utility for ghost/subtle variants
  - Button groups for related actions

  ## Examples

      # Basic button
      <.button>Click me</.button>

      # Primary variant with color
      <.button variant="primary" color="blue">Save</.button>

      # With icons (prefer slots)
      <.button>
        <:leading><.icon name="hero-arrow-down-tray" class="size-4 shrink-0" /></:leading>
        Export
      </.button>
      <.button>
        Options
        <:trailing><.icon name="hero-chevron-down" class="size-4 shrink-0" /></:trailing>
      </.button>

      # Icon-only button
      <.button square aria-label="Close">
        <:leading><.icon name="hero-x-mark" class="size-4 shrink-0" /></:leading>
      </.button>

      # Default: no loading (opt-in)
      <.button>Save</.button>

      # Uncontrolled loading (LiveView-driven)
      <.button loading="auto" phx-click="save">Save</.button>
      <.button loading="auto" type="submit">Save</.button>

      # Controlled loading ON/OFF
      <.button loading={true}>Saving…</.button>
      <.button loading={false}>Idle</.button>

      # As links
      <.button href="https://example.com">External</.button>
      <.button navigate={~p"/dashboard"}>Dashboard</.button>
      <.button patch={~p"/users?sort=name"}>Sort</.button>

  """
  attr :as, :atom, default: :button, values: [:button, :a, :div], doc: "HTML tag to render"
  attr :href, :string, default: nil, doc: "External link URL (renders as anchor)"
  attr :navigate, :string, default: nil, doc: "LiveView navigation path"
  attr :patch, :string, default: nil, doc: "LiveView patch path"
  attr :type, :string, default: "button", values: ["button", "submit"], doc: "Button type"

  attr :variant, :string,
    default: "outline",
    values: ["outline", "primary", "filled", "danger", "ghost", "subtle"],
    doc: "Visual variant"

  attr :color, :string, default: "zinc", doc: "Tailwind color name for primary variant"
  attr :size, :string, default: "base", values: ["base", "sm", "xs"], doc: "Button size"
  # Prefer the named slots for icons. Use leading/trailing slots with `icon` or inner content.

  attr :square, :boolean, default: false, doc: "Make width equal height"
  attr :inset, :any, default: false, doc: "Negate padding for ghost/subtle (true or side name)"
  # Loading control: true | false | "auto" | :auto | nil (default nil)
  # - true     => controlled ON (force spinner visible, disable interaction)
  # - false    => controlled OFF (no spinner, normal interaction unless caller disables)
  # - "auto"   => uncontrolled (spinner + interaction tied to phx-*-loading)
  # - :auto    => uncontrolled (atom form also supported)
  # - nil      => no loading behavior (spinner not rendered)
  attr :loading, :any,
    default: nil,
    doc: "Loading control: true | false | \"auto\" | :auto | nil (default nil)"

  # Allow explicit disabled; also applied automatically when loading == true for <button>
  attr :disabled, :boolean, default: false, doc: "Disable the button explicitly"

  attr :disable_with, :string,
    default: nil,
    doc: "Text to show when button is disabled during loading"

  attr :class, :string, default: "", doc: "Additional CSS classes"
  attr :rest, :global, doc: "Additional HTML attributes"

  slot :inner_block, doc: "Button content"

  slot :leading, doc: "Optional content rendered before the label (e.g., icon)" do
    attr :icon, :string, doc: "Convenience icon name for leading slot"
    attr :class, :string, doc: "Additional classes for the leading icon"
  end

  slot :trailing, doc: "Optional content rendered after the label (e.g., icon)" do
    attr :icon, :string, doc: "Convenience icon name for trailing slot"
    attr :class, :string, doc: "Additional classes for the trailing icon"
  end

  slot :spinner, doc: "Optional spinner content to render when loading" do
    attr :icon, :string, doc: "Convenience icon name for spinner"
    attr :class, :string, doc: "Additional classes for the spinner icon"
  end

  def button(assigns) do
    # Normalize loading mode for API: true | false | :auto | nil
    loading_mode = normalize_loading_mode(assigns[:loading])
    assigns = assign(assigns, :loading_mode, loading_mode)

    # Build CSS classes (includes loading gating when applicable)
    classes = build_button_classes(assigns)
    assigns = assign(assigns, :computed_classes, classes)

    ~H"""
    <button
      :if={!@href and !@navigate and !@patch and @as == :button}
      type={@type}
      class={@computed_classes}
      disabled={@disabled or @loading_mode == :on}
      aria-busy={@loading_mode == :on}
      {@rest}
    >
      <%= if @leading != [] do %>
        <%= for entry <- @leading do %>
          <.icon :if={entry[:icon]} name={entry.icon} class={["size-4 shrink-0", entry[:class]]} />
          <%= if entry[:inner_block] do %>
            {render_slot(entry)}
          <% end %>
        <% end %>
      <% end %>
      {render_spinner(assigns)}
      <!-- Normal text (hidden when loading with disable_with) -->
      <span :if={@disable_with} class="phx-click-loading:hidden phx-submit-loading:hidden">
        {render_slot(@inner_block)}
      </span>
      <!-- Disabled text (shown when loading with disable_with) -->
      <span :if={@disable_with} class="hidden phx-click-loading:inline phx-submit-loading:inline">
        {@disable_with}
      </span>
      <!-- Fallback for no disable_with -->
      <span :if={!@disable_with}>
        {render_slot(@inner_block)}
      </span>
      <%= if @trailing != [] do %>
        <%= for entry <- @trailing do %>
          <%= if entry[:inner_block] do %>
            {render_slot(entry)}
          <% end %>
          <.icon :if={entry[:icon]} name={entry.icon} class={["size-4 shrink-0", entry[:class]]} />
        <% end %>
      <% end %>
    </button>

    <a
      :if={@href}
      href={@href}
      class={@computed_classes}
      aria-disabled={@loading_mode == :on}
      tabindex={if @loading_mode == :on, do: "-1", else: nil}
      {@rest}
    >
      <%= if @leading != [] do %>
        <%= for entry <- @leading do %>
          <.icon :if={entry[:icon]} name={entry.icon} class={["size-4 shrink-0", entry[:class]]} />
          <%= if entry[:inner_block] do %>
            {render_slot(entry)}
          <% end %>
        <% end %>
      <% end %>
      {render_spinner(assigns)}
      <!-- Normal text (hidden when loading with disable_with) -->
      <span :if={@disable_with} class="phx-click-loading:hidden phx-submit-loading:hidden">
        {render_slot(@inner_block)}
      </span>
      <!-- Disabled text (shown when loading with disable_with) -->
      <span :if={@disable_with} class="hidden phx-click-loading:inline phx-submit-loading:inline">
        {@disable_with}
      </span>
      <!-- Fallback for no disable_with -->
      <span :if={!@disable_with}>
        {render_slot(@inner_block)}
      </span>
      <%= if @trailing != [] do %>
        <%= for entry <- @trailing do %>
          <%= if entry[:inner_block] do %>
            {render_slot(entry)}
          <% end %>
          <.icon :if={entry[:icon]} name={entry.icon} class={["size-4 shrink-0", entry[:class]]} />
        <% end %>
      <% end %>
    </a>

    <a
      :if={@navigate}
      href={@navigate}
      data-phx-link="redirect"
      data-phx-link-state="push"
      class={@computed_classes}
      aria-disabled={@loading_mode == :on}
      tabindex={if @loading_mode == :on, do: "-1", else: nil}
      {@rest}
    >
      <%= if @leading != [] do %>
        <%= for entry <- @leading do %>
          <.icon :if={entry[:icon]} name={entry.icon} class={["size-4 shrink-0", entry[:class]]} />
          <%= if entry[:inner_block] do %>
            {render_slot(entry)}
          <% end %>
        <% end %>
      <% end %>
      {render_spinner(assigns)}
      <!-- Normal text (hidden when loading with disable_with) -->
      <span :if={@disable_with} class="phx-click-loading:hidden phx-submit-loading:hidden">
        {render_slot(@inner_block)}
      </span>
      <!-- Disabled text (shown when loading with disable_with) -->
      <span :if={@disable_with} class="hidden phx-click-loading:inline phx-submit-loading:inline">
        {@disable_with}
      </span>
      <!-- Fallback for no disable_with -->
      <span :if={!@disable_with}>
        {render_slot(@inner_block)}
      </span>
      <%= if @trailing != [] do %>
        <%= for entry <- @trailing do %>
          <%= if entry[:inner_block] do %>
            {render_slot(entry)}
          <% end %>
          <.icon :if={entry[:icon]} name={entry.icon} class={["size-4 shrink-0", entry[:class]]} />
        <% end %>
      <% end %>
    </a>

    <a
      :if={@patch}
      href={@patch}
      data-phx-link="patch"
      data-phx-link-state="push"
      class={@computed_classes}
      aria-disabled={@loading_mode == :on}
      tabindex={if @loading_mode == :on, do: "-1", else: nil}
      {@rest}
    >
      <%= if @leading != [] do %>
        <%= for entry <- @leading do %>
          <.icon :if={entry[:icon]} name={entry.icon} class={["size-4 shrink-0", entry[:class]]} />
          <%= if entry[:inner_block] do %>
            {render_slot(entry)}
          <% end %>
        <% end %>
      <% end %>
      {render_spinner(assigns)}
      <!-- Normal text (hidden when loading with disable_with) -->
      <span :if={@disable_with} class="phx-click-loading:hidden phx-submit-loading:hidden">
        {render_slot(@inner_block)}
      </span>
      <!-- Disabled text (shown when loading with disable_with) -->
      <span :if={@disable_with} class="hidden phx-click-loading:inline phx-submit-loading:inline">
        {@disable_with}
      </span>
      <!-- Fallback for no disable_with -->
      <span :if={!@disable_with}>
        {render_slot(@inner_block)}
      </span>
      <%= if @trailing != [] do %>
        <%= for entry <- @trailing do %>
          <%= if entry[:inner_block] do %>
            {render_slot(entry)}
          <% end %>
          <.icon :if={entry[:icon]} name={entry.icon} class={["size-4 shrink-0", entry[:class]]} />
        <% end %>
      <% end %>
    </a>

    <div
      :if={@as == :div}
      class={@computed_classes}
      {@rest}
    >
      <%= if @leading != [] do %>
        <%= for entry <- @leading do %>
          <.icon :if={entry[:icon]} name={entry.icon} class={["size-4 shrink-0", entry[:class]]} />
          <%= if entry[:inner_block] do %>
            {render_slot(entry)}
          <% end %>
        <% end %>
      <% end %>
      {render_spinner(assigns)}
      {render_slot(@inner_block)}
      <%= if @trailing != [] do %>
        <%= for entry <- @trailing do %>
          <%= if entry[:inner_block] do %>
            {render_slot(entry)}
          <% end %>
          <.icon :if={entry[:icon]} name={entry.icon} class={["size-4 shrink-0", entry[:class]]} />
        <% end %>
      <% end %>
    </div>
    """
  end

  @doc """
  Renders a button group for related actions with shared borders.

  ## Examples

      <.button_group>
        <.button>Oldest</.button>
        <.button>Newest</.button>
        <.button>Top</.button>
      </.button_group>

  """
  attr :class, :string, default: "", doc: "Additional CSS classes"
  attr :rest, :global, doc: "Additional HTML attributes"

  slot :inner_block, required: true, doc: "Button group content"

  def button_group(assigns) do
    ~H"""
    <div class={["inline-flex", @class]} role="group" {@rest}>
      <div class="[&>*:not(:first-child)]:border-l-0 [&>*:not(:first-child)]:rounded-l-none [&>*:not(:last-child)]:rounded-r-none [&>*]:focus:z-10">
        {render_slot(@inner_block)}
      </div>
    </div>
    """
  end

  # Build CSS classes for the button
  defp build_button_classes(assigns) do
    # Base classes (shared by all buttons) - following shadcn/ui style
    base_classes = [
      "inline-flex items-center justify-center gap-2",
      "rounded-md text-sm font-medium",
      "transition-colors focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-slate-950 focus-visible:ring-offset-2",
      "disabled:opacity-50 disabled:pointer-events-none"
    ]

    size_classes = get_size_classes(assigns.size, assigns.square)
    variant_classes = get_variant_classes(assigns.variant, assigns.color)
    inset_classes = get_inset_classes(assigns.inset, assigns.variant)
    loading_classes = get_loading_classes(assigns.loading_mode)

    [base_classes, size_classes, variant_classes, inset_classes, loading_classes, assigns.class]
  end

  # Get size-specific classes - following Fluxon guidelines
  defp get_size_classes(size, square) do
    case {size, square} do
      {"xs", true} -> "h-8 aspect-square p-0 text-xs"
      {"sm", true} -> "h-9 aspect-square p-0 text-sm"
      {"base", true} -> "h-10 aspect-square p-0 text-sm"
      {"xs", false} -> "h-8 px-2.5 text-xs"
      {"sm", false} -> "h-9 px-3 text-sm"
      {"base", false} -> "h-10 px-4 text-sm"
      {_, true} -> "h-10 aspect-square p-0 text-sm"
      {_, false} -> "h-10 px-4 text-sm"
    end
  end

  # Get variant-specific classes using shadcn/ui colors
  defp get_variant_classes(variant, color) do
    case variant do
      "outline" ->
        "border border-slate-200 bg-white hover:bg-slate-100 hover:text-slate-900 dark:border-slate-800 dark:bg-slate-950 dark:hover:bg-slate-800 dark:hover:text-slate-50"

      "primary" ->
        get_primary_variant_classes(color)

      "filled" ->
        "bg-slate-100 text-slate-900 hover:bg-slate-200 dark:bg-slate-800 dark:text-slate-50 dark:hover:bg-slate-700"

      "danger" ->
        "bg-red-500 text-white hover:bg-red-600 dark:bg-red-900 dark:hover:bg-red-800"

      "ghost" ->
        "hover:bg-slate-100 hover:text-slate-900 dark:hover:bg-slate-800 dark:hover:text-slate-50"

      "subtle" ->
        "bg-slate-100 text-slate-900 hover:bg-slate-200 dark:bg-slate-800 dark:text-slate-50 dark:hover:bg-slate-700"

      _ ->
        "border border-slate-200 bg-white hover:bg-slate-100 hover:text-slate-900 dark:border-slate-800 dark:bg-slate-950 dark:hover:bg-slate-800 dark:hover:text-slate-50"
    end
  end

  # Get primary variant classes with shadcn/ui color support
  defp get_primary_variant_classes(color) do
    case color do
      "zinc" ->
        "bg-slate-900 text-slate-50 hover:bg-slate-800 dark:bg-slate-50 dark:text-slate-900 dark:hover:bg-slate-200"

      "red" ->
        "bg-red-500 text-white hover:bg-red-600 dark:bg-red-600 dark:hover:bg-red-700"

      "blue" ->
        "bg-blue-500 text-white hover:bg-blue-600 dark:bg-blue-600 dark:hover:bg-blue-700"

      "emerald" ->
        "bg-emerald-500 text-white hover:bg-emerald-600 dark:bg-emerald-600 dark:hover:bg-emerald-700"

      "sky" ->
        "bg-sky-500 text-white hover:bg-sky-600 dark:bg-sky-600 dark:hover:bg-sky-700"

      "violet" ->
        "bg-violet-500 text-white hover:bg-violet-600 dark:bg-violet-600 dark:hover:bg-violet-700"

      "rose" ->
        "bg-rose-500 text-white hover:bg-rose-600 dark:bg-rose-600 dark:hover:bg-rose-700"

      _ ->
        "bg-slate-900 text-slate-50 hover:bg-slate-800 dark:bg-slate-50 dark:text-slate-900 dark:hover:bg-slate-200"
    end
  end

  # Get inset classes for ghost/subtle variants - Fluxon style inset utility
  defp get_inset_classes(false, _), do: []
  defp get_inset_classes(true, variant) when variant in ["ghost", "subtle"], do: "-m-1"

  defp get_inset_classes(side, variant) when variant in ["ghost", "subtle"] do
    case side do
      "top" -> "-mt-1"
      "bottom" -> "-mb-1"
      "left" -> "-ml-1"
      "right" -> "-mr-1"
      _ -> []
    end
  end

  defp get_inset_classes(_, _), do: []

  # Get loading-related classes
  defp get_loading_classes(:auto) do
    [
      "phx-click-loading:pointer-events-none",
      "phx-submit-loading:pointer-events-none"
    ]
  end

  defp get_loading_classes(:on), do: ["pointer-events-none"]
  defp get_loading_classes(_), do: []

  # Normalize API value to an internal mode
  defp normalize_loading_mode(value) do
    case value do
      "auto" -> :auto
      :auto -> :auto
      true -> :on
      false -> :off
      nil -> :none
      _ -> :none
    end
  end

  # Render spinner per loading mode
  defp render_spinner(assigns) do
    mode = assigns.loading_mode

    cond do
      mode == :none ->
        Phoenix.HTML.raw("")

      true ->
        spinner_classes = spinner_visibility_classes(mode)
        assigns = assign(assigns, :spinner_classes, spinner_classes)

        if assigns.spinner != [] do
          ~H"""
          <span class={@spinner_classes}>
            <%= for entry <- @spinner do %>
              <.icon
                :if={entry[:icon]}
                name={entry.icon}
                class={["size-4 shrink-0 animate-spin", entry[:class]]}
              />
              <%= if entry[:inner_block] do %>
                {render_slot(entry)}
              <% end %>
            <% end %>
          </span>
          """
        else
          ~H"""
          <svg
            class={"size-4 shrink-0 animate-spin " <> @spinner_classes}
            xmlns="http://www.w3.org/2000/svg"
            fill="none"
            viewBox="0 0 24 24"
          >
            <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4">
            </circle>
            <path
              class="opacity-75"
              fill="currentColor"
              d="m4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"
            >
            </path>
          </svg>
          """
        end
    end
  end

  defp spinner_visibility_classes(:auto),
    do: "hidden phx-click-loading:inline phx-submit-loading:inline"

  defp spinner_visibility_classes(:on), do: "inline"
  defp spinner_visibility_classes(_), do: "hidden"

  # Import the icon component
  defp icon(assigns) do
    LesComponentsWeb.CoreComponents.icon(assigns)
  end
end
