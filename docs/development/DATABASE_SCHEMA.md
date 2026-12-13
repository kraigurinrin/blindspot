# Database Schema & Conventions (`DATABASE_SCHEMA.md`)

## 1. Initial Phase 2 Schema Scope
Phase 2 establishes only the minimal infrastructure tables required to validate migrations and connection health:

### Shared Migration Tracking (`_blindspot_migrations`)
| Column | Type | Notes |
|---|---|---|
| `version` | `INTEGER PRIMARY KEY NOT NULL` | Monotonic migration version |
| `name` | `TEXT NOT NULL` | Human-readable migration name |
| `checksum` | `TEXT NOT NULL` | SHA-256 hex digest of migration SQL |
| `applied_at` | `TEXT NOT NULL` | ISO-8601 UTC timestamp |

### Backend Metadata (`_backend_metadata`, `migrations/backend/0001_init.sql`)
- `key TEXT PRIMARY KEY NOT NULL`, `value TEXT NOT NULL`, `updated_at TEXT NOT NULL`

### Local Metadata (`_local_metadata`, `migrations/local/0001_init.sql`)
- `key TEXT PRIMARY KEY NOT NULL`, `value TEXT NOT NULL`, `updated_at TEXT NOT NULL`

## 2. Schema Conventions for Phase 3+
- **Identifiers:** Stable string/UUID primary keys (`TEXT PRIMARY KEY NOT NULL`).
- **Timestamps:** ISO-8601 UTC (`strftime('%Y-%m-%dT%H:%M:%SZ', 'now')`).
- **Foreign Keys:** Always enforced (`PRAGMA foreign_keys = ON` per connection).
- **Audio Assets:** Stored on self-hosted/S3 object storage; SQLite stores metadata and storage keys only (never BLOBs).
- **Immutability:** Never modify an already-applied migration; always add a new versioned file.
