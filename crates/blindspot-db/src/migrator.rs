//! Transactional, checksum-verified SQLite migration runner.

use rusqlite::Connection;
use sha2::{Digest, Sha256};

use crate::sqlite::DbError;

/// A single immutable SQL migration script.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Migration {
    pub version: i64,
    pub name: &'static str,
    pub sql: &'static str,
}

/// Computes a deterministic SHA-256 hex digest of the migration SQL.
pub fn migration_checksum(sql: &str) -> String {
    let mut hasher = Sha256::new();
    hasher.update(sql.as_bytes());
    let digest = hasher.finalize();
    digest.iter().map(|b| format!("{b:02x}")).collect()
}

/// Ensures `_blindspot_migrations` exists and applies all unapplied migrations in order.
///
/// Each migration executes inside its own SQLite transaction so a failed migration
/// rolls back completely without leaving a partially applied schema.
pub fn apply_migrations(conn: &mut Connection, migrations: &[Migration]) -> Result<usize, DbError> {
    conn.execute_batch(
        "CREATE TABLE IF NOT EXISTS _blindspot_migrations (
            version INTEGER PRIMARY KEY NOT NULL,
            name TEXT NOT NULL,
            checksum TEXT NOT NULL,
            applied_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%SZ', 'now'))
        );",
    )?;

    let mut ordered = migrations.to_vec();
    ordered.sort_by_key(|m| m.version);

    for pair in ordered.windows(2) {
        if pair[0].version == pair[1].version {
            return Err(DbError::MigrationConflict {
                version: pair[0].version,
                name: pair[1].name.to_string(),
                reason: "duplicate migration version in source".to_string(),
            });
        }
    }

    let mut applied_count = 0usize;

    for migration in ordered {
        let expected_checksum = migration_checksum(migration.sql);
        let existing: Option<(String, String)> = conn
            .query_row(
                "SELECT name, checksum FROM _blindspot_migrations WHERE version = ?1",
                [migration.version],
                |row| Ok((row.get(0)?, row.get(1)?)),
            )
            .ok();

        if let Some((applied_name, applied_checksum)) = existing {
            if applied_checksum != expected_checksum || applied_name != migration.name {
                return Err(DbError::MigrationConflict {
                    version: migration.version,
                    name: migration.name.to_string(),
                    reason: format!(
                        "database has '{}' ({}), expected '{}' ({})",
                        applied_name, applied_checksum, migration.name, expected_checksum
                    ),
                });
            }
            continue;
        }

        let tx = conn.transaction()?;
        if let Err(err) = tx.execute_batch(migration.sql) {
            return Err(DbError::MigrationFailed {
                version: migration.version,
                name: migration.name.to_string(),
                source: err,
            });
        }

        tx.execute(
            "INSERT INTO _blindspot_migrations (version, name, checksum) VALUES (?1, ?2, ?3)",
            rusqlite::params![migration.version, migration.name, expected_checksum],
        )?;
        tx.commit()?;
        applied_count += 1;
    }

    Ok(applied_count)
}
