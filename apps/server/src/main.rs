use blindspot_db::{BackendDb, BackendDbConfig};
use blindspot_server::{
    config::ServerConfig,
    routes::{build_router, AppState},
};
use tokio::net::TcpListener;

#[tokio::main]
async fn main() {
    let config = match ServerConfig::from_env() {
        Ok(cfg) => cfg,
        Err(err) => {
            eprintln!("Configuration error: {err}");
            std::process::exit(1);
        }
    };

    let db = match BackendDb::open(&BackendDbConfig::new(&config.db_path)) {
        Ok(db) => db,
        Err(err) => {
            eprintln!("Database initialization failed: {err}");
            std::process::exit(1);
        }
    };

    let addr = config.socket_addr();
    let listener = match TcpListener::bind(addr).await {
        Ok(l) => l,
        Err(err) => {
            eprintln!("Failed to bind {addr}: {err}");
            std::process::exit(1);
        }
    };

    println!("blindspot-server listening on http://{addr}");
    if let Err(err) = axum::serve(listener, build_router(AppState { db })).await {
        eprintln!("Server error: {err}");
        std::process::exit(1);
    }
}
