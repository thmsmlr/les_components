# Igniter Integration Proposal for Les Components (Revised)

## Executive Summary

This proposal outlines how to integrate Igniter, a code generation and project patching framework, into Les Components to enable individual component installation. The revised approach uses a **single parameterized Mix task** that dynamically fetches component implementations from GitHub, providing a resilient and maintainable solution for selective component installation.

## What is Igniter?

Igniter is a code generation and project patching framework for Elixir that enables:
- **Semantic code modification** using AST manipulation instead of text operations
- **Composable generators** that can be combined and customized
- **Smart dependency management** with automatic `mix.exs` updates
- **Project patching** rather than simple file generation

Key advantages:
- No regular expressions or string manipulation
- Uses Sourceror for AST-based code modification
- Composable and reusable generators
- Handles complex project modifications safely

## Current Project Analysis

Les Components currently has:
- **18 individual components** in `lib/les_components_web/components/`
- **Component documentation** in `lib/les_components_web/live/docs/components/`
- **Igniter already added** as a dev dependency (`{:igniter, "~> 0.6", only: [:dev, :test]}`)
- **Req HTTP client available** for GitHub content fetching (`{:req, "~> 0.5"}`)
- **Consistent component structure** following Phoenix Component patterns
- **Shadcn/ui design system** implementation

### Component Structure
Each component follows this pattern:
- Single module (e.g., `LesComponentsWeb.Components.Button`)
- Uses `Phoenix.Component`
- Imports from `LesComponentsWeb.CoreComponents` for icons
- Comprehensive documentation with examples
- Tailwind CSS classes for styling

## Revised Integration Strategy

### 1. Single Parameterized Mix Task

Create **one flexible Mix task** that accepts component names as arguments:

```elixir
# lib/mix/tasks/les_components.install.ex
defmodule Mix.Tasks.LesComponents.Install do
  use Igniter.Mix.Task

  @moduledoc """
  Installs Les Components dynamically from GitHub.

  ## Usage
      # Install core setup
      mix les_components.install

      # Install specific components
      mix les_components.install button
      mix les_components.install button dialog card

      # Install all components
      mix les_components.install --all
  """

  def igniter(igniter) do
    case igniter.args.argv do
      [] -> install_core_setup(igniter)
      ["--all"] -> install_all_components(igniter)
      components -> install_components(igniter, components)
    end
  end
end
```

### 2. Dynamic GitHub Content Fetching

Fetch component implementations directly from the GitHub repository:

```elixir
defp fetch_component_from_github(component_name) do
  base_url = "https://raw.githubusercontent.com/your-username/les_components/main"
  component_url = "#{base_url}/lib/les_components_web/components/#{component_name}.ex"
  
  case Req.get(component_url) do
    {:ok, %{status: 200, body: content}} -> {:ok, content}
    {:ok, %{status: 404}} -> {:error, :component_not_found}
    {:error, reason} -> {:error, reason}
  end
end
```

### 3. Resilient Component Installation

The task will be future-proof and self-updating:

```elixir
defp install_components(igniter, component_names) do
  Enum.reduce(component_names, igniter, fn component_name, acc ->
    case fetch_and_install_component(acc, component_name) do
      {:ok, updated_igniter} -> updated_igniter
      {:error, reason} -> 
        IO.warn("Failed to install #{component_name}: #{inspect(reason)}")
        acc
    end
  end)
end

defp fetch_and_install_component(igniter, component_name) do
  with {:ok, content} <- fetch_component_from_github(component_name),
       {:ok, docs_content} <- fetch_component_docs_from_github(component_name) do
    
    igniter
    |> ensure_dependencies()
    |> create_component_file(component_name, content)
    |> create_documentation_file(component_name, docs_content)
    |> update_core_imports()
  end
end
```

### 4. Installation Commands

Users can install components with a single, flexible command:

```bash
# Install core setup only
mix les_components.install

# Install specific components
mix les_components.install button
mix les_components.install button dialog dropdown

# Install all available components
mix les_components.install --all

# List available components
mix les_components.install --list
```

## Implementation Plan

### Phase 1: Core Task Infrastructure
1. **Create single parameterized task** (`mix les_components.install`)
   - Parse command line arguments from `igniter.args.argv`
   - Handle different installation modes (core, individual, all)
   - Set up error handling and user feedback

