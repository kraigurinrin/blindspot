use blindspot_server::{config::ServerConfig, routes::build_router};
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

    let addr = config.socket_addr();
    let listener = match TcpListener::bind(addr).await {
        Ok(l) => l,
        Err(err) => {
            eprintln!("Failed to bind {addr}: {err}");
            std::process::exit(1);
        }
    };

    println!("blindspot-server listening on http://{addr}");
    if let Err(err) = axum::serve(listener, build_router()).await {
        eprintln!("Server error: {err}");
        std::process::exit(1);
    }
}
