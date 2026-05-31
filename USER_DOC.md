# User documentation

This file explains how an end user or administrator can interact with the Inception stack.

## What services are provided

- Nginx (HTTPS entry point) — published on host port 443
- Static site service — published on host port 80
- WordPress application — served through Nginx (frontend)
- MariaDB — database for WordPress (internal)
- Redis — optional caching (internal)
- FTP service — published on ports 21 and passive range 30000-30009
- Adminer — included but not published by default (internal)
- cAdvisor — published on host port 8080 (metrics UI)

Ports and published endpoints (as configured in `srcs/docker-compose.yml`):

- HTTPS website: https://localhost (443)
- Static HTTP site: http://localhost (80)
- cAdvisor: http://localhost:8080
- FTP: 21 + passive ports 30000-30009

## Start and stop the project

Start the stack (from repository root):

```bash
docker-compose build
docker-compose up -d --build
```

Stop and remove containers and volumes:

```bash
docker-compose down -v
```

Show running containers and status:

```bash
docker-compose ps
docker ps
```

Follow logs for a service (example: Nginx):

```bash
docker-compose logs -f nginx
```

## Access the website and administration panel

- Open the site in a browser at: https://localhost
- WordPress administration panel is available at: https://localhost/wp-admin

Use the administrator credentials defined by the project secrets. The admin and user passwords are stored as Docker secrets files in the `secrets/` directory at the repository root (see "Locate and manage credentials").

## Locate and manage credentials

Credentials used by the project are in the `secrets/` directory at the repository root. Example files include:

- `secrets/db_password.txt`
- `secrets/db_root_password.txt`
- `secrets/wp_admin_password.txt`
- `secrets/wp_user_password.txt`
- `secrets/ftp_pass.txt`

To view a secret locally (development only):

```bash
cat secrets/wp_admin_password.txt
```

Important: do not commit or share real passwords. For production, use a proper secrets manager.

## Check that services are running correctly

- Check container status: `docker-compose ps` or `docker ps`
- Verify HTTP/HTTPS endpoints:

```bash
curl -I http://localhost:80
curl -Ik https://localhost
```

- Verify database connectivity by inspecting the WordPress container logs or using the internal Adminer service (or run a temporary adminer container with a published port if you need an external UI).

## FTP access

The FTP service exposes port 21 and a passive range 30000-30009. Use the credentials in `secrets/ftp_pass.txt` together with the `FTP_USER` (from your `.env` or Compose environment) to connect with an FTP client. Configure passive mode and ensure your client allows ports in the passive range.

## Troubleshooting

- If a service fails to start, view its logs: `docker-compose logs <service>`.
- If ports are already in use on the host, stop the conflicting service or change the published ports in `srcs/docker-compose.yml`.
- If WordPress cannot connect to MariaDB, confirm the `db_password` secret and `DB_*` environment variables are set correctly.
