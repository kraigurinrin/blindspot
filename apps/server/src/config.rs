use std::net::{IpAddr, SocketAddr};

use thiserror::Error;

/// Configuration for the Blindspot HTTP server.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ServerConfig {
    pub host: IpAddr,
    pub port: u16,
}

#[derive(Debug, Error, PartialEq, Eq)]
pub enum ConfigError {
    #[error("Invalid BLINDSPOT_HOST '{0}': {1}")]
    InvalidHost(String, String),

    #[error("Invalid BLINDSPOT_PORT '{0}': must be a valid port 1..=65535")]
    InvalidPort(String),
}

impl ServerConfig {
    /// Loads server configuration from environment variables.
    ///
    /// Defaults to `127.0.0.1:3000` when `BLINDSPOT_HOST` / `BLINDSPOT_PORT` are unset.
    pub fn from_env() -> Result<Self, ConfigError> {
        let host_raw = std::env::var("BLINDSPOT_HOST").unwrap_or_else(|_| "127.0.0.1".to_string());
        let port_raw = std::env::var("BLINDSPOT_PORT").unwrap_or_else(|_| "3000".to_string());
        Self::parse(&host_raw, &port_raw)
    }

    /// Parses explicit host and port strings (useful for deterministic testing).
    pub fn parse(host_raw: &str, port_raw: &str) -> Result<Self, ConfigError> {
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

        Ok(Self { host, port })
    }

    pub fn socket_addr(&self) -> SocketAddr {
        SocketAddr::new(self.host, self.port)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn parses_valid_host_and_port() {
        let cfg = ServerConfig::parse("127.0.0.1", "8080").expect("valid config");
        assert_eq!(cfg.socket_addr().to_string(), "127.0.0.1:8080");
    }

    #[test]
    fn rejects_invalid_port_and_host() {
        assert!(matches!(
            ServerConfig::parse("127.0.0.1", "0"),
            Err(ConfigError::InvalidPort(_))
        ));
        assert!(matches!(
            ServerConfig::parse("127.0.0.1", "abc"),
            Err(ConfigError::InvalidPort(_))
        ));
        assert!(matches!(
            ServerConfig::parse("not-an-ip", "3000"),
            Err(ConfigError::InvalidHost(_, _))
        ));
    }
}
