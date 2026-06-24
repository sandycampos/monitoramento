defmodule MonitoramentoWeb.SiteController do
  use MonitoramentoWeb, :controller

  #essa funcao vai retornar a lista de sites cadastrados
  def index(conn, _params) do
    sites = Monitoramento.SiteStore.list_sites()
    json(conn, sites)
  end


  #essa funcao vai retornar os detalhes de um site especifico
  def show(conn, %{"name" => name}) do
    sites = Monitoramento.SiteStore.list_sites()

    case Enum.find(sites, fn s -> s.name == name end) do
      nil  -> conn |> put_status(404) |> json(%{error: "site não encontrado"})
      site -> json(conn, site)
    end
  end

  def stats(conn, _params) do
    sites = Monitoramento.SiteStore.list_sites()

    total   = length(sites)
    online  = Enum.count(sites, fn s -> s.status == :online end)
    offline = Enum.count(sites, fn s -> s.status == :offline end)
    unknown = Enum.count(sites, fn s -> s.status == :unknown end)

    json(conn, %{total: total, online: online, offline: offline, unknown: unknown})
  end
end
