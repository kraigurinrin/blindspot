use axum::{extract::State, routing::get, Json, Router};
use blindspot_core::AppInfo;
use blindspot_db::BackendDb;
use serde::Serialize;

use crate::error::ApiError;

#[derive(Clone)]
pub struct AppState {
    pub db: BackendDb,
}

#[derive(Debug, Serialize)]
pub struct HealthResponse {
    pub status: &'static str,
    pub service: &'static str,
    pub version: String,
}

#[derive(Debug, Serialize)]
pub struct ReadyResponse {
    pub status: &'static str,
    pub database: &'static str,
}

async fn health_handler() -> Json<HealthResponse> {
    let info = AppInfo::default();
    Json(HealthResponse {
        status: "ok",
        service: "blindspot-server",
        version: info.version,
    })
}

async fn ready_handler(State(state): State<AppState>) -> Result<Json<ReadyResponse>, ApiError> {
    state.db.health_check().map_err(|err| {
        eprintln!("Database readiness check failed: {err}");
        ApiError::DatabaseUnavailable
    })?;
    Ok(Json(ReadyResponse {
        status: "ready",
        database: "ok",
    }))
}

/// Builds the versioned `/api/v1` router with shared application state.
pub fn build_router(state: AppState) -> Router {
    let v1 = Router::new()
        .route("/health", get(health_handler))
        .route("/ready", get(ready_handler))
        .with_state(state);
    Router::new().nest("/api/v1", v1)
}

#[cfg(test)]
mod tests {
    use super::*;
    use axum::{body::Body, http::Request, http::StatusCode};
    use blindspot_db::BackendDbConfig;
    use http_body_util::BodyExt;
    use tempfile::tempdir;
    use tower::ServiceExt;

    #[tokio::test]
    async fn health_and_ready_endpoints_work_with_initialized_db() {
        let dir = tempdir().expect("tempdir");
        let db_path = dir.path().join("server.db");
        let db = BackendDb::open(&BackendDbConfig::new(&db_path)).expect("open backend db");
        let app = build_router(AppState { db });

        let health_res = app
            .clone()
            .oneshot(
                Request::builder()
                    .uri("/api/v1/health")
                    .body(Body::empty())
                    .expect("req"),
            )
            .await
            .expect("health response");
        assert_eq!(health_res.status(), StatusCode::OK);
        let body = health_res
            .into_body()
            .collect()
            .await
            .expect("body")
            .to_bytes();
        let json: serde_json::Value = serde_json::from_slice(&body).expect("json");
        assert_eq!(json["status"], "ok");

        let ready_res = app
            .oneshot(
                Request::builder()
                    .uri("/api/v1/ready")
                    .body(Body::empty())
                    .expect("req"),
            )
            .await
            .expect("ready response");
        assert_eq!(ready_res.status(), StatusCode::OK);
        let ready_body = ready_res
            .into_body()
            .collect()
            .await
            .expect("body")
            .to_bytes();
        let ready_json: serde_json::Value = serde_json::from_slice(&ready_body).expect("json");
        assert_eq!(ready_json["status"], "ready");
        assert_eq!(ready_json["database"], "ok");
    }
}
