# Database Architecture (`DATABASE_ARCHITECTURE.md`)

- **Branch:** `ntthanng`
- **Crate:** `crates/blindspot-db`
- **Driver:** `rusqlite` `0.32` (`bundled` SQLite 3) + `r2d2` / `r2d2_sqlite` (`0.8` / `0.25`)

## 1. Dual SQLite Separation
Blindspot maintains **two independent SQLite databases** with separate schemas, lifecycles, and migration histories:
1. **Backend Database (`BackendDb` in `crates/blindspot-db/src/backend.rs`):**
   - Owned by `apps/server` (`blindspot-server`).
   - Uses `r2d2::Pool<SqliteConnectionManager>` (default max 8 connections).
   - Every connection initializes `PRAGMA foreign_keys = ON`, `PRAGMA busy_timeout = 5000`, and `PRAGMA synchronous = NORMAL`; WAL mode is enabled at DB initialization.
2. **Local Client Database (`LocalDb` in `crates/blindspot-db/src/local.rs`):**
   - Designed for Windows (`apps/windows`) and Mobile (`apps/mobile` via future FRB exposure).
   - Accepts an explicit caller-supplied `PathBuf` (no hardcoded OS paths).
   - Owns a single `rusqlite::Connection` with independent local migrations.

> **Important:** SQLite database files are **never** synchronized between clients and the server. Future synchronization will exchange domain entities and operations over `/api/v1` APIs.

## 2. Dependency Direction
`apps/server → blindspot-db → blindspot-core`  
`blindspot-core` and `blindspot-instruments` have **zero** dependencies on `rusqlite`, `r2d2`, or `blindspot-db`.

## 3. Error Handling & Startup Safety
- `blindspot-server` opens and migrates `BackendDb` **before** binding `TcpListener`. If initialization or migration fails, startup aborts clearly without accepting requests.
- `GET /api/v1/health` reports process health only.
- `GET /api/v1/ready` checks `BackendDb::health_check()` and returns `200 OK` or `503 Service Unavailable` (`database_unavailable`) without leaking filesystem paths or internal SQL errors.