### Phase 2: Dynamic Content Fetching
2. **Implement GitHub integration**
   - Use Req HTTP client to fetch raw component files
   - Fetch both component modules and documentation
   - Handle network errors and missing files gracefully
   - Cache fetched content for offline scenarios

### Phase 3: Intelligent Installation
3. **Smart component installation**
   - Parse fetched component content for dependencies
   - Automatically resolve and install required components
   - Update project configuration dynamically
   - Generate appropriate import statements

### Phase 4: Advanced Features
4. **Enhanced functionality**
   - Component listing and discovery
   - Version checking and updates
   - Dependency graph visualization
   - Installation rollback capabilities

## Technical Implementation Details

### Single Task Structure

```elixir
defmodule Mix.Tasks.LesComponents.Install do
  use Igniter.Mix.Task

  # GitHub configuration
  @github_repo "your-username/les_components"
  @github_branch "main"
  @base_url "https://raw.githubusercontent.com/#{@github_repo}/#{@github_branch}"
  
  @available_components [
    "accordion", "callout", "avatar", "badge", "breadcrumb", "button", 
    "card", "dialog", "dropdown", "input", "loading", "popover", 
    "separator", "tabs", "tooltip", "copy_to_clipboard_button"
  ]

  def igniter(igniter) do
    case parse_arguments(igniter.args.argv) do
      {:install_core} -> install_core_setup(igniter)
      {:install_components, components} -> install_components(igniter, components)
      {:install_all} -> install_components(igniter, @available_components)
      {:list} -> list_components() && igniter
      {:error, message} -> 
        IO.puts(:stderr, message)
        igniter
    end
  end

  defp parse_arguments([]), do: {:install_core}
  defp parse_arguments(["--all"]), do: {:install_all}
  defp parse_arguments(["--list"]), do: {:list}
  defp parse_arguments(components) when is_list(components) do
    invalid_components = components -- @available_components
    if Enum.empty?(invalid_components) do
      {:install_components, components}
    else
      {:error, "Unknown components: #{Enum.join(invalid_components, ", ")}"}
    end
  end
end
```

### Dynamic Content Fetching

```elixir
defp fetch_component_content(component_name) do
  urls = %{
    component: "#{@base_url}/lib/les_components_web/components/#{component_name}.ex",
    docs: "#{@base_url}/lib/les_components_web/live/docs/components/#{component_name}_live.ex"
  }
  
  results = 
    urls
    |> Enum.map(fn {type, url} -> 
      Task.async(fn -> {type, fetch_url(url)} end)
    end)
    |> Task.await_many()
    |> Map.new()
  
  case results do
    %{component: {:ok, component_content}, docs: {:ok, docs_content}} ->
      {:ok, component_content, docs_content}
    %{component: {:ok, component_content}, docs: {:error, _}} ->
      {:ok, component_content, nil}
    %{component: {:error, reason}} ->
      {:error, reason}
  end
end

defp fetch_url(url) do
  case Req.get(url) do
    {:ok, %{status: 200, body: content}} -> {:ok, content}
    {:ok, %{status: 404}} -> {:error, :not_found}
    {:error, reason} -> {:error, reason}
  end
end
```

### Resilient Component Management

```elixir
defp install_component(igniter, component_name, content, docs_content \\ nil) do
  igniter
  |> ensure_component_dependencies(content)
  |> create_component_file(component_name, content)
  |> create_docs_file(component_name, docs_content)
  |> update_imports()
  |> add_to_component_index(component_name)
end

defp ensure_component_dependencies(igniter, content) do
  # Parse AST to find imports and dependencies
  required_deps = extract_dependencies_from_content(content)
  
  Enum.reduce(required_deps, igniter, fn dep, acc ->
    case dep do
      {:heroicons, _} -> Igniter.Project.Deps.add_dep(acc, heroicons_dependency())
      {:core_components, _} -> ensure_core_components(acc)
      _ -> acc
    end
  end)
end
```

## Benefits

### For End Users
- **Single command interface**: One simple task handles all installation scenarios
- **Always up-to-date**: Components fetched directly from GitHub main branch
- **Selective installation**: Only install needed components
- **Automatic dependency resolution**: Required dependencies installed automatically
- **Resilient to changes**: No need to update installer when components change
- **Offline capability**: Can cache components for offline installation

