//! Shared SQLite PRAGMA configuration, error types, and connection setup.

use std::path::Path;

use rusqlite::Connection;
use thiserror::Error;

/// SQLite connection tuning options applied per connection.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct SqliteOptions {
    pub foreign_keys: bool,
    pub wal_mode: bool,
    pub busy_timeout_ms: u32,
    pub synchronous_normal: bool,
}

impl Default for SqliteOptions {
    fn default() -> Self {
        Self {
            foreign_keys: true,
            wal_mode: true,
            busy_timeout_ms: 5000,
            synchronous_normal: true,
        }
    }
}

/// Errors produced by database initialization, pooling, or migrations.
#[derive(Debug, Error)]
pub enum DbError {
    #[error("Invalid database path: {0}")]
    InvalidPath(String),

    #[error("Failed to prepare database directory: {0}")]
    Io(#[from] std::io::Error),

    #[error("SQLite error: {0}")]
    Sqlite(#[from] rusqlite::Error),

    #[error("Connection pool error: {0}")]
    Pool(#[from] r2d2::Error),

    #[error("Migration conflict on version {version} ({name}): {reason}")]
    MigrationConflict {
        version: i64,
        name: String,
        reason: String,
    },

    #[error("Migration failed at version {version} ({name}): {source}")]
    MigrationFailed {
        version: i64,
        name: String,
        #[source]
        source: rusqlite::Error,
    },
}

/// Ensures the parent directory exists for file-backed SQLite databases.
pub fn ensure_parent_dir(path: &Path) -> Result<(), DbError> {
    if path.as_os_str().is_empty() {
        return Err(DbError::InvalidPath("path cannot be empty".to_string()));
    }
    if let Some(parent) = path.parent() {
        if !parent.as_os_str().is_empty() {
            std::fs::create_dir_all(parent)?;
        }
    }
    Ok(())
}

/// Applies per-connection SQLite PRAGMAs (`foreign_keys`, `busy_timeout`, `synchronous`).
pub fn configure_connection(conn: &Connection, opts: &SqliteOptions) -> Result<(), DbError> {
    if opts.foreign_keys {
        conn.pragma_update(None, "foreign_keys", "ON")?;
    }
    conn.pragma_update(None, "busy_timeout", opts.busy_timeout_ms)?;
    if opts.synchronous_normal {
        conn.pragma_update(None, "synchronous", "NORMAL")?;
    }
    Ok(())
}

/// Applies database-wide journal mode (WAL) once during initialization.
pub fn configure_wal(conn: &Connection, opts: &SqliteOptions) -> Result<(), DbError> {
    if opts.wal_mode {
        let mode: String = conn.pragma_query_value(None, "journal_mode", |row| row.get(0))?;
        if !mode.eq_ignore_ascii_case("wal") {
            let _: String = conn.pragma_update_and_check(None, "journal_mode", "WAL", |row| {
                row.get(0)
            })?;
        }
    }
    Ok(())
}
