use axum::{
    http::StatusCode,
    response::{IntoResponse, Response},
    Json,
};
use blindspot_core::BlindspotError;
use serde::Serialize;

/// Structured API error envelope.
#[derive(Debug, Serialize)]
pub struct ErrorEnvelope {
    pub error: ErrorBody,
}

#[derive(Debug, Serialize)]
pub struct ErrorBody {
    pub code: &'static str,
    pub message: String,
}

#[derive(Debug)]
pub enum ApiError {
    Core(BlindspotError),
    DatabaseUnavailable,
    Internal(String),
}

impl From<BlindspotError> for ApiError {
    fn from(err: BlindspotError) -> Self {
        Self::Core(err)
    }
}

impl IntoResponse for ApiError {
    fn into_response(self) -> Response {
        let (status, code, message) = match self {
            Self::Core(BlindspotError::NotFound(msg)) => {
                (StatusCode::NOT_FOUND, "not_found", msg)
            }
            Self::Core(BlindspotError::Validation(msg)) => {
                (StatusCode::BAD_REQUEST, "validation_error", msg)
            }
            Self::Core(BlindspotError::UnsupportedLanguage(msg)) => {
                (StatusCode::BAD_REQUEST, "unsupported_language", msg)
            }
            Self::DatabaseUnavailable => (
                StatusCode::SERVICE_UNAVAILABLE,
                "database_unavailable",
                "Database is not ready".to_string(),
            ),
            Self::Internal(msg) => (
                StatusCode::INTERNAL_SERVER_ERROR,
                "internal_error",
                msg,
            ),
        };

        (status, Json(ErrorEnvelope { error: ErrorBody { code, message } })).into_response()
    }
}
