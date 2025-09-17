defmodule LesComponentsWeb.Router do
  use LesComponentsWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {LesComponentsWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", LesComponentsWeb do
    pipe_through :browser

    live "/", HomeLive
    live "/docs/components/accordion", Docs.Components.AccordionLive
    live "/docs/components/alert", Docs.Components.AlertLive
    live "/docs/components/avatar", Docs.Components.AvatarLive
    live "/docs/components/badge", Docs.Components.BadgeLive
    live "/docs/components/breadcrumb", Docs.Components.BreadcrumbLive
    live "/docs/components/button", Docs.Components.ButtonLive
    live "/docs/components/card", Docs.Components.CardLive
    live "/docs/components/copy-to-clipboard-button", Docs.Components.CopyToClipboardButtonLive
    live "/docs/components/dialog", Docs.Components.DialogLive
    live "/docs/components/dropdown", Docs.Components.DropdownLive
    live "/docs/components/sheet", Docs.Components.SheetLive
    live "/docs/components/loading", Docs.Components.LoadingLive
    live "/docs/components/input", Docs.Components.InputLive
    live "/docs/components/popover", Docs.Components.PopoverLive
    live "/docs/components/separator", Docs.Components.SeparatorLive
    live "/docs/components/tabs", Docs.Components.TabsLive
    live "/docs/components/tooltip", Docs.Components.TooltipLive
  end

  # Other scopes may use custom stacks.
  # scope "/api", LesComponentsWeb do
  #   pipe_through :api
  # end

  # Enable LiveDashboard and Swoosh mailbox preview in development
  if Application.compile_env(:les_components, :dev_routes) do
    # If you want to use the LiveDashboard in production, you should put
    # it behind authentication and allow only admins to access it.
    # If your application does not have an admins-only section yet,
    # you can use Plug.BasicAuth to set up some basic authentication
    # as long as you are also using SSL (which you should anyway).
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: LesComponentsWeb.Telemetry
      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end
end
