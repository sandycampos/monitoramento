defmodule MonitoramentoWeb.Router do
  use MonitoramentoWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {MonitoramentoWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", MonitoramentoWeb do
      pipe_through :browser

      live "/", SiteCheckerLive
  end

  scope "/api", MonitoramentoWeb do
    pipe_through :api

    get "/sites",       SiteController, :index
    get "/sites/:name", SiteController, :show
    get "/stats",       SiteController, :stats
  end

  if Application.compile_env(:monitoramento, :dev_routes) do
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: MonitoramentoWeb.Telemetry
    end
  end
end