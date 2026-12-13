# Backend Foundation (`BACKEND_FOUNDATION.md`)

## Structure (`apps/server/`)
- `Cargo.toml` — `blindspot-server` crate using workspace dependencies (`axum`, `tokio`, `serde`, `serde_json`, `thiserror`, `blindspot-core`, `blindspot-instruments`).
- `src/config.rs` — `ServerConfig::from_env()` reading `BLINDSPOT_HOST` (default `127.0.0.1`) and `BLINDSPOT_PORT` (default `3000`), failing with `ConfigError` on invalid values.
- `src/error.rs` — `ApiError` mapping `BlindspotError` and internal errors to structured JSON `{ "error": { "code", "message" } }`.
- `src/routes.rs` — `/api/v1/health` (`GET`) returning `200 OK` `{ "status": "ok", "service": "blindspot-server", "version": "<version>" }` (reports service health only).
- `src/main.rs` — Loads config, binds `TcpListener`, and serves `build_router()`.

## Local Development
```bash
cargo run -p blindspot-server
curl http://127.0.0.1:3000/api/v1/health
```
