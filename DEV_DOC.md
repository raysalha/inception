# Developer documentation

This file describes how to set up the development environment from scratch, build and launch the project, manage containers and volumes, and where data is stored.

## Prerequisites

- Git
- Docker Engine (with Compose support) — recommended recent version
- Make (optional, a Makefile is included)
- A POSIX-compatible shell

## Set up the environment from scratch

1. Clone the repository and change into the project directory:

```bash
git clone <repo-url>
cd inception
```

2. Ensure the `secrets/` directory exists at repository root and contains the required secret files. The Compose file expects the following files (present in this repository for the exercise):

- `secrets/db_password.txt`
- `secrets/db_root_password.txt`
- `secrets/wp_admin_password.txt`
- `secrets/wp_user_password.txt`
- `secrets/ftp_pass.txt`

3. Create a `.env` file at the repository root (or export variables). Example `.env` contents:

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

Note: the actual passwords are provided via files in `secrets/` and referenced by Compose as Docker secrets.

## Build and launch the project

Build and run all services:

```bash
docker-compose build
docker-compose up -d --build
```

Alternative (modern Docker CLI):

```bash
docker compose build
docker compose up -d --build
```

If a `Makefile` is provided and contains convenient targets, you can use it instead (see the `Makefile` in the repository root).

## Useful developer commands

- View running containers: `docker-compose ps`
- View logs: `docker-compose logs -f <service>`
- Rebuild a single service: `docker-compose build <service>`
- Restart a single service: `docker-compose restart <service>`
- Execute a shell inside a running container: `docker exec -it <container> /bin/sh`

## Manage containers and volumes

- Stop and remove containers, networks and anonymous volumes:

```
docker-compose down
```

- Remove containers and named volumes declared in Compose (data will be lost):

```
docker-compose down -v
```

- List Docker volumes: `docker volume ls`
- Inspect a volume: `docker volume inspect <volume>`

## Data storage and persistence

The Compose file declares two named volumes:

- `wp_data` — mounted into the WordPress container at `/var/www/html` and into the FTP container. This volume stores the WordPress files and uploads.
- `db_data` — mounted into MariaDB at `/var/lib/mysql`. This stores the database files.

There are commented examples in `srcs/docker-compose.yml` that show how to use bind mounts to specific host directories (for example `/home/ryu/data/wordpress`). If you prefer host bind mounts for development, uncomment and adjust those entries, but be aware of permission differences and portability concerns.

## Secrets handling

For this project the `secrets/` directory at the repository root contains secret files referenced by Compose. When using a more production-like environment you should use Docker Swarm secrets or an external secrets manager rather than storing secrets in the repository.

To inspect a secret file locally during development:

```bash
cat secrets/db_password.txt
```

## Notes for contributors

- Keep secrets out of commits. The included `secrets/` directory is for local development and testing only.
- Follow the existing Dockerfile patterns in `srcs/requirements/*` when adding or changing services.
- When adding published ports, update `srcs/docker-compose.yml` and the documentation sections that reference ports.
