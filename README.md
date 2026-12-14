*This project has been created as part of the 42 curriculum by flazarof*

# Description

Inception provides a Docker-based WordPress infrastructure. It includes NGINX with TLS, PHP-FPM WordPress, MariaDB, Redis, FTP, Adminer, a static site, and a custom container monitor.

# Instructions

Run `make` from the repository root to create bind-mounted data directories and start all services.

- `make up` — build and start the stack
- `make down` — stop the stack
- `make clean` — stop containers and remove project data
- `make re` — clean and rebuild the stack

# Resources

- Docker documentation: https://docs.docker.com/
- Docker Compose documentation: https://docs.docker.com/compose/
- WordPress documentation: https://wordpress.org/documentation/
- MariaDB documentation: https://mariadb.com/kb/
- NGINX documentation: https://nginx.org/en/docs/

AI was used to inspect project configuration, diagnose container startup errors, and prepare setup documentation. All service configuration and generated changes were reviewed and validated locally.
