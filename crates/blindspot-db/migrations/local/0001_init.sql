-- Local client initial metadata table (Phase 2 offline-first foundation)
CREATE TABLE IF NOT EXISTS _local_metadata (
    key TEXT PRIMARY KEY NOT NULL,
    value TEXT NOT NULL,
    updated_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%SZ', 'now'))
);

INSERT OR IGNORE INTO _local_metadata (key, value)
VALUES ('schema_scope', 'local_phase2_foundation');
