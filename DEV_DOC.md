# Developer Documentation

## Prerequisites

- Docker Engine
- Docker Compose plugin
- GNU Make
- Network access for building base images

## Setup

Clone the repository and run `make` from its root. The Makefile creates `/home/flazarof/data/mariadb`, `/home/flazarof/data/wordpress`, and `/home/flazarof/data/static_site`, then runs `docker compose up -d --build`.

## Docker Compose commands

```sh
cd srcs
docker compose config
docker compose build
docker compose up -d
docker compose ps
docker compose logs --tail=100
docker compose down
```

## Project structure

Docker Compose configuration is in `srcs/docker-compose.yml`. Service Dockerfiles and scripts are under `srcs/requirements/`. Secrets are in `secrets/`.

## Persistence

MariaDB and WordPress use bind-mounted volumes mapped to `/home/flazarof/data/mariadb` and `/home/flazarof/data/wordpress`. The static-site volume is mapped to `/home/flazarof/data/static_site`. Run `make clean` before replacing persisted data intentionally.
