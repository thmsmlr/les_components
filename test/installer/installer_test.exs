defmodule LesComponents.InstallerTest do
  use ExUnit.Case, async: false

  alias Igniter.Libs.Phoenix
  alias Igniter.Project.Module, as: ProjectModule
  alias Igniter.Test, as: IgniterTest

  @manifests LesComponents.Installer.list()

  test "manifests are available" do
    assert @manifests != [], "expected at least one component manifest to be available"
  end

  for manifest <- @manifests do
    describe "install #{manifest.name}" do
      test "writes component files" do
        app_name = :installer_test
        base = IgniterTest.phx_test_project(app_name: app_name)
        base_paths = Map.keys(base.rewrite.sources)

        {:ok, igniter, meta} =
          base
          |> LesComponents.Installer.install([unquote(manifest.name)], force: true)
          |> IgniterTest.apply_igniter()

        assert meta.warnings == [],
               "installer emitted unexpected warnings for #{unquote(manifest.name)}"

        expected_paths =
          unquote(Macro.escape(manifest.files))
          |> Enum.map(&expected_target_path(&1, igniter, unquote(Macro.escape(manifest))))

        Enum.each(expected_paths, fn expected_path ->
          assert Map.has_key?(igniter.rewrite.sources, expected_path),
                 "expected #{unquote(manifest.name)} install to materialize #{expected_path}"

          refute expected_path in base_paths,
                 "expected #{unquote(manifest.name)} install to create new file #{expected_path}, but it already existed"
        end)
      end
    end
  end

  defp expected_target_path(file, igniter, manifest) do
    web_module = Phoenix.web_module(igniter)

    target_module =
      file
      |> Map.get(:module, manifest.module)
      |> module_string()
      |> replace_namespace(web_module)
      |> module_from_string()

    if Map.has_key?(file, :module) || String.ends_with?(file.path, ".ex") do
      ProjectModule.proper_location(igniter, target_module)
    else
      adapt_path(file.path, web_module)
    end
  end

  defp module_string(module) when is_atom(module), do: module |> Module.split() |> Enum.join(".")
  defp module_string(module) when is_binary(module), do: module

  defp replace_namespace(component_module, web_module) do
    String.replace(component_module, "LesComponentsWeb", module_to_string(web_module))
  end

  defp module_to_string(module) when is_atom(module),
    do: module |> Module.split() |> Enum.join(".")

  defp module_to_string(module) when is_binary(module), do: module

  defp module_from_string(module) when is_binary(module) do
    module
    |> String.split(".")
    |> Module.concat()
  end

  defp module_from_string(module) when is_atom(module), do: module

  defp adapt_path(path, web_module) do
    web_snake =
      web_module
      |> Module.split()
      |> List.last()
      |> Macro.underscore()

    String.replace(path, "les_components_web", web_snake)
  end
end
