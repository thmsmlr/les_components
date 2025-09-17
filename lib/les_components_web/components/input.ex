defmodule LesComponentsWeb.Components.Input do
  use Phoenix.Component

  # Import the icon component from core components
  import LesComponentsWeb.CoreComponents, only: [icon: 1]

  # Import Phoenix.HTML.Form for normalize_value
  alias Phoenix.HTML.Form

  @doc """
  Renders an advanced input component following the Flux UI pattern.

  This component provides a flexible input interface with support for prefixes, suffixes,
  different sizes, validation states, and more. It follows both the Phoenix LiveView form
  conventions and the modern Flux UI design patterns.

  ## Features
  - Multiple sizes (sm, md, lg)
  - Inner prefixes and suffixes (inside the input container as flex items)
  - Outer prefixes and suffixes (outside the input, attached)
  - Error states with automatic field integration
  - Disabled states
  - Description and help text
  - Full Phoenix form field integration

  ## Examples

      # Basic input with label
      <.input field={f[:email]} label="Email" />

      # With inner prefix (no manual padding needed)
      <.input field={f[:url]} placeholder="www.example.com" label="Website">
        <:inner_prefix>https://</:inner_prefix>
      </.input>

      # With inner prefix icon
      <.input field={f[:cc]} placeholder="0000-0000-0000-0000" label="Credit Card">
        <:inner_prefix>
          <.icon name="hero-credit-card" class="size-4 text-zinc-400" />
        </:inner_prefix>
      </.input>

  """

  # Core attributes
  attr :id, :string, default: nil
  attr :name, :string, default: nil
  attr :value, :any, default: nil

  # Field integration (Phoenix forms)
  attr :field, Phoenix.HTML.FormField, default: nil

  # Input configuration
  attr :type, :string, default: "text"
  attr :size, :string, default: "md", values: ~w(sm md lg)
  attr :disabled, :boolean, default: false

  # Labels and help
  attr :label, :string, default: nil
  attr :description, :string, default: nil
  attr :help_text, :string, default: nil

  # Validation
  attr :errors, :list, default: []

  # Styling
  attr :class, :string, default: ""

  attr :rest, :global,
    include: ~w(accept autocomplete capture cols disabled form list max maxlength min minlength
         multiple pattern placeholder readonly required rows size step),
    doc: "Additional HTML attributes"

  # Slots for prefixes and suffixes
  slot :inner_prefix, doc: "Content inside the input container on the left (icons, text)" do
    attr :class, :string
  end

  slot :inner_suffix, doc: "Content inside the input container on the right (buttons, icons)" do
    attr :class, :string
  end

  slot :outer_prefix, doc: "Content outside the input on the left (selects, chips)" do
    attr :class, :string
  end

  slot :outer_suffix, doc: "Content outside the input on the right (buttons, actions)" do
    attr :class, :string
  end

  def input(%{field: %Phoenix.HTML.FormField{} = field} = assigns) do
    errors = if Phoenix.Component.used_input?(field), do: field.errors, else: []

    assigns
    |> assign(field: nil, id: assigns.id || field.id)
    |> assign(:errors, Enum.map(errors, &translate_error(&1)))
    |> assign_new(:name, fn -> field.name end)
    |> assign_new(:value, fn -> field.value end)
    |> input()
  end

  def input(assigns) do
    has_errors = assigns.errors != []
    has_outer_prefix = assigns.outer_prefix != []
    has_outer_suffix = assigns.outer_suffix != []
    has_inner_prefix = assigns.inner_prefix != []
    has_inner_suffix = assigns.inner_suffix != []

    assigns =
      assign(assigns,
        has_errors: has_errors,
        has_outer_prefix: has_outer_prefix,
        has_outer_suffix: has_outer_suffix,
        has_inner_prefix: has_inner_prefix,
        has_inner_suffix: has_inner_suffix
      )

    ~H"""
    <div class="w-full flex flex-col gap-y-2">
      <!-- Label -->
      <.maybe_label
        :if={@label}
        for={@id}
        label={@label}
        description={@description}
        help_text={@help_text}
      />
      
    <!-- Input group container following Flux UI pattern -->
      <div class="group/root flex isolate rounded-lg shadow-xs">
        <!-- Outer prefix -->
        <div
          :for={prefix <- @outer_prefix}
          :if={@has_outer_prefix}
          class={outer_prefix_classes(@size, @has_errors)}
        >
          {render_slot(prefix)}
        </div>
        
    <!-- Input container (like Flux UI label container) -->
        <div class={
          input_container_classes(@size, @has_errors, @disabled, @has_outer_prefix, @has_outer_suffix)
        }>
          <!-- Inner prefix (flex item) -->
          <div
            :if={@has_inner_prefix}
            class="flex items-center justify-center text-sm shrink-0 text-zinc-500"
          >
            <span :for={prefix <- @inner_prefix} class={Map.get(prefix, :class, "")}>
              {render_slot(prefix)}
            </span>
          </div>
          
    <!-- The actual input (transparent background) -->
          <input
            type={@type}
            name={@name}
            id={@id}
            value={Form.normalize_value(@type, @value)}
            disabled={@disabled}
            class={input_field_classes()}
            {@rest}
          />
          
    <!-- Inner suffix (flex item) -->
          <div
            :if={@has_inner_suffix}
            class="flex items-center justify-center text-sm shrink-0 text-zinc-500"
          >
            <span :for={suffix <- @inner_suffix} class={Map.get(suffix, :class, "")}>
              {render_slot(suffix)}
            </span>
          </div>
        </div>
        
    <!-- Outer suffix -->
        <div
          :for={suffix <- @outer_suffix}
          :if={@has_outer_suffix}
          class={outer_suffix_classes(@size, @has_errors)}
        >
          {render_slot(suffix)}
        </div>
      </div>
      
    <!-- Error messages -->
      <.error :for={msg <- @errors}>{msg}</.error>
    </div>
    """
  end

  # Label with description and help text
  defp maybe_label(assigns) do
    ~H"""
    <div>
      <label for={@for} class="block text-sm font-medium text-gray-900">
        {@label}
      </label>
      <p :if={@description} class="mt-1 text-sm text-gray-500">
        {@description}
      </p>
      <p :if={@help_text} class="mt-1 text-xs text-gray-400">
        {@help_text}
      </p>
    </div>
    """
  end

  # Input container classes (the main styled container like Flux UI's label)
  defp input_container_classes(size, has_errors, disabled, has_outer_prefix, has_outer_suffix) do
    base = [
      "group relative flex items-center w-full cursor-text",
      "bg-white text-gray-900 border border-gray-200",
      "focus-within:border-blue-500 focus-within:ring-1 focus-within:ring-blue-500",
      "transition-colors duration-200"
    ]

    # Size-specific classes
    size_classes = container_size_classes(size)

    # State classes
    state_classes = [
      has_errors && "border-red-300 focus-within:border-red-500 focus-within:ring-red-500",
      disabled && "bg-gray-50 text-gray-500 pointer-events-none border-gray-200"
    ]

    # Border radius based on outer prefix/suffix
    radius_classes =
      case {has_outer_prefix, has_outer_suffix} do
        {true, true} -> "rounded-none"
        {true, false} -> "rounded-none rounded-r-lg"
        {false, true} -> "rounded-none rounded-l-lg"
        {false, false} -> "rounded-lg"
      end

    [base, size_classes, state_classes, radius_classes]
    |> List.flatten()
    |> Enum.filter(& &1)
  end

  # Container size classes (height and padding)
  defp container_size_classes("sm"), do: ["gap-2 px-2 h-8"]
  defp container_size_classes("md"), do: ["gap-2 px-3 h-10"]
  defp container_size_classes("lg"), do: ["gap-2 px-4 h-12"]

  # Input field classes (transparent background, full width)
  defp input_field_classes do
    [
      "w-full bg-transparent outline-none",
      "placeholder:text-gray-400",
      "sm:text-sm"
    ]
  end

  # Outer prefix classes
  defp outer_prefix_classes("sm", has_errors) do
    [
      "flex items-center px-3 h-8 text-sm whitespace-nowrap",
      "text-gray-700 bg-gray-50 border border-gray-200 border-r-0 rounded-l-lg ",
      has_errors && "border-red-300"
    ]
    |> Enum.filter(& &1)
  end

  defp outer_prefix_classes("md", has_errors) do
    [
      "flex items-center px-4 h-10 text-sm whitespace-nowrap",
      "text-gray-700 bg-gray-50 border border-gray-200 border-r-0 rounded-l-lg ",
      has_errors && "border-red-300"
    ]
    |> Enum.filter(& &1)
  end

  defp outer_prefix_classes("lg", has_errors) do
    [
      "flex items-center px-5 h-12 text-base whitespace-nowrap",
      "text-gray-700 bg-gray-50 border border-gray-200 border-r-0 rounded-l-lg ",
      has_errors && "border-red-300"
    ]
    |> Enum.filter(& &1)
  end

  # Outer suffix classes - following component library pattern
  defp outer_suffix_classes("sm", _has_errors) do
    [
      "flex items-center justify-center text-sm text-gray-500 shrink-0 [&>*]:!h-full [&>*]:!rounded-l-none [&>*]:!"
    ]
  end

  defp outer_suffix_classes("md", _has_errors) do
    [
      "flex items-center justify-center text-sm text-gray-500 shrink-0 [&>*]:!h-full [&>*]:!rounded-l-none [&>*]:!"
    ]
  end

  defp outer_suffix_classes("lg", _has_errors) do
    [
      "flex items-center justify-center text-base text-gray-500 shrink-0 [&>*]:!h-full [&>*]:!rounded-l-none [&>*]:!"
    ]
  end

  # Error display component
  defp error(assigns) do
    ~H"""
    <p class="mt-1 flex gap-2 items-center text-sm text-red-600">
      <.icon name="hero-exclamation-circle" class="size-4" />
      {render_slot(@inner_block)}
    </p>
    """
  end

  # Error translation
  defp translate_error({msg, opts}) do
    config = Application.get_env(:les_components, :error_translator, {& &1, []})

    {error_module, error_function} =
      case config do
        {module, function} -> {module, function}
        module when is_atom(module) -> {module, :translate_error}
      end

    if function_exported?(error_module, error_function, 1) do
      apply(error_module, error_function, [{msg, opts}])
    else
      case opts do
        [] ->
          msg

        opts ->
          Enum.reduce(opts, msg, fn {key, value}, acc ->
            String.replace(acc, "%{#{key}}", fn _ -> to_string(value) end)
          end)
      end
    end
  end

  defp translate_error(msg), do: msg
end
