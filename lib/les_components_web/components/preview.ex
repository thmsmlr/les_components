defmodule LesComponentsWeb.Components.Preview do
  use Phoenix.Component

  import LesComponentsWeb.Components.Tabs
  import LesComponentsWeb.Components.CopyToClipboardButton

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

      # Create import statements
      import_statements =
        imports
        |> Enum.map(&"import #{inspect(&1)}")
        |> Enum.join("\n  ")

      # Create module source code
      module_src = """
      defmodule #{mod_name} do
        use Phoenix.Component
        #{import_statements}

        def render(assigns) do
          ~H\"\"\"
          #{unquote(source)}
          \"\"\"
        end
      end
      """

      # Compile the module
      [{module, _bin}] = Code.compile_string(module_src)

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

  ## Examples

      # First, compile your component at compile time
      @card_example compile_component(\"\"\"
        <div class="p-4 bg-blue-50">
          <h3>Hello, <%= @name %>!</h3>
          <p>Count: <%= @counter %></p>
        </div>
      \"\"\")

      # Then use it in your template
      <.preview id="my-card" example={@card_example} counter={@counter} name="Phoenix" />

      # Or let it auto-generate an ID based on source code hash
      <.preview example={@card_example} counter={@counter} name="Phoenix" />

  ## Attributes

  - `id`: Optional unique identifier for the tabs component. If not provided, will be auto-generated from source code hash
  - `example`: Map returned by `compile_component/1` containing source and compiled module
  - All other attributes are passed to the compiled component as assigns
  """
  attr :id, :string, default: nil
  attr :example, :map, required: true
  attr :rest, :global

  def preview(assigns) do
    # Generate ID from source code hash if not provided
    id = assigns.id || generate_id_from_source(assigns.example.source)
    assigns = assign(assigns, :computed_id, id)

    component_assigns =
      assigns
      |> Map.drop([:id, :example, :computed_id, :__given__, :__changed__])
      |> Map.merge(Map.get(assigns, :rest, %{}))

    rendered_component = assigns.example.mod.render(component_assigns)
    assigns = assign(assigns, :rendered_component, rendered_component)

    ~H"""
    <.tabs id={@computed_id <> "-tabs"} default_tab="preview">
      <:tab_list :let={%{tabs_id: tabs_id}}>
        <.tab_trigger tab="preview" tabs_id={tabs_id}>Preview</.tab_trigger>
        <.tab_trigger tab="code" tabs_id={tabs_id}>Code</.tab_trigger>
      </:tab_list>

      <.tab_content tab="preview" tabs_id={@computed_id <> "-tabs"}>
        <div class="border border-gray-300 rounded-md p-4 min-h-48 bg-white">
          {@rendered_component}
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
end
