# MySQL 8 con dumps auto_box (mismo flujo que docker-compose + mysql-init/00-load-dumps.sh)
# Deploy en Railway: Root Directory = esta carpeta (Dump20260131), builder = Dockerfile.
# Variable obligatoria: MYSQL_ROOT_PASSWORD

FROM mysql:8.0

ENV MYSQL_DATABASE=auto_box

COPY Dump20260131/ /seed/
COPY mysql-init/00-load-dumps.sh /docker-entrypoint-initdb.d/00-load-dumps.sh
RUN chmod +x /docker-entrypoint-initdb.d/00-load-dumps.sh

# Misma configuración que docker-compose.yml
CMD ["mysqld", \
  "--character-set-server=utf8mb4", \
  "--collation-server=utf8mb4_unicode_ci", \
  "--default-authentication-plugin=mysql_native_password"]
