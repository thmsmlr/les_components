defmodule LesComponents.Installer do
  @moduledoc """
  Generic Igniter-powered installer for Les Components templates.

  Components live beside their Phoenix modules under
  `lib/les_components_web/components/<name>/manifest.exs` (with legacy support
  for `priv/igniter/components/<name>/component.exs`). Each manifest describes
  the files to generate and any metadata required for installation. This module
  composes the install steps needed for each component, ensuring installs remain
  idempotent and easy to extend.
  """

  alias Igniter.Libs.Phoenix
  alias Igniter.Project.Module, as: ProjectModule
  alias Rewrite.Source

  @project_root Path.expand("../..", __DIR__)
  @component_roots [
    Path.expand("../../lib/les_components_web/components", __DIR__),
    Path.expand("../../priv/igniter/components", __DIR__)
  ]

  @type manifest :: map()

  @doc "Returns all component manifests discovered under the configured component roots."
  @spec list() :: [manifest()]
  def list do
    component_paths()
    |> Enum.map(&load_manifest!/1)
    |> Enum.sort_by(& &1.name)
  end

  @doc "Installs one or many components onto the host project."
  @spec install(Igniter.t(), [String.t()], Keyword.t()) :: Igniter.t()
  def install(igniter, components, opts \\ []) do
    Enum.reduce(components, {igniter, MapSet.new()}, fn name, {acc, seen} ->
      do_install(acc, normalize_name(name), opts, seen)
    end)
    |> elem(0)
  end

  @doc "Pretty-prints the available components to STDOUT."
  @spec print_component_list() :: :ok
  def print_component_list do
    list()
    |> Enum.each(fn manifest ->
      Mix.shell().info("* #{manifest.name} — #{manifest[:label] || manifest[:description]}")
    end)

    :ok
  end

  defp do_install(igniter, name, opts, seen) do
    if MapSet.member?(seen, name) do
      {igniter, seen}
    else
      case find_manifest(name) do
        {:ok, manifest, component_dir} ->
          {igniter, seen} = install_dependencies(igniter, manifest, opts, seen)
          {install_component(igniter, manifest, component_dir, opts), MapSet.put(seen, name)}

        :error ->
          {Igniter.add_issue(igniter, "Unknown component `#{name}`"), seen}
      end
    end
  end

  defp install_dependencies(igniter, manifest, opts, seen) do
    Enum.reduce(manifest[:dependencies] || [], {igniter, seen}, fn dependency, {acc, visited} ->
      do_install(acc, normalize_name(dependency), opts, visited)
    end)
  end

  defp install_component(igniter, manifest, component_dir, opts) do
    web_module = Phoenix.web_module(igniter)

    component_module =
      manifest.module
      |> module_string()
      |> replace_namespace(module_to_string(web_module))
      |> module_from_string()

    options = %{
      force?: Keyword.get(opts, :force, false),
      skip_html_helpers?: Keyword.get(opts, :skip_html_helpers, false)
    }

    igniter
    |> Igniter.assign(
      component_module: component_module,
      web_module: web_module,
      manifest: manifest,
      component_dir: component_dir,
      install_options: options
    )
    |> copy_files(manifest)
    |> maybe_import_into_html_helpers()
    |> add_success_notice()
  end

  defp copy_files(igniter, manifest) do
    component_dir = igniter.assigns.component_dir
    component_module = igniter.assigns.component_module
    web_module = igniter.assigns.web_module
    options = igniter.assigns.install_options

    Enum.reduce(manifest.files, igniter, fn file, acc ->
      copy_file(acc, manifest, component_dir, file, component_module, web_module, options)
    end)
  end

  defp copy_file(igniter, manifest, component_dir, file, _component_module, web_module, options) do
    source_path =
      case Map.get(file, :source, :component_dir) do
        :component_dir ->
          Path.join(component_dir, file.path)

        :project ->
          Path.join(@project_root, file.path)

        {:project, relative} ->
          Path.join(@project_root, relative)

        {:component_dir, relative} ->
          Path.join(component_dir, relative)

        other when is_binary(other) ->
          Path.expand(other, @project_root)

        other ->
          raise ArgumentError,
                "Unsupported source #{inspect(other)} for component file #{inspect(file.path)}"
      end

    unless File.exists?(source_path) do
      raise "Missing template file #{source_path}"
    end

    contents =
      source_path
      |> File.read!()
      |> apply_namespace_replacements(web_module)

    target_module =
      file
      |> Map.get(:module, manifest.module)
      |> module_string()
      |> replace_namespace(module_to_string(web_module))
      |> module_from_string()

    target_path =
      cond do
        Map.has_key?(file, :module) || file.path =~ ".ex" ->
          ProjectModule.proper_location(igniter, target_module)

        true ->
          adapt_path(file.path, web_module)
      end

    Igniter.mkdir(igniter, Path.dirname(target_path))
    |> Igniter.create_new_file(target_path, contents, on_exists: overwrite_mode(options.force?))
  end

  defp apply_namespace_replacements(contents, web_module) do
    contents
    |> String.replace("LesComponentsWeb", module_to_string(web_module))
  end

  defp adapt_path(path, web_module) do
    web_snake =
      web_module
      |> Module.split()
      |> List.last()
      |> Macro.underscore()

    String.replace(path, "les_components_web", web_snake)
  end

  defp maybe_import_into_html_helpers(igniter) do
    manifest = igniter.assigns.manifest
    options = igniter.assigns.install_options

    cond do
      options.skip_html_helpers? -> igniter
      Map.get(manifest, :skip_html_helpers, false) -> igniter
      true -> add_html_helper_import(igniter)
    end
  end

  defp add_html_helper_import(igniter) do
    web_module = igniter.assigns.web_module
    component_module = igniter.assigns.component_module
    path = ProjectModule.proper_location(igniter, web_module)
    web_module_str = module_to_string(web_module)
    component_module_str = module_to_string(component_module)

    regex = ~r/^(?<indent>\s*)import #{Regex.escape(web_module_str)}\.CoreComponents\s*$/m
    import_line = "import #{component_module_str}"

    Igniter.update_file(igniter, path, fn source ->
      content = Source.get(source, :content)

      cond do
        String.contains?(content, import_line) ->
          source

        Regex.match?(regex, content) ->
          new_content =
            Regex.replace(
              regex,
              content,
              fn match, indent ->
                match <> "\n" <> indent <> import_line
              end,
              global: false
            )

          Igniter.update_source(source, igniter, :content, new_content)

        true ->
          {:warning,
           "Could not locate `import #{web_module_str}.CoreComponents` in #{path}. Add `#{import_line}` manually."}
      end
    end)
  end

  defp add_success_notice(igniter) do
    manifest = igniter.assigns.manifest
    component_module = igniter.assigns.component_module

    Igniter.add_notice(
      igniter,
      "Installed component `#{manifest.name}`. Start using `<.#{manifest.name}>` once `import #{module_to_string(component_module)}` is available."
    )
  end

  defp overwrite_mode(true), do: :overwrite
  defp overwrite_mode(_), do: :error

  defp component_paths do
    @component_roots
    |> Enum.flat_map(fn root ->
      root
      |> Path.join("*")
      |> Path.wildcard()
      |> Enum.filter(&component_dir?/1)
    end)
    |> Enum.uniq()
  end

  defp component_dir?(path) do
    File.dir?(path) && manifest_path(path)
  end

  defp manifest_path(path) do
    cond do
      File.regular?(Path.join(path, "manifest.exs")) -> Path.join(path, "manifest.exs")
      File.regular?(Path.join(path, "component.exs")) -> Path.join(path, "component.exs")
      true -> nil
    end
  end

  defp load_manifest!(component_path) do
    case manifest_path(component_path) do
      nil -> raise "Missing manifest.exs/component.exs in #{component_path}"
      manifest -> manifest |> Code.eval_file() |> elem(0)
    end
  end

  defp find_manifest(name) do
    component_paths()
    |> Enum.find_value(:error, fn path ->
      manifest = load_manifest!(path)

      if normalize_name(manifest.name) == name do
        {:ok, manifest, path}
      end
    end)
  end

  defp module_to_string(module) when is_atom(module) do
    module |> Module.split() |> Enum.join(".")
  end

  defp module_string(module) when is_atom(module), do: module_to_string(module)
  defp module_string(module) when is_binary(module), do: module

  defp replace_namespace(component_module, new_namespace) do
    String.replace(component_module, "LesComponentsWeb", new_namespace)
  end

  defp module_from_string(module) when is_binary(module) do
    module
    |> String.split(".")
    |> Module.concat()
  end

  defp module_from_string(module) when is_atom(module), do: module

  defp normalize_name(name) when is_atom(name), do: name |> Atom.to_string() |> String.downcase()
  defp normalize_name(name) when is_binary(name), do: String.downcase(name)
end
