defmodule LesComponentsWeb.Components.Preview do
  use Phoenix.Component

  import LesComponentsWeb.Components.Tabs

  @doc """
  Compile-time function that creates a map with both source and compiled module.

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
  def compile_component(source, opts \\ []) do
    imports = Keyword.get(opts, :imports, [])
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
        #{source}
        \"\"\"
      end
    end
    """

    # Compile the module
    [{module, _bin}] = Code.compile_string(module_src)

    # Return map with both source and compiled module
    %{
      source: source,
      mod: module
    }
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

  ## Attributes

  - `id`: Unique identifier for the tabs component
  - `example`: Map returned by `compile_component/1` containing source and compiled module
  - All other attributes are passed to the compiled component as assigns
  """
  attr :id, :string, required: true
  attr :example, :map, required: true
  attr :rest, :global

  def preview(assigns) do
    component_assigns =
      assigns
      |> Map.drop([:id, :example, :__given__, :__changed__])
      |> Map.merge(Map.get(assigns, :rest, %{}))

    rendered_component = assigns.example.mod.render(component_assigns)
    assigns = assign(assigns, :rendered_component, rendered_component)

    ~H"""
    <.tabs id={@id <> "-tabs"} default_tab="preview">
      <:tab_list>
        <.tab_trigger tab="preview">Preview</.tab_trigger>
        <.tab_trigger tab="code">Code</.tab_trigger>
      </:tab_list>

      <.tab_content tab="preview">
        <div class="border border-gray-300 rounded-md p-4 min-h-48 bg-white">
          {@rendered_component}
        </div>
      </.tab_content>

      <.tab_content tab="code">
        <div class="border border-gray-300 rounded-md overflow-hidden">
          <div class="bg-gray-50 px-3 py-2 border-b border-gray-200 text-sm text-gray-600">
            HEEx Template Code
          </div>
          <pre class="bg-gray-900 text-gray-100 p-4 overflow-x-auto text-sm"><code phx-no-curly-interpolation><%= @example.source %></code></pre>
        </div>
      </.tab_content>
    </.tabs>
    """
  end
end
