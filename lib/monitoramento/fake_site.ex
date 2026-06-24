defmodule Monitoramento.FakeSite do
  use GenServer

  @crash_chance 0.05
  @interval 2_000  # verifica a cada 2s

  def start_link(name) do
    GenServer.start_link(__MODULE__, name, name: via(name))
  end

  def get_status(name) do
    GenServer.call(via(name), :get_status)
  end

  def init(name) do
    schedule_change()
    initial_status = if :rand.uniform() > 0.5, do: :online, else: :offline
    {:ok, %{name: name, status: initial_status}}
  end

  def handle_call(:get_status, _from, state) do
    {:reply, state.status, state}
  end

  def handle_info(:change, state) do
    if :rand.uniform() < @crash_chance do
      raise "#{state.name} crashed!"
    end

    # 70% de chance de inverter, 30% de manter
    new_status =
      if :rand.uniform() > 0.3 do
        if state.status == :online, do: :offline, else: :online
      else
        state.status
      end
    schedule_change()
    {:noreply, %{state | status: new_status}}
  end

  defp schedule_change do
    Process.send_after(self(), :change, @interval)
  end

  defp via(name) do
    {:via, Registry, {Monitoramento.SiteRegistry, name}}
  end
end
