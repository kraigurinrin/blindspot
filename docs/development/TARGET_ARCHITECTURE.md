# Target Architecture (`TARGET_ARCHITECTURE.md`)

```mermaid
flowchart TB
  subgraph Clients["Client Applications"]
    Web["Web (SvelteKit + TS)"]
    Mob["Android / iOS (Flutter + FRB)"]
    Win["Windows (Rust + Slint)"]
  end

  subgraph Backend["Backend Modular Monolith (apps/server)"]
    API["Axum HTTP API (/api/v1)"]
    Err["ApiError -> HTTP Mapping"]
    Cfg["ServerConfig (Env)"]
  end

  subgraph Core["Shared Rust Core (crates/)"]
    CoreCrate["blindspot-core"]
    InstCrate["blindspot-instruments"]
    FFI["blindspot-ffi"]
  end

  Web -->|HTTPS / JSON| API
  Mob -->|HTTPS / JSON| API
  Win -->|HTTPS / JSON| API

  Mob -->|FRB| FFI --> CoreCrate
  FFI --> InstCrate
  Win --> CoreCrate
  Win --> InstCrate
  API --> CoreCrate
  API --> InstCrate
```

## Module Boundaries
- **Core (`crates/blindspot-core`, `crates/blindspot-instruments`):** Framework-independent domain models, validation, and error types.
- **Backend (`apps/server`):** HTTP routing, env configuration, error-to-HTTP mapping, and future application services & infrastructure adapters (SQLite, Audio Storage).
- **Clients (`apps/web`, `apps/mobile`, `apps/windows`):** UI and platform-native integrations only.
