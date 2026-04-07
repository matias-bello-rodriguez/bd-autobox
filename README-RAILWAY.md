# MySQL `auto_box` en Railway

## Error: `Railpack` + “could not determine how to build” + `start.sh not found`

Eso significa que Railway **no está usando el Dockerfile** y probó **Railpack** (no hay Node/Python aquí, por eso falla).

**Hacé esto en orden:**

1. **Commit + push** de `Dockerfile`, `railway.toml`, `railway.json`, `.dockerignore` (si no están en GitHub, Railway nunca los ve).
2. En el servicio → **Settings** → **Build**:
   - **Builder** = **Dockerfile** (no Railpack / Nixpacks).
   - **Dockerfile path** = `Dockerfile` (si el root del repo es esta carpeta).
3. Opcional: variable **`RAILWAY_DOCKERFILE_PATH`** = `Dockerfile`.
4. Si el repo es un **monorepo** (ej. carpeta `autobox` con muchos proyectos): **Root Directory** = `Dump20260131` (donde está el `Dockerfile`).
5. **Variables** → `MYSQL_ROOT_PASSWORD` (obligatoria antes del primer arranque).

Tras eso, en los logs de build debería aparecer algo como **“Using Dockerfile”**, no Railpack.

## Por qué falla el deploy “como en local”

- **Railway no usa `docker-compose.yml`** al subir un repo. Si no hay `Dockerfile`, intenta **Nixpacks** y no sabe construir una base MySQL con tus `.sql`.
- Este directorio incluye **`Dockerfile` + `railway.toml`** para que el build sea explícito.

## Opción A — Recomendada: MySQL gestionado de Railway + import manual

1. En el proyecto Railway: **New** → **Database** → **MySQL**.
2. Copiá `DATABASE_URL` / host / user / pass en backend, payment y websocket.
3. Importá el esquema desde tu PC (una vez):

   ```bash
   # Con mysql client instalado; URL la copiás del dashboard de Railway
   mysql -h HOST -P PORT -u USER -p DATABASE < Dump20260131/auto_box_usuario.sql
   # … o importá todos los .sql en el mismo orden que mysql-init/00-load-dumps.sh
   ```

   O con **Railway CLI**: `railway connect` al plugin MySQL y ejecutá los `.sql`.

Ventaja: base mantenida por Railway, backups, sin pelear con volúmenes.

## Opción B — Servicio Docker (este Dockerfile)

1. **New** → **GitHub repo** → elegí el repo que contiene esta carpeta.
2. **Settings** del servicio → **Root Directory** = `Dump20260131` (ajustá si tu repo tiene otra ruta).
3. **Variables**:
   - `MYSQL_ROOT_PASSWORD` = contraseña fuerte (obligatoria antes del primer arranque).
4. **Settings** → **Networking**: generá un dominio **privado** o **TCP proxy** si necesitás conectar desde otros servicios (según plan).
5. **Volume** (recomendado): montá un volumen en **`/var/lib/mysql`** para que los datos no se pierdan al redeploy.

### Errores típicos

| Síntoma | Qué hacer |
|--------|-----------|
| Build: `COPY failed` / no encuentra `Dump20260131/` | Root Directory mal puesto; debe ser la carpeta donde está el `Dockerfile` y la subcarpeta `Dump20260131/` con los `.sql`. |
| Runtime: base vacía tras redeploy | Sin volumen persistente en `/var/lib/mysql`; agregá Volume en Railway o usá Opción A. |
| Init no corre otra vez | Normal: los scripts de `docker-entrypoint-initdb.d` solo corren con **datadir vacío**. Para reimportar: nuevo volumen o borrar volumen (¡pérdida de datos!). |
| OOM / deploy killed | Muchos INSERT; subí memoria del servicio o importá por partes (Opción A). |
| `bad interpreter` en el script | Ya corregido con LF en `mysql-init`; no edites el `.sh` en Windows sin LF. |

## Conectar Nest (backend / payment / websocket)

Misma base: `DATABASE_URL` tipo `mysql://user:pass@host:3306/railway` o variables `MYSQL*` documentadas en `bd-autobox/env.railway.example`.
