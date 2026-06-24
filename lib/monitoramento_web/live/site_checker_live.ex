defmodule MonitoramentoWeb.SiteCheckerLive do
  use MonitoramentoWeb, :live_view

  alias Monitoramento.SiteStore

  @topic "sites:lobby"

  @impl true
  def mount(_params, _session, socket) do
    if connected?(socket) do
      MonitoramentoWeb.Endpoint.subscribe(@topic)
    end

    sites =
      SiteStore.list_sites()
      |> Enum.sort_by(& &1.name)

    {:ok, assign(socket, sites: sites)}
  end

  @impl true
  def handle_info(%{event: "status_changed", payload: %{name: name, status: status}}, socket) do
    sites =
      Enum.map(socket.assigns.sites, fn site ->
        if site.name == name, do: %{site | status: status}, else: site
      end)

    {:noreply, assign(socket, sites: sites)}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div class="max-w-4xl mx-auto p-6 space-y-6">
      <div class="flex items-center justify-between">
        <h1 class="text-2xl font-bold">Monitoramento de Sites</h1>
        <div class="text-sm opacity-60">
          {Enum.count(@sites, &(&1.status == :online))} online ·
          {Enum.count(@sites, &(&1.status == :offline))} offline ·
          {Enum.count(@sites)} no total
        </div>
      </div>

      <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
        <div :for={site <- @sites} class="card bg-base-200 shadow-sm">
          <div class="card-body">
            <div class="flex items-center justify-between gap-2">
              <h2 class="card-title text-base">{site.name}</h2>
              <.status_badge status={site.status} />
            </div>
          </div>
        </div>
      </div>
    </div>
    """
  end

  attr :status, :atom, required: true

  defp status_badge(%{status: :online} = assigns) do
    ~H"""
    <span class="badge badge-success">online</span>
    """
  end

  defp status_badge(%{status: :offline} = assigns) do
    ~H"""
    <span class="badge badge-error">offline</span>
    """
  end

  defp status_badge(assigns) do
    ~H"""
    <span class="badge badge-ghost">desconhecido</span>
    """
  end
end
