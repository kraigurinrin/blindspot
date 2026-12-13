-- Backend initial metadata table (Phase 2 infrastructure foundation)
CREATE TABLE IF NOT EXISTS _backend_metadata (
    key TEXT PRIMARY KEY NOT NULL,
    value TEXT NOT NULL,
    updated_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%SZ', 'now'))
);

INSERT OR IGNORE INTO _backend_metadata (key, value)
VALUES ('schema_scope', 'backend_phase2_foundation');