### For Library Maintainers
- **Zero maintenance overhead**: Installer automatically reflects repository changes
- **No code duplication**: Component definitions exist only in repository
- **Easy component additions**: New components automatically available
- **Version flexibility**: Can target different branches/tags for different versions
- **Simplified distribution**: Only need to maintain the installer task

### Technical Advantages
- **Future-proof**: Changes to components don't require installer updates
- **Dynamic discovery**: Can fetch component lists from repository metadata
- **Network resilience**: Graceful handling of network failures
- **Caching support**: Can implement intelligent caching strategies
- **Version pinning**: Can target specific commits or releases

## Migration Path

1. **Implement single installer**: Create the parameterized Mix task
2. **Add GitHub integration**: Implement dynamic content fetching
3. **Test with subset**: Validate approach with core components
4. **Gradual rollout**: Add support for all 18 components
5. **Documentation update**: Document the new installation method
6. **Community feedback**: Gather user experience feedback

## Advanced Features (Future Enhancements)

### Caching and Offline Support
```elixir
defp get_component_with_cache(component_name) do
  cache_path = Path.join([System.tmp_dir!(), "les_components", "#{component_name}.ex"])
  
  case File.read(cache_path) do
    {:ok, cached_content} -> {:ok, cached_content}
    {:error, _} -> 
      case fetch_component_from_github(component_name) do
        {:ok, content} -> 
          File.mkdir_p!(Path.dirname(cache_path))
          File.write!(cache_path, content)
          {:ok, content}
        error -> error
      end
  end
end
```

### Version and Branch Support
```bash
# Install from specific branch
mix les_components.install button --branch develop

# Install from specific release
mix les_components.install button --version v1.2.0

# Install from specific commit
mix les_components.install button --commit abc123
```

### Component Discovery
```elixir
defp discover_available_components do
  case fetch_repository_structure() do
    {:ok, files} ->
      files
      |> Enum.filter(&String.ends_with?(&1, ".ex"))
      |> Enum.map(&Path.basename(&1, ".ex"))
    {:error, _} ->
      @fallback_components
  end
end
```

## Success Metrics

- **Installation reliability**: >99% success rate for component installation
- **Network resilience**: Graceful degradation when GitHub is unavailable  
- **Maintenance effort**: Near-zero maintenance required for installer updates
- **User experience**: Single command installs working component with docs
- **Community adoption**: Increased usage due to simplified installation

## Implementation Checklist

### Phase 1: Core Infrastructure ✓
- [x] Research Igniter argument handling (`igniter.args.argv`)
- [x] Research Req HTTP client for GitHub integration
- [x] Design single task architecture
- [x] Plan argument parsing strategy

### Phase 2: MVP Implementation
- [ ] Create basic Mix task structure
- [ ] Implement GitHub content fetching
- [ ] Add argument parsing and validation
- [ ] Create component installation logic
- [ ] Test with Button component

### Phase 3: Production Features
- [ ] Add error handling and user feedback
- [ ] Implement caching mechanism
- [ ] Add component discovery
- [ ] Create comprehensive tests
- [ ] Add documentation generation

### Phase 4: Advanced Features
- [ ] Version and branch support
- [ ] Component dependency analysis
- [ ] Offline installation support
- [ ] Installation rollback capabilities

## Next Steps

1. **Create MVP implementation** with single task and GitHub fetching
2. **Test with Button component** in clean Phoenix project  
3. **Validate approach** with core components (button, dialog, card)
4. **Add error handling** and user experience improvements
5. **Implement caching** for offline scenarios
6. **Full component support** for all 18 components
7. **Documentation and examples**
8. **Community testing** and feedback collection

## Conclusion

The revised approach using a **single parameterized Mix task with dynamic GitHub content fetching** provides significant advantages:

1. **Maintainability**: Zero maintenance overhead for component updates
2. **Flexibility**: Single interface handles all installation scenarios  
3. **Resilience**: Always fetches latest component implementations
4. **Simplicity**: One command, multiple capabilities
5. **Future-proof**: Automatically adapts to repository changes

This approach positions Les Components as a cutting-edge component library that leverages modern tooling (Igniter + dynamic content fetching) to provide an exceptional developer experience while minimizing maintenance burden.