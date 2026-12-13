use axum::{routing::get, Json, Router};
use blindspot_core::AppInfo;
use serde::Serialize;

#[derive(Debug, Serialize)]
pub struct HealthResponse {
    pub status: &'static str,
    pub service: &'static str,
    pub version: String,
}

async fn health_handler() -> Json<HealthResponse> {
    let info = AppInfo::default();
    Json(HealthResponse {
        status: "ok",
        service: "blindspot-server",
        version: info.version,
    })
}

/// Builds the versioned `/api/v1` router.
pub fn build_router() -> Router {
    let v1 = Router::new().route("/health", get(health_handler));
    Router::new().nest("/api/v1", v1)
}

#[cfg(test)]
mod tests {
    use super::*;
    use axum::{body::Body, http::Request, http::StatusCode};
    use http_body_util::BodyExt;
    use tower::ServiceExt;

    #[tokio::test]
    async fn health_endpoint_returns_ok_json() {
        let app = build_router();
        let response = app
            .oneshot(
                Request::builder()
                    .uri("/api/v1/health")
                    .body(Body::empty())
                    .expect("valid request"),
            )
            .await
            .expect("router response");

        assert_eq!(response.status(), StatusCode::OK);
        let body = response.into_body().collect().await.expect("body").to_bytes();
        let json: serde_json::Value = serde_json::from_slice(&body).expect("valid json");
        assert_eq!(json["status"], "ok");
        assert_eq!(json["service"], "blindspot-server");
    }
}
