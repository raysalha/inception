## *This project has been created as part of the 42 curriculum by [rsalha](https://profile-v3.intra.42.fr/users/rsalha)*

# Inception

## Description

Inception is a small containerized web stack used for the 42 curriculum project exercises. The stack provides a production-like environment using Docker Compose and includes:

- Nginx (HTTPS entry point)
- WordPress (PHP + application files)
- MariaDB (database)
- Redis (optional caching)
- FTP service (for file uploads)
- Adminer (database web client, internal)
- Static site service (example static site)
- cAdvisor (metrics UI)

The repository contains Dockerfiles and helper scripts under `srcs/requirements` to build each service image so the entire stack can be built locally and run reproducibly.

## Instructions

Prerequisites:

- Docker (with Docker Compose support)
- Make (optional for the included Makefile)
- A POSIX shell to run the commands below

Create or review the environment variables and secrets used by the Compose file. The Compose file references a number of environment variables and Docker secrets (see `srcs/docker-compose.yml`). Example variables (place these in a `.env` file at repository root or export them in your shell):

```
DB_NAME=wordpress
DB_USER=wp_user
REDIS_HOST=redis
REDIS_PORT=6379
WP_URL=https://localhost
WP_TITLE=Inception
WP_ADMIN_USER=admin
WP_ADMIN_EMAIL=admin@example.com
WP_USER=wpuser
WP_USER_EMAIL=user@example.com
FTP_USER=ftpuser
```

Secrets used by Compose are stored in the `secrets/` directory (for development). In Compose they are mounted into containers as files under `/run/secrets/`.

Build and run the stack (two equivalent options):

```bash
# Using docker-compose directly
docker-compose build
docker-compose up -d --build

# Or using the modern Docker CLI plugin
docker compose build
docker compose up -d --build
```

Stop and remove the stack and volumes:

```bash
docker-compose down -v
```

Useful runtime commands:

```bash
docker-compose ps
docker-compose logs -f nginx
docker exec -it <container> /bin/sh
```

## Project description and design choices

Why Docker?

- Lightweight, reproducible environment across machines.
- Fast service startup and clear separation of concerns between services.

Main design choices in this repository:

- Services are defined as separate containers in `srcs/docker-compose.yml` to keep concerns isolated.
- Volumes are used for persistence (`wp_data`, `db_data`) so data survives container recreation.
- Secrets are kept as files in the `secrets/` directory and referenced by Compose; this is suitable for the project exercise but in production you should use an external secrets manager.

Comparisons:

- *Virtual Machines vs Docker*: VMs provide full OS isolation but are heavier; Docker containers are lightweight and faster for development and CI workflows.
- *Secrets vs Environment Variables*: Secrets (Docker secrets / external manager) are safer for sensitive data because they avoid leaking secrets into process args and image layers; environment variables are convenient for configuration but less secure for secrets.
- *Docker Network vs Host Network*: Bridge networks (the Compose `backend` network) isolate services; host networking removes network isolation and can simplify port access but reduces portability and isolation.
- *Docker Volumes vs Bind Mounts*: Volumes are managed by Docker and portable across platforms; bind mounts map host paths directly and are convenient for local development but tie the container to host paths.

Sources included in the project:

- Dockerfiles for each service are in `srcs/requirements/*`.
- The Compose file is at `srcs/docker-compose.yml` and defines the service topology, published ports, volumes and secrets.

## Resources

- Docker: https://docs.docker.com
- Docker Compose: https://docs.docker.com/compose
- Nginx: https://nginx.org
- WordPress: https://wordpress.org
- MariaDB: https://mariadb.org
- Redis: https://redis.io

How AI was used
- AI assisted in drafting and structuring these documentation files (formatting, examples, and explanatory text).
