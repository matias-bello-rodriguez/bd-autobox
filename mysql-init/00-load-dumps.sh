# Carga dumps de /seed: tablas primero, rutinas (vistas) al final, luego seeds.
# Ejecutado por el entrypoint de la imagen mysql (evitar CRLF en este archivo).

set -e

echo "[init] Loading SQL dumps into database auto_box..."

for f in /seed/auto_box_*.sql; do
  [ -f "$f" ] || continue
  base=$(basename "$f")
  if [ "$base" = "auto_box_routines.sql" ]; then
    continue
  fi
  echo "[init] >> $base"
  mysql --protocol=socket -uroot -p"${MYSQL_ROOT_PASSWORD}" auto_box <"$f"
done

if [ -f /seed/auto_box_routines.sql ]; then
  echo "[init] >> auto_box_routines.sql"
  mysql --protocol=socket -uroot -p"${MYSQL_ROOT_PASSWORD}" auto_box </seed/auto_box_routines.sql
fi

if [ -f /seed/insert_usuarios.sql ]; then
  echo "[init] >> insert_usuarios.sql"
  mysql --protocol=socket -uroot -p"${MYSQL_ROOT_PASSWORD}" auto_box </seed/insert_usuarios.sql
fi

echo "[init] Done."
