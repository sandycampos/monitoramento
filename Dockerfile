# syntax=docker/dockerfile:1

FROM elixir:1.15-alpine AS build

RUN apk add --no-cache git build-base
WORKDIR /app

RUN mix local.hex --force && mix local.rebar --force

COPY mix.exs mix.lock ./
COPY config config
RUN MIX_ENV=prod mix deps.get --only prod
RUN MIX_ENV=prod mix deps.compile

COPY . .
RUN MIX_ENV=prod mix deps.get
RUN MIX_ENV=prod mix assets.deploy
RUN MIX_ENV=prod mix release --overwrite

FROM alpine:3.18 AS app
RUN apk add --no-cache openssl ncurses-libs libgcc libstdc++
WORKDIR /app
COPY --from=build /app/_build/prod/rel/monitoramento ./

ENV HOME=/app
ENV PHX_SERVER=true
ENV PORT=4000
EXPOSE 4000
ENTRYPOINT ["bin/monitoramento", "start"]
