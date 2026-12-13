//! SQLite database infrastructure for Blindspot (backend pool + local client).

pub mod backend;
pub mod local;
pub mod migrator;
pub mod sqlite;

pub use backend::{BackendDb, BackendDbConfig, BACKEND_MIGRATIONS};
pub use local::{LocalDb, LocalDbConfig, LOCAL_MIGRATIONS};
pub use migrator::{apply_migrations, Migration};
pub use sqlite::{DbError, SqliteOptions};
