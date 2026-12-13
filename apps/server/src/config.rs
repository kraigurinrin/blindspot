use std::net::{IpAddr, SocketAddr};
use std::path::PathBuf;

use thiserror::Error;

/// Configuration for the Blindspot HTTP server.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ServerConfig {
    pub host: IpAddr,
    pub port: u16,
    pub db_path: PathBuf,
}

#[derive(Debug, Error, PartialEq, Eq)]
pub enum ConfigError {
    #[error("Invalid BLINDSPOT_HOST '{0}': {1}")]
    InvalidHost(String, String),

    #[error("Invalid BLINDSPOT_PORT '{0}': must be a valid port 1..=65535")]
    InvalidPort(String),

    #[error("Invalid BLINDSPOT_DB_PATH: cannot be empty")]
    InvalidDbPath,
}

impl ServerConfig {
    /// Loads server configuration from environment variables.
    ///
    /// Defaults: `127.0.0.1:3000` and `data/blindspot-server.db`.
    pub fn from_env() -> Result<Self, ConfigError> {
        let host_raw = std::env::var("BLINDSPOT_HOST").unwrap_or_else(|_| "127.0.0.1".to_string());
        let port_raw = std::env::var("BLINDSPOT_PORT").unwrap_or_else(|_| "3000".to_string());
        let db_raw = std::env::var("BLINDSPOT_DB_PATH")
            .unwrap_or_else(|_| "data/blindspot-server.db".to_string());
        Self::parse(&host_raw, &port_raw, &db_raw)
    }

    /// Parses explicit host, port, and database path strings.
    pub fn parse(host_raw: &str, port_raw: &str, db_raw: &str) -> Result<Self, ConfigError> {
        let host: IpAddr = host_raw
            .trim()
            .parse()
            .map_err(|e: std::net::AddrParseError| {
                ConfigError::InvalidHost(host_raw.to_string(), e.to_string())
            })?;

        let port: u16 = port_raw
            .trim()
            .parse()
            .ok()
            .filter(|&p| p > 0)
            .ok_or_else(|| ConfigError::InvalidPort(port_raw.to_string()))?;

        let db_trimmed = db_raw.trim();
        if db_trimmed.is_empty() {
            return Err(ConfigError::InvalidDbPath);
        }

        Ok(Self {
            host,
            port,
            db_path: PathBuf::from(db_trimmed),
        })
    }

    pub fn socket_addr(&self) -> SocketAddr {
        SocketAddr::new(self.host, self.port)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn parses_valid_host_port_and_db_path() {
        let cfg =
            ServerConfig::parse("127.0.0.1", "8080", "/tmp/test.db").expect("valid config");
        assert_eq!(cfg.socket_addr().to_string(), "127.0.0.1:8080");
        assert_eq!(cfg.db_path, PathBuf::from("/tmp/test.db"));
    }

    #[test]
    fn rejects_invalid_port_host_and_db_path() {
        assert!(matches!(
            ServerConfig::parse("127.0.0.1", "0", "test.db"),
            Err(ConfigError::InvalidPort(_))
        ));
        assert!(matches!(
            ServerConfig::parse("127.0.0.1", "abc", "test.db"),
            Err(ConfigError::InvalidPort(_))
        ));
        assert!(matches!(
            ServerConfig::parse("not-an-ip", "3000", "test.db"),
            Err(ConfigError::InvalidHost(_, _))
        ));
        assert!(matches!(
            ServerConfig::parse("127.0.0.1", "3000", "   "),
            Err(ConfigError::InvalidDbPath)
        ));
    }
}
