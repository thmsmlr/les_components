defmodule LesComponentsWeb.Components.Preview do
  use Phoenix.Component

  import LesComponentsWeb.Components.Tabs
  import LesComponentsWeb.PrivateComponents.CopyToClipboardButton

  # Helper function to format Elixir code with syntax highlighting
  defp highlight_elixir_code(source) do
    try do
      # Use the EEx lexer for HEEx templates since they contain HTML and EEx syntax
      highlighted = Makeup.highlight(source)
      # Extract content from <pre><code>...</code></pre> wrapper
      case Regex.run(~r/<code>(.*?)<\/code>/s, highlighted) do
        [_, content] -> {:safe, content}
        nil -> source
      end
    rescue
      _ -> source
    end
  end

  @doc """
  Compile-time macro that creates a map with both source and compiled module.

  ## Examples

      @my_example compile_component(\"\"\"
        <div class="p-4 bg-blue-50">
          <h3>Hello, <%= @name %>!</h3>
          <p>Count: <%= @counter %></p>
        </div>
      \"\"\")

  ## Returns

      %{
        source: "<div>...</div>",  # Raw HEEx source string
        mod: CompiledModule       # Compiled Phoenix Component module
      }
  """
  defmacro compile_component(source, opts \\ []) do
    quote do
      imports = Keyword.get(unquote(opts), :imports, [])
      # Generate unique module name
      unique_id = :erlang.unique_integer([:positive, :monotonic])
      mod_name = String.to_atom("Elixir.PreviewComponent#{unique_id}")

      render_imports =
        imports
        |> Enum.map(&"          import #{inspect(&1)}\n")
        |> Enum.join()

      # Indent every line of the source to match the heredoc closing indent
      indented_source =
        unquote(source)
        |> String.split("\n", trim: false)
        |> Enum.map(fn line -> "          " <> line end)
        |> Enum.join("\n")

      # Create module source code with properly-indented heredoc contents
      module_src = """
      defmodule #{mod_name} do
        use Phoenix.Component

        @doc false
        def __phoenix_component_verify__(_module), do: :ok

        def render(assigns) do
      #{render_imports}          ~H\"\"\"
      #{indented_source}
          \"\"\"
        end
      end
      """

      component_file = "preview_component_#{unique_id}.ex"

      # Compile the module and ensure it is loaded for component verification.
      [{module, _bin}] = Code.compile_string(module_src, component_file)
      _ = Code.ensure_loaded(module)

      # Return map with both source and compiled module
      %{
        source: unquote(source),
        mod: module
      }
    end
  end

  @doc """
  A component that renders a pre-compiled HEEx component with source code display.

  This component takes a map created by `compile_component/1` and renders both the
  live component preview and the raw HEEx source code in a tabbed interface.

  Pass state to the compiled example via the `props` map to avoid attribute validation
  warnings and keep the API flexible.

  ## Examples

      # First, compile your component at compile time
      @card_example compile_component(\"\"\"
        <div class="p-4 bg-blue-50">
          <h3>Hello, <%= @name %>!</h3>
          <p>Count: <%= @counter %></p>
        </div>
      \"\"\")

      # Then use it in your template (preferred API)
      <.preview id="my-card" example={@card_example} props={%{counter: @counter, name: "Phoenix"}} />

      # Or let it auto-generate an ID based on source code hash
      <.preview example={@card_example} props={%{counter: @counter, name: "Phoenix"}} />

  ## Attributes

  - `id`: Optional unique identifier for the tabs component. If not provided, auto-generated from source code hash
  - `example`: Map returned by `compile_component/1` containing source and compiled module
  - `props`: Map of arbitrary assigns forwarded to the compiled example (preferred way to pass state)
  - Any global HTML attributes are accepted and applied to the outer preview container
  """
  attr :id, :string, default: nil
  attr :example, :map, required: true
  attr :props, :map, default: %{}
  attr :rest, :global

  def preview(assigns) do
    # Generate ID from source code hash if not provided
    id = assigns.id || generate_id_from_source(assigns.example.source)
    assigns = assign(assigns, :computed_id, id)

    # Only forward the explicit props map to the compiled example.
    component_assigns = Map.get(assigns, :props, %{}) |> Map.new()
    assigns = assign(assigns, :component_assigns, component_assigns)

    ~H"""
    <.tabs id={@computed_id <> "-tabs"} default_tab="preview">
      <:tab_list :let={%{tabs_id: tabs_id}}>
        <.tab_trigger tab="preview" tabs_id={tabs_id}>Preview</.tab_trigger>
        <.tab_trigger tab="code" tabs_id={tabs_id}>Code</.tab_trigger>
      </:tab_list>

      <.tab_content tab="preview" tabs_id={@computed_id <> "-tabs"}>
        <div class="border border-gray-300 rounded-md p-4 min-h-48 bg-white">
          <.render_compiled_example module={@example.mod} props={@component_assigns} />
        </div>
      </.tab_content>

      <.tab_content tab="code" tabs_id={@computed_id <> "-tabs"}>
        <div class="border border-gray-300 rounded-md overflow-hidden relative">
          <.copy_to_clipboard_button
            text={@example.source}
            variant="outline"
            size="xs"
            class="absolute top-2 right-2 z-10"
          />
          <pre class="bg-gray-900 text-gray-100 p-4 overflow-x-auto text-sm highlight"><code>{highlight_elixir_code(@example.source)}</code></pre>
        </div>
      </.tab_content>
    </.tabs>
    """
  end

  # Generate a unique ID based on source code hash
  defp generate_id_from_source(source) do
    hash = :crypto.hash(:md5, source) |> Base.encode16(case: :lower) |> String.slice(0, 8)
    "preview-#{hash}"
  end

  attr :module, :any, required: true
  attr :props, :map, default: %{}
  attr :function, :atom, default: :render

  defp render_compiled_example(assigns) do
    module = assigns.module
    props = Map.new(assigns.props)
    function = assigns.function

    changed_map =
      if changed?(assigns, :props) do
        Enum.reduce(props, %{}, fn {key, _}, acc -> Map.put(acc, key, true) end)
      else
        %{}
      end

    props = Map.put(props, :__changed__, changed_map)

    apply(module, function, [props])
  end
end
