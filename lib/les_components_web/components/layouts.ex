defmodule LesComponentsWeb.Layouts do
  @moduledoc """
  This module holds layouts and related functionality
  used by your application.
  """
  use LesComponentsWeb, :html

  # Embed all files in layouts/* within this module.
  # The default root.html.heex file contains the HTML
  # skeleton of your application, namely HTML headers
  # and other static content.
  embed_templates "layouts/*"
  import LesComponentsWeb.Components.Breadcrumb
  alias LesComponentsWeb.Components.Sheet

  @doc """
  Renders your app layout.

  This function is typically invoked from every template,
  and it often contains your application menu, sidebar,
  or similar.

  ## Examples

      <Layouts.app flash={@flash}>
        <h1>Content</h1>
      </Layouts.app>

  """
  attr :flash, :map, required: true, doc: "the map of flash messages"

  attr :current_scope, :map,
    default: nil,
    doc: "the current [scope](https://hexdocs.pm/phoenix/scopes.html)"

  slot :inner_block, required: true

  def app(assigns) do
    ~H"""
    <header class="navbar px-4 sm:px-6 lg:px-8">
      <div class="flex-1">
        <a href="/" class="flex-1 flex w-fit items-center gap-2">
          <img src={~p"/images/logo.svg"} width="36" />
          <span class="text-sm font-semibold">v{Application.spec(:phoenix, :vsn)}</span>
        </a>
      </div>
      <div class="flex-none">
        <ul class="flex flex-column px-1 space-x-4 items-center">
          <li>
            <a href="https://phoenixframework.org/" class="btn btn-ghost">Website</a>
          </li>
          <li>
            <a href="https://github.com/phoenixframework/phoenix" class="btn btn-ghost">GitHub</a>
          </li>
          <li>
            <.theme_toggle />
          </li>
          <li>
            <a href="https://hexdocs.pm/phoenix/overview.html" class="btn btn-primary">
              Get Started <span aria-hidden="true">&rarr;</span>
            </a>
          </li>
        </ul>
      </div>
    </header>

    <main class="px-4 py-20 sm:px-6 lg:px-8">
      <div class="mx-auto max-w-2xl space-y-4">
        {render_slot(@inner_block)}
      </div>
    </main>

    <.flash_group flash={@flash} />
    """
  end

  @doc """
  Renders the documentation layout with sidebar navigation.

  This layout includes a sidebar with links to all component documentation pages
  and highlights the current page.

  ## Examples

      <Layouts.documentation flash={@flash} current_page="button">
        <h1>Content</h1>
      </Layouts.documentation>

  """
  attr :flash, :map, required: true, doc: "the map of flash messages"
  attr :current_page, :string, required: true, doc: "the current documentation page identifier"

  attr :current_scope, :map,
    default: nil,
    doc: "the current [scope](https://hexdocs.pm/phoenix/scopes.html)"

  slot :inner_block, required: true

  def documentation(assigns) do
    doc_sections = [
      %{
        id: :layouts,
        label: "Layouts",
        pages: [
          %{page: "sidebar", label: "Sidebar", href: ~p"/docs/layouts/sidebar"}
        ]
      },
      %{
        id: :components,
        label: "Components",
        pages: [
          %{page: "accordion", label: "Accordion", href: ~p"/docs/components/accordion"},
          %{page: "callout", label: "Callout", href: ~p"/docs/components/callout"},
          %{page: "avatar", label: "Avatar", href: ~p"/docs/components/avatar"},
          %{page: "badge", label: "Badge", href: ~p"/docs/components/badge"},
          %{page: "breadcrumb", label: "Breadcrumb", href: ~p"/docs/components/breadcrumb"},
          %{page: "button", label: "Button", href: ~p"/docs/components/button"},
          %{page: "card", label: "Card", href: ~p"/docs/components/card"},
          %{page: "modal", label: "Modal", href: ~p"/docs/components/modal"},
          %{page: "dropdown", label: "Dropdown", href: ~p"/docs/components/dropdown"},
          %{page: "input", label: "Input", href: ~p"/docs/components/input"},
          %{page: "loading", label: "Loading", href: ~p"/docs/components/loading"},
          %{page: "popover", label: "Popover", href: ~p"/docs/components/popover"},
          %{page: "sheet", label: "Sheet", href: ~p"/docs/components/sheet"},
          %{page: "separator", label: "Separator", href: ~p"/docs/components/separator"},
          %{page: "tabs", label: "Tabs", href: ~p"/docs/components/tabs"},
          %{page: "tooltip", label: "Tooltip", href: ~p"/docs/components/tooltip"}
        ]
      }
    ]

    current_section =
      Enum.find(doc_sections, fn section ->
        Enum.any?(section.pages, &(&1.page == assigns.current_page))
      end)

    current_doc_page =
      case current_section do
        %{pages: pages} -> Enum.find(pages, &(&1.page == assigns.current_page))
        _ -> nil
      end

    fallback_label =
      assigns.current_page
      |> to_string()
      |> String.replace("-", " ")
      |> Phoenix.Naming.humanize()

    current_label =
      case current_doc_page do
        %{label: label} -> label
        _ -> fallback_label
      end

    current_section_label =
      case current_section do
        %{label: label} -> label
        _ -> "Documentation"
      end

    sheet_id = "docs-nav-sheet"

    assigns =
      assign(assigns,
        doc_sections: doc_sections,
        current_doc_page: current_doc_page,
        current_label: current_label,
        current_section_label: current_section_label,
        sheet_id: sheet_id
      )

    ~H"""
    <div class="min-h-screen bg-base-100">
      <header class="sticky top-0 z-30 border-b border-base-300 bg-base-100 px-4 py-4 sm:px-6 lg:px-8">
        <div class="flex items-center justify-between gap-4">
          <div class="flex items-center gap-3">
            <.button
              variant="ghost"
              size="sm"
              square
              icon="hero-bars-3"
              class="lg:hidden"
              phx-click={Sheet.open_sheet(@sheet_id, :left)}
              aria-label="Open documentation navigation"
            />

            <a href={~p"/"} class="flex items-center gap-2">
              <img src={~p"/images/logo.svg"} width="32" height="32" alt="LesComponents" />
              <span class="text-sm font-semibold">LesComponents</span>
            </a>

            <div class="ml-2 hidden flex-col lg:flex">
              <span class="text-xs uppercase tracking-wide text-base-content/60">
                {@current_section_label}
              </span>
              <span class="text-sm font-medium text-base-content">{@current_label}</span>
            </div>
          </div>

          <div class="flex items-center gap-3">
            <.theme_toggle />
          </div>
        </div>
      </header>

      <Sheet.sheet
        id={@sheet_id}
        placement="left"
        panel_class="w-full max-w-xs border-r border-base-300"
        content_class="px-4 py-4"
      >
        <:header>
          <div class="flex items-center justify-between">
            <div>
              <p class="text-xs uppercase tracking-wide text-base-content/60">Documentation</p>
              <p class="text-sm font-semibold text-base-content">{@current_section_label}</p>
            </div>
            <.button
              variant="ghost"
              size="sm"
              square
              icon="hero-x-mark"
              phx-click={Sheet.close_sheet(@sheet_id, :left)}
              aria-label="Close navigation"
            />
          </div>
        </:header>

        <nav class="mt-6 space-y-6">
          <div :for={section <- @doc_sections}>
            <p class="text-xs uppercase tracking-wide text-base-content/50">{section.label}</p>
            <ul class="mt-3 space-y-1">
              <.doc_nav_item
                :for={page <- section.pages}
                current_page={@current_page}
                page={page.page}
                href={page.href}
                class="text-sm"
              >
                {page.label}
              </.doc_nav_item>
            </ul>
          </div>
        </nav>
      </Sheet.sheet>

      <div class="lg:flex">
        <aside class="hidden lg:block lg:w-72 lg:border-r lg:border-base-300 lg:bg-base-200/60 lg:px-4 lg:py-8">
          <nav class="space-y-6">
            <div :for={section <- @doc_sections}>
              <p class="text-xs uppercase tracking-wide text-base-content/50">{section.label}</p>
              <ul class="mt-3 space-y-1">
                <.doc_nav_item
                  :for={page <- section.pages}
                  current_page={@current_page}
                  page={page.page}
                  href={page.href}
                  class="text-sm"
                >
                  {page.label}
                </.doc_nav_item>
              </ul>
            </div>
          </nav>
        </aside>

        <main class="flex-1">
          <div class="mx-auto w-full max-w-5xl px-4 py-10 sm:px-6 lg:px-10 lg:py-12">
            <div class="mb-8 flex flex-wrap items-center justify-between gap-4">
              <div class="flex items-center gap-2 text-sm">
                <.button
                  variant="ghost"
                  size="sm"
                  square
                  icon="hero-bars-3"
                  class="lg:hidden shrink-0"
                  phx-click={Sheet.open_sheet(@sheet_id, :left)}
                  aria-label="Open documentation navigation"
                />

                <.breadcrumb variant="minimal" class="flex-none !w-auto">
                  <.breadcrumb_item>{@current_section_label}</.breadcrumb_item>
                  <.breadcrumb_separator type="chevron" />
                  <.breadcrumb_item>{@current_label}</.breadcrumb_item>
                </.breadcrumb>
              </div>

              <div class="hidden lg:block">
                <.theme_toggle />
              </div>
            </div>

            {render_slot(@inner_block)}
          </div>
        </main>
      </div>

      <.flash_group flash={@flash} />
    </div>
    """
  end

  # Private helper for the documentation sidebar
  attr :current_page, :string, required: true
  attr :page, :string, required: true
  attr :href, :string, required: true
  attr :class, :any, default: []
  slot :inner_block, required: true

  defp doc_nav_item(assigns) do
    ~H"""
    <li>
      <.link
        href={@href}
        class={[
          "block px-3 py-2 rounded-md text-sm transition-colors",
          @class,
          if(@current_page == @page,
            do: "bg-primary text-primary-content font-medium",
            else: "text-base-content/80 hover:bg-base-300 hover:text-base-content"
          )
        ]}
      >
        {render_slot(@inner_block)}
      </.link>
    </li>
    """
  end

  @doc """
  Shows the flash group with standard titles and content.

  ## Examples

      <.flash_group flash={@flash} />
  """
  attr :flash, :map, required: true, doc: "the map of flash messages"
  attr :id, :string, default: "flash-group", doc: "the optional id of flash container"

  def flash_group(assigns) do
    ~H"""
    <div id={@id} aria-live="polite">
      <.flash kind={:info} flash={@flash} />
      <.flash kind={:error} flash={@flash} />

      <.flash
        id="client-error"
        kind={:error}
        title={gettext("We can't find the internet")}
        phx-disconnected={show(".phx-client-error #client-error") |> JS.remove_attribute("hidden")}
        phx-connected={hide("#client-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        {gettext("Attempting to reconnect")}
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>

      <.flash
        id="server-error"
        kind={:error}
        title={gettext("Something went wrong!")}
        phx-disconnected={show(".phx-server-error #server-error") |> JS.remove_attribute("hidden")}
        phx-connected={hide("#server-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        {gettext("Attempting to reconnect")}
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>
    </div>
    """
  end

  @doc """
  Provides dark vs light theme toggle based on themes defined in app.css.

  See <head> in root.html.heex which applies the theme before page load.
  """
  def theme_toggle(assigns) do
    ~H"""
    <div class="card relative flex flex-row items-center border-2 border-base-300 bg-base-300 rounded-full">
      <div class="absolute w-1/3 h-full rounded-full border-1 border-base-200 bg-base-100 brightness-200 left-0 [[data-theme=light]_&]:left-1/3 [[data-theme=dark]_&]:left-2/3 transition-[left]" />

      <button
        class="flex p-2 cursor-pointer w-1/3"
        phx-click={JS.dispatch("phx:set-theme")}
        data-phx-theme="system"
      >
        <.icon name="hero-computer-desktop-micro" class="size-4 opacity-75 hover:opacity-100" />
      </button>

      <button
        class="flex p-2 cursor-pointer w-1/3"
        phx-click={JS.dispatch("phx:set-theme")}
        data-phx-theme="light"
      >
        <.icon name="hero-sun-micro" class="size-4 opacity-75 hover:opacity-100" />
      </button>

      <button
        class="flex p-2 cursor-pointer w-1/3"
        phx-click={JS.dispatch("phx:set-theme")}
        data-phx-theme="dark"
      >
        <.icon name="hero-moon-micro" class="size-4 opacity-75 hover:opacity-100" />
      </button>
    </div>
    """
  end
end
