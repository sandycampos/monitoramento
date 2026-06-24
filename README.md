# Monitoramento

Dashboard em tempo real para monitoramento de status de sites, construído com Phoenix LiveView.

## Funcionalidades

- Dashboard com status online/offline atualizado em tempo real via WebSocket
- API JSON para consulta de sites e estatísticas
- Simulação de sites com comportamento aleatório (fake sites)

## Requisitos

- Elixir ~> 1.15
- Erlang/OTP
- Ou apenas Docker

## Executando localmente

```bash
mix setup
mix phx.server
```

Acesse [http://localhost:4000].

## Executando com Docker

### Linux — Docker Engine

```bash
sudo apt update
sudo apt install docker-ce docker-ce-cli containerd.io docker-compose-plugin
sudo usermod -aG docker $USER
```

Faça logout/login para o grupo `docker` ter efeito.

```bash
sudo systemctl start docker
sudo systemctl enable docker
```

### Linux — Docker Desktop

Baixe o pacote `.deb` em https://docs.docker.com/desktop/install/linux/ e instale:

```bash
sudo apt install ./docker-desktop-<version>-<arch>.deb
```

Inicie o serviço:

```bash
systemctl --user start docker-desktop
```

### Windows — Docker Desktop

1. Ative o WSL 2 (PowerShell como administrador):

```powershell
wsl --install
```

2. Baixe e instale o Docker Desktop em https://docs.docker.com/desktop/install/windows-install/

3. Após instalar, abra o Docker Desktop e aguarde o serviço iniciar.

4. Execute os comandos a seguir no terminal (PowerShell, CMD ou WSL).

### Build e execução

1. Copie o arquivo de variáveis de ambiente:

```bash
cp .env.example .env
```

2. Gere uma chave secreta e substitua no `.env`:

```bash
mix phx.gen.secret
```

3. Build e execução:

```bash
docker compose up --build
```

Acesse [http://localhost:4000].

## API

| Endpoint | Descrição |
|---|---|
| `GET /api/sites` | Lista todos os sites |
| `GET /api/sites/:name` | Detalhes de um site |
| `GET /api/stats` | Estatísticas (total, online, offline) |
