defmodule Monitoramento.SiteStore do
  use GenServer

  def start_link(_), do: GenServer.start_link(__MODULE__, %{}, name: __MODULE__)

  def add_site(name) do
    GenServer.call(__MODULE__, {:add_site, name})
  end

  def list_sites do
    GenServer.call(__MODULE__, :list_sites)
  end

  def update_status(name, status) do
    GenServer.cast(__MODULE__, {:update_status, name, status})
  end

  def get_status(name) do
  GenServer.call(__MODULE__, {:get_status, name})
end

  def init(state), do: {:ok, state}

  def handle_call({:get_status, name}, _from, state) do
    status = case Map.get(state, name) do
      nil  -> :unknown
      site -> site.status
    end
    {:reply, status, state}
  end

  def handle_call({:add_site, name}, _from, state) do
    new_state = Map.put(state, name, %{name: name, status: :unknown})
    {:reply, :ok, new_state}
  end

  def handle_call(:list_sites, _from, state) do
    {:reply, Map.values(state), state}
  end

  def handle_cast({:update_status, name, status}, state) do
    new_state = Map.update(state, name, %{}, fn site ->
      Map.put(site, :status, status)
    end)
    {:noreply, new_state}
  end
end
