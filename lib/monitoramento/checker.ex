defmodule Monitoramento.Checker do
  use GenServer

  @interval 3_000

  def start_link(site_name) do
    GenServer.start_link(__MODULE__, site_name)
  end

  def init(site_name) do
    schedule_check()
    {:ok, site_name}
  end

  def handle_info(:check, site_name) do
    status =
      try do
        Monitoramento.FakeSite.get_status(site_name)
      catch
        :exit, _ ->
          Process.sleep(200)
          try do
            Monitoramento.FakeSite.get_status(site_name)
          catch
            :exit, _ -> :offline
          end
      end

    old_status = Monitoramento.SiteStore.get_status(site_name)

    if old_status != status do
      MonitoramentoWeb.Endpoint.broadcast("sites:lobby", "status_changed", %{
        name: site_name,
        status: status
      })
    end

    Monitoramento.SiteStore.update_status(site_name, status)
    schedule_check()
    {:noreply, site_name}
  end

  defp schedule_check do
    Process.send_after(self(), :check, @interval)
  end
end
