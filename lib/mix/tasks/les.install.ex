defmodule Mix.Tasks.Les.Install do
  @shortdoc "Install Les components via Igniter"
  @moduledoc """
  Installs one or multiple Les components from the template-first directory using
  Igniter. Usage examples:

      mix les.install avatar
      mix les.install avatar badge --force
      mix les.install --list

  Pass `--force` to overwrite existing files and `--skip-html-helpers` to avoid
  automatically importing components into your HTML helpers module.
  """

  use Igniter.Mix.Task

  @impl true
  def info(_argv, _source) do
    %Igniter.Mix.Task.Info{
      schema: [
        force: :boolean,
        skip_html_helpers: :boolean,
        list: :boolean
      ],
      defaults: [force: false, skip_html_helpers: false, list: false],
      positional: [components: [rest: true, optional: true]],
      example: "mix les.install avatar"
    }
  end

  @impl true
  def igniter(igniter) do
    options = igniter.args.options
    components = igniter.args.positional[:components] || []

    cond do
      options[:list] ->
        LesComponents.Installer.print_component_list()
        igniter

      components == [] ->
        LesComponents.Installer.print_component_list()
        Igniter.add_notice(igniter, "Provide one or more component names to install.")

      true ->
        LesComponents.Installer.install(igniter, components, options)
    end
  end
end
