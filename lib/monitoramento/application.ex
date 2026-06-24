defmodule Monitoramento.Application do
  use Application

  @impl true
  def start(_type, _args) do
    children = [
      MonitoramentoWeb.Endpoint,
      {Phoenix.PubSub, name: Monitoramento.PubSub},
      {Registry, keys: :unique, name: Monitoramento.SiteRegistry},
      Monitoramento.SiteStore,
      Monitoramento.FakeSiteSupervisor,
      Monitoramento.CheckerSupervisor,
      {Task, fn -> Monitoramento.Seeder.seed() end}
    ]

    opts = [strategy: :one_for_one, name: Monitoramento.Supervisor]
    Supervisor.start_link(children, opts)
  end

  @impl true
  def config_change(changed, _new, removed) do
    MonitoramentoWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
