# Database Operations (`DATABASE_OPERATIONS.md`)

## 1. Environment Variables (`apps/server`)
- `BLINDSPOT_HOST` (default `127.0.0.1`)
- `BLINDSPOT_PORT` (default `3000`)
- `BLINDSPOT_DB_PATH` (default `data/blindspot-server.db`)

## 2. Running Locally
```bash
BLINDSPOT_DB_PATH=/tmp/blindspot-dev.db cargo run -p blindspot-server
curl http://127.0.0.1:3000/api/v1/health
curl http://127.0.0.1:3000/api/v1/ready
```

## 3. Backup & Restore
- With WAL enabled, use SQLite's online backup (`sqlite3 <db> ".backup '<dest>'"`) or checkpoint WAL (`PRAGMA wal_checkpoint(TRUNCATE);`) before copying files.
- Never delete or recreate a production database to resolve a migration conflict; inspect `_blindspot_migrations` and add a forward migration instead.
