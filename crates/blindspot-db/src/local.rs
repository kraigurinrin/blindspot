//! Local client SQLite database and independent migration lifecycle.

use std::path::{Path, PathBuf};

use rusqlite::Connection;

use crate::migrator::{apply_migrations, Migration};
use crate::sqlite::{
    configure_connection, configure_wal, ensure_parent_dir, DbError, SqliteOptions,
};

/// Immutable local client migrations (independent of backend migrations).
pub const LOCAL_MIGRATIONS: &[Migration] = &[Migration {
    version: 1,
    name: "init_local_metadata",
    sql: include_str!("../migrations/local/0001_init.sql"),
}];

/// Configuration for the local client SQLite database.
#[derive(Debug, Clone)]
pub struct LocalDbConfig {
    pub path: PathBuf,
    pub sqlite: SqliteOptions,
}

impl LocalDbConfig {
    pub fn new(path: impl Into<PathBuf>) -> Self {
        Self {
            path: path.into(),
            sqlite: SqliteOptions::default(),
        }
    }
}

/// Owned connection to the local client SQLite database.
pub struct LocalDb {
    conn: Connection,
    path: PathBuf,
}

impl LocalDb {
    /// Opens or creates the local SQLite database at `config.path` and applies local migrations.
    pub fn open(config: &LocalDbConfig) -> Result<Self, DbError> {
        ensure_parent_dir(&config.path)?;
        let mut conn = Connection::open(&config.path)?;
        configure_connection(&conn, &config.sqlite)?;
        configure_wal(&conn, &config.sqlite)?;
        apply_migrations(&mut conn, LOCAL_MIGRATIONS)?;

        Ok(Self {
            conn,
            path: config.path.clone(),
        })
    }

    pub fn path(&self) -> &Path {
        &self.path
    }

    pub fn connection(&self) -> &Connection {
        &self.conn
    }

    pub fn connection_mut(&mut self) -> &mut Connection {
        &mut self.conn
    }
}
