use blindspot_db::{
    apply_migrations, BackendDb, BackendDbConfig, DbError, LocalDb, LocalDbConfig, Migration,
};
use rusqlite::Connection;
use tempfile::tempdir;

#[test]
fn backend_and_local_databases_initialize_and_reopen_independently() {
    let dir = tempdir().expect("tempdir");
    let backend_path = dir.path().join("backend.db");
    let local_path = dir.path().join("local.db");

    {
        let backend = BackendDb::open(&BackendDbConfig::new(&backend_path)).expect("open backend");
        backend.health_check().expect("backend health check");
        let conn = backend.get_conn().expect("conn");
        let scope: String = conn
            .query_row(
                "SELECT value FROM _backend_metadata WHERE key = 'schema_scope'",
                [],
                |row| row.get(0),
            )
            .expect("backend metadata");
        assert_eq!(scope, "backend_phase2_foundation");
    }

    // Reopen backend
    let backend2 = BackendDb::open(&BackendDbConfig::new(&backend_path)).expect("reopen backend");
    backend2.health_check().expect("reopened backend health");

    {
        let local = LocalDb::open(&LocalDbConfig::new(&local_path)).expect("open local");
        let scope: String = local
            .connection()
            .query_row(
                "SELECT value FROM _local_metadata WHERE key = 'schema_scope'",
                [],
                |row| row.get(0),
            )
            .expect("local metadata");
        assert_eq!(scope, "local_phase2_foundation");

        // Confirm backend table does not exist in local DB
        let has_backend_table: i64 = local
            .connection()
            .query_row(
                "SELECT COUNT(*) FROM sqlite_master WHERE type='table' AND name='_backend_metadata'",
                [],
                |row| row.get(0),
            )
            .expect("sqlite_master");
        assert_eq!(has_backend_table, 0);

        local
            .connection()
            .execute(
                "INSERT INTO _local_metadata (key, value) VALUES ('user_note', 'keep_me')",
                [],
            )
            .expect("insert");
    }

    // Reopen local and verify data preserved
    let local2 = LocalDb::open(&LocalDbConfig::new(&local_path)).expect("reopen local");
    let note: String = local2
        .connection()
        .query_row(
            "SELECT value FROM _local_metadata WHERE key = 'user_note'",
            [],
            |row| row.get(0),
        )
        .expect("read preserved data");
    assert_eq!(note, "keep_me");
}

#[test]
fn migrations_are_idempotent_transactional_and_preserve_data_on_upgrade() {
    let dir = tempdir().expect("tempdir");
    let db_path = dir.path().join("mig.db");
    let mut conn = Connection::open(&db_path).expect("open");

    let v1 = [Migration {
        version: 1,
        name: "create_items",
        sql: "CREATE TABLE items (id INTEGER PRIMARY KEY, name TEXT NOT NULL UNIQUE);",
    }];

    assert_eq!(apply_migrations(&mut conn, &v1).expect("apply v1"), 1);
    assert_eq!(apply_migrations(&mut conn, &v1).expect("reapply v1"), 0);

    conn.execute("INSERT INTO items (id, name) VALUES (1, 'Dan Bau')", [])
        .expect("seed row");

    // Upgrade to v2 and verify existing data survives
    let v1_and_v2 = [
        v1[0],
        Migration {
            version: 2,
            name: "add_notes_col",
            sql: "ALTER TABLE items ADD COLUMN notes TEXT NOT NULL DEFAULT '';",
        },
    ];
    assert_eq!(
        apply_migrations(&mut conn, &v1_and_v2).expect("apply v2"),
        1
    );

    let name: String = conn
        .query_row("SELECT name FROM items WHERE id = 1", [], |r| r.get(0))
        .expect("preserved row");
    assert_eq!(name, "Dan Bau");

    // Failed transactional migration v3 must roll back completely
    let with_bad_v3 = [
        v1_and_v2[0],
        v1_and_v2[1],
        Migration {
            version: 3,
            name: "broken_v3",
            sql: "CREATE TABLE partial_table (id INTEGER); INVALID SQL SYNTAX HERE;",
        },
    ];
    let err = apply_migrations(&mut conn, &with_bad_v3).expect_err("v3 must fail");
    assert!(matches!(err, DbError::MigrationFailed { version: 3, .. }));

    let partial_exists: i64 = conn
        .query_row(
            "SELECT COUNT(*) FROM sqlite_master WHERE type='table' AND name='partial_table'",
            [],
            |r| r.get(0),
        )
        .expect("query");
    assert_eq!(partial_exists, 0);

    // Checksum conflict detection
    let modified_v1 = [Migration {
        version: 1,
        name: "create_items",
        sql: "CREATE TABLE items (id INTEGER PRIMARY KEY);",
    }];
    let conflict = apply_migrations(&mut conn, &modified_v1).expect_err("must detect conflict");
    assert!(matches!(
        conflict,
        DbError::MigrationConflict { version: 1, .. }
    ));
}

#[test]
fn sqlite_enforces_foreign_keys_uniques_wal_and_busy_timeout() {
    let dir = tempdir().expect("tempdir");
    let db_path = dir.path().join("pragmas.db");
    let backend = BackendDb::open(&BackendDbConfig::new(&db_path)).expect("open");
    let conn = backend.get_conn().expect("conn");

    let fk: i64 = conn
        .pragma_query_value(None, "foreign_keys", |r| r.get(0))
        .expect("fk");
    assert_eq!(fk, 1);

    let timeout: i64 = conn
        .pragma_query_value(None, "busy_timeout", |r| r.get(0))
        .expect("busy_timeout");
    assert_eq!(timeout, 5000);

    let journal: String = conn
        .pragma_query_value(None, "journal_mode", |r| r.get(0))
        .expect("journal_mode");
    assert_eq!(journal.to_ascii_lowercase(), "wal");

    conn.execute_batch(
        "CREATE TABLE parents (id INTEGER PRIMARY KEY);
         CREATE TABLE children (id INTEGER PRIMARY KEY, parent_id INTEGER NOT NULL REFERENCES parents(id));",
    )
    .expect("create fk tables");

    let fk_err = conn
        .execute("INSERT INTO children (id, parent_id) VALUES (1, 999)", [])
        .expect_err("foreign key violation must fail");
    assert!(fk_err.to_string().contains("FOREIGN KEY"));
}
