defmodule Monitoramento.CheckerSupervisor do
  use DynamicSupervisor

  def start_link(_) do
    DynamicSupervisor.start_link(__MODULE__, :ok, name: __MODULE__)
  end

  def init(:ok) do
    DynamicSupervisor.init(
      strategy: :one_for_one,
      max_restarts: 100,    # ← padrão é 3
      max_seconds: 5
    )
  end

  def add_checker(site_name) do
    DynamicSupervisor.start_child(__MODULE__, {Monitoramento.Checker, site_name})
  end
end
