use thiserror::Error;

#[derive(Debug, Error)]
pub enum AppError {
    #[error("خطأ في قاعدة البيانات المحلية: {0}")]
    Database(#[from] rusqlite::Error),

    #[error("خطأ في التشفير أو فك التشفير: {0}")]
    Crypto(String),

    #[error("خطأ في تنسيق البيانات: {0}")]
    Serialization(#[from] serde_json::Error),

    #[error("خطأ في حساب أوقات الصلاة: {0}")]
    Prayer(String),

    #[error("خطأ في النظام: {0}")]
    Io(#[from] std::io::Error),
}

impl From<AppError> for String {
    fn from(err: AppError) -> Self {
        err.to_string()
    }
}
