# User Documentation

## Start and stop

From the repository root:

- Start: `make up`
- Stop: `make down`
- Rebuild: `make re`

## Access

- WordPress: `https://flazarof.42.fr/`
- Static site: `https://flazarof.42.fr/static/`
- Adminer: `https://flazarof.42.fr/adminer/`
- The stack uses an HTTPS self-signed certificate.

The `/etc/hosts` file or DNS must resolve `flazarof.42.fr` to the host machine.

## Credentials

Service passwords are stored in the `secrets/` directory. Do not commit real credentials to version control.

Use the WordPress administrator account configured by `.env` and `wp_admin_password.txt` to access `/wp-admin/`.

## Basic checks

- `docker compose -f srcs/docker-compose.yml ps`
- `curl -k https://localhost/`
- `docker compose -f srcs/docker-compose.yml logs --tail=50`
