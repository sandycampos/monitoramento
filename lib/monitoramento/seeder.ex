defmodule Monitoramento.Seeder do
  def seed do
    Process.sleep(500)  # espera o supervisor subir

    Enum.each(1..10, fn i ->
      name = "site-#{i}.fake"

      Monitoramento.SiteStore.add_site(name)
      Monitoramento.FakeSiteSupervisor.add_site(name)
      Monitoramento.CheckerSupervisor.add_checker(name)
    end)

    IO.puts("10 sites fake criados!")
  end
end
