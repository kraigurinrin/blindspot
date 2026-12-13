//! Backend SQLite database pool and migration lifecycle for `apps/server`.

use std::path::{Path, PathBuf};

use r2d2::Pool;
use r2d2_sqlite::SqliteConnectionManager;
use rusqlite::Connection;

use crate::migrator::{apply_migrations, Migration};
use crate::sqlite::{
    configure_connection, configure_wal, ensure_parent_dir, DbError, SqliteOptions,
};

/// Immutable backend migrations.
pub const BACKEND_MIGRATIONS: &[Migration] = &[Migration {
    version: 1,
    name: "init_backend_metadata",
    sql: include_str!("../migrations/backend/0001_init.sql"),
}];

/// Configuration for the backend SQLite pool.
#[derive(Debug, Clone)]
pub struct BackendDbConfig {
    pub path: PathBuf,
    pub max_connections: u32,
    pub sqlite: SqliteOptions,
}

impl BackendDbConfig {
    pub fn new(path: impl Into<PathBuf>) -> Self {
        Self {
            path: path.into(),
            max_connections: 8,
            sqlite: SqliteOptions::default(),
        }
    }
}

/// Thread-safe pooled handle to the backend SQLite database.
#[derive(Clone)]
pub struct BackendDb {
    pool: Pool<SqliteConnectionManager>,
    path: PathBuf,
}

impl BackendDb {
    /// Opens the backend SQLite database, configures WAL/PRAGMAs, and applies migrations.
    pub fn open(config: &BackendDbConfig) -> Result<Self, DbError> {
        ensure_parent_dir(&config.path)?;

        let mut init_conn = Connection::open(&config.path)?;
        configure_connection(&init_conn, &config.sqlite)?;
        configure_wal(&init_conn, &config.sqlite)?;
        apply_migrations(&mut init_conn, BACKEND_MIGRATIONS)?;
        drop(init_conn);

        let opts = config.sqlite.clone();
        let manager = SqliteConnectionManager::file(&config.path)
            .with_init(move |conn| configure_connection(conn, &opts).map_err(to_rusqlite_err));

        let pool = Pool::builder()
            .max_size(config.max_connections.max(1))
            .build(manager)?;

        Ok(Self {
            pool,
            path: config.path.clone(),
        })
    }

    pub fn path(&self) -> &Path {
        &self.path
    }

    /// Borrows a configured connection from the pool.
    pub fn get_conn(&self) -> Result<r2d2::PooledConnection<SqliteConnectionManager>, DbError> {
        Ok(self.pool.get()?)
    }

    /// Verifies database connectivity and confirms `_blindspot_migrations` is readable.
    pub fn health_check(&self) -> Result<(), DbError> {
        let conn = self.get_conn()?;
        let _: i64 = conn.query_row("SELECT 1", [], |row| row.get(0))?;
        let _: i64 = conn.query_row("SELECT COUNT(*) FROM _blindspot_migrations", [], |row| {
            row.get(0)
        })?;
        Ok(())
    }
}

fn to_rusqlite_err(err: DbError) -> rusqlite::Error {
    match err {
        DbError::Sqlite(e) => e,
        other => rusqlite::Error::ToSqlConversionFailure(Box::new(other)),
    }
}
