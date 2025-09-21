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
  import LesComponentsWeb.Components.Dropdown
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
    <header class="flex items-center justify-between gap-4 border-b border-subtle bg-surface px-4 py-4 sm:px-6 lg:px-8">
      <a href="/" class="flex w-fit items-center gap-2">
        <img src={~p"/images/logo.svg"} width="36" alt="Phoenix" />
        <span class="text-sm font-semibold text-muted">v{Application.spec(:phoenix, :vsn)}</span>
      </a>

      <ul class="flex items-center gap-3">
        <li>
          <a
            href="https://phoenixframework.org/"
            class="inline-flex items-center rounded-full px-3 py-1.5 text-sm font-medium text-muted transition-colors hover:bg-slate-100 hover:text-strong dark:hover:bg-slate-800"
          >
            Website
          </a>
        </li>
        <li>
          <a
            href="https://github.com/phoenixframework/phoenix"
            class="inline-flex items-center rounded-full px-3 py-1.5 text-sm font-medium text-muted transition-colors hover:bg-slate-100 hover:text-strong dark:hover:bg-slate-800"
          >
            GitHub
          </a>
        </li>
        <li class="flex items-center">
          <.theme_toggle />
        </li>
        <li>
          <a
            href="https://hexdocs.pm/phoenix/overview.html"
            class="inline-flex items-center gap-1.5 rounded-full bg-blue-600 px-3 py-1.5 text-sm font-semibold text-white shadow-sm transition-colors hover:bg-blue-500 focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-blue-600 dark:bg-blue-500 dark:text-slate-950 dark:hover:bg-blue-400"
          >
            Get Started <span aria-hidden="true">&rarr;</span>
          </a>
        </li>
      </ul>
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
          %{page: "avatar", label: "Avatar", href: ~p"/docs/components/avatar"},
          %{page: "badge", label: "Badge", href: ~p"/docs/components/badge"},
          %{page: "breadcrumb", label: "Breadcrumb", href: ~p"/docs/components/breadcrumb"},
          %{page: "button", label: "Button", href: ~p"/docs/components/button"},
          %{page: "callout", label: "Callout", href: ~p"/docs/components/callout"},
          %{page: "card", label: "Card", href: ~p"/docs/components/card"},
          %{page: "dropdown", label: "Dropdown", href: ~p"/docs/components/dropdown"},
          %{page: "input", label: "Input", href: ~p"/docs/components/input"},
          %{page: "loading", label: "Loading", href: ~p"/docs/components/loading"},
          %{page: "modal", label: "Modal", href: ~p"/docs/components/modal"},
          %{page: "popover", label: "Popover", href: ~p"/docs/components/popover"},
          %{page: "separator", label: "Separator", href: ~p"/docs/components/separator"},
          %{page: "sheet", label: "Sheet", href: ~p"/docs/components/sheet"},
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
    <div class="min-h-screen bg-slate-50 dark:bg-slate-950">
      <header class="sticky top-0 z-30 border-b border-subtle bg-surface/95 backdrop-blur supports-[backdrop-filter]:bg-surface/80">
        <div class="mx-auto w-full max-w-5xl px-4 py-4 sm:px-6 lg:px-8">
          <div class="flex items-center justify-between gap-4">
            <div class="flex items-center gap-3">
              <a href={~p"/"} class="flex items-center gap-2">
                <img src={~p"/images/logo.svg"} width="32" height="32" alt="LesComponents" />
                <span class="text-sm font-semibold">LesComponents</span>
              </a>

              <div class="ml-2 hidden flex-col lg:flex">
                <span class="text-xs uppercase tracking-wide text-subtle">
                  {@current_section_label}
                </span>
                <span class="text-sm font-medium text-strong">{@current_label}</span>
              </div>
            </div>

            <div class="flex items-center gap-3">
              <.theme_toggle />
            </div>
          </div>
        </div>

        <div class="border-t border-subtle bg-surface">
          <div class="mx-auto flex w-full max-w-5xl flex-wrap items-center gap-2 px-4 py-2 text-sm sm:px-6 lg:px-8">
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
        </div>
      </header>

      <Sheet.sheet
        id={@sheet_id}
        placement="left"
        panel_class="w-full max-w-xs border-r border-subtle bg-surface"
        content_class="px-4 py-4"
      >
        <:header>
          <div class="flex items-center justify-between">
            <div>
              <p class="text-xs uppercase tracking-wide text-subtle">Documentation</p>
              <p class="text-sm font-semibold text-strong">{@current_section_label}</p>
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
            <p class="text-xs uppercase tracking-wide text-subtle">{section.label}</p>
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
        <aside class="hidden lg:block lg:w-72 lg:border-r lg:border-subtle lg:bg-slate-100/70 lg:px-4 lg:py-8 dark:lg:bg-slate-900/50">
          <nav class="space-y-6">
            <div :for={section <- @doc_sections}>
              <p class="text-xs uppercase tracking-wide text-subtle">{section.label}</p>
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
            <div class="mt-8">
              {render_slot(@inner_block)}
            </div>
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
            do: "bg-blue-600 text-white font-medium shadow-sm dark:bg-blue-500 dark:text-slate-950",
            else:
              "text-slate-600 hover:bg-slate-100 hover:text-slate-900 dark:text-slate-300 dark:hover:bg-slate-800 dark:hover:text-slate-100"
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
    <.dropdown
      id="theme-toggle"
      class="items-center"
      content_class="bg-surface border-subtle rounded-2xl shadow-lg"
      content_style="position-area: bottom center; inset-area: bottom center; margin-top: 0.75rem; width: max-content;"
    >
      <:trigger>
        <button
          type="button"
          class="inline-flex h-8 w-8 items-center justify-center rounded-md border border-transparent text-slate-600 transition hover:bg-slate-100 hover:text-slate-900 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-blue-500 focus-visible:ring-offset-2 dark:text-slate-300 dark:hover:bg-slate-800 dark:hover:text-slate-100"
          aria-label="Change theme"
        >
          <.theme_toggle_summary />
        </button>
      </:trigger>

      <div class="w-56 space-y-1">
        <.theme_toggle_option theme="system" icon="hero-computer-desktop-micro" label="System" />
        <.theme_toggle_option theme="light" icon="hero-sun-micro" label="Light" />
        <.theme_toggle_option theme="dark" icon="hero-moon-micro" label="Dark" />
      </div>
    </.dropdown>
    """
  end

  defp theme_toggle_summary(assigns) do
    ~H"""
    <span class="relative inline-flex size-5 items-center justify-center">
      <.icon
        name="hero-computer-desktop-micro"
        class="size-5 text-slate-600 [[data-theme]_&]:hidden dark:text-slate-300"
      />
      <.icon
        name="hero-sun-micro"
        class="hidden size-5 text-amber-500 [[data-theme=light]_&]:block"
      />
      <.icon
        name="hero-moon-micro"
        class="hidden size-5 text-indigo-300 [[data-theme=dark]_&]:block"
      />
      <span class="sr-only [[data-theme]_&]:hidden">System theme</span>
      <span class="sr-only hidden [[data-theme=light]_&]:inline">Light theme</span>
      <span class="sr-only hidden [[data-theme=dark]_&]:inline">Dark theme</span>
    </span>
    """
  end

  attr :theme, :string, required: true
  attr :icon, :string, required: true
  attr :label, :string, required: true

  defp theme_toggle_option(assigns) do
    ~H"""
    <button
      type="button"
      role="menuitem"
      class="flex w-full items-center gap-3 rounded-lg px-3 py-2 text-sm font-medium text-slate-700 transition-colors hover:bg-slate-100 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-blue-500 focus-visible:ring-offset-2 dark:text-slate-200 dark:hover:bg-slate-800"
      phx-click={JS.dispatch("phx:set-theme")}
      data-phx-theme={@theme}
    >
      <span class="flex size-5 items-center justify-center">
        <.icon name={@icon} class="size-5" />
      </span>
      <span class="flex-1 text-left">{@label}</span>
      <span class={[
        "ml-auto hidden items-center text-blue-600 dark:text-blue-400",
        theme_selected_class(@theme)
      ]}>
        <.icon name="hero-check" class="size-4" />
      </span>
    </button>
    """
  end

  defp theme_selected_class("system"), do: ["inline-flex", "[[data-theme]_&]:hidden"]
  defp theme_selected_class("light"), do: ["[[data-theme=light]_&]:inline-flex"]
  defp theme_selected_class("dark"), do: ["[[data-theme=dark]_&]:inline-flex"]
end
