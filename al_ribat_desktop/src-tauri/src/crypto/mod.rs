use aes_gcm::{
    aead::{Aead, KeyInit, Payload},
    Aes256Gcm, Nonce,
};
use base64::{engine::general_purpose::STANDARD as B64, Engine};
use pbkdf2::pbkdf2_hmac;
use rand::RngCore;
use serde::{Deserialize, Serialize};
use sha2::Sha256;

use crate::error::AppError;

const PBKDF2_ITERATIONS: u32 = 100_000;
const KEY_LEN: usize = 32;
const NONCE_LEN: usize = 12;

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct EncryptedEnvelope {
    pub v: u8,
    pub alg: String,
    pub nonce_b64: String,
    pub ciphertext_b64: String,
}

/// Derives a 256-bit symmetric key from a user passphrase and 16-byte salt.
pub fn derive_key(passphrase: &str, salt: &[u8]) -> [u8; KEY_LEN] {
    let mut key = [0u8; KEY_LEN];
    pbkdf2_hmac::<Sha256>(passphrase.as_bytes(), salt, PBKDF2_ITERATIONS, &mut key);
    key
}

/// Compresses plaintext with zstd and encrypts with AES-256-GCM using `aad`.
pub fn encrypt_payload(
    key: &[u8; KEY_LEN],
    plaintext: &[u8],
    aad: &[u8],
) -> Result<EncryptedEnvelope, AppError> {
    let compressed = zstd::encode_all(plaintext, 3).map_err(|e| AppError::Crypto(e.to_string()))?;

    let mut nonce_bytes = [0u8; NONCE_LEN];
    rand::thread_rng().fill_bytes(&mut nonce_bytes);

    let cipher = Aes256Gcm::new_from_slice(key).map_err(|e| AppError::Crypto(e.to_string()))?;
    let nonce = Nonce::from_slice(&nonce_bytes);

    let ciphertext = cipher
        .encrypt(
            nonce,
            Payload {
                msg: &compressed,
                aad,
            },
        )
        .map_err(|e| AppError::Crypto(e.to_string()))?;

    Ok(EncryptedEnvelope {
        v: 1,
        alg: "aes-256-gcm+zstd".to_string(),
        nonce_b64: B64.encode(nonce_bytes),
        ciphertext_b64: B64.encode(ciphertext),
    })
}

/// Decrypts an `EncryptedEnvelope` and decompresses zstd plaintext.
pub fn decrypt_payload(
    key: &[u8; KEY_LEN],
    envelope: &EncryptedEnvelope,
    aad: &[u8],
) -> Result<Vec<u8>, AppError> {
    if envelope.v != 1 {
        return Err(AppError::Crypto(format!(
            "إصدار تشفير غير مدعوم: {}",
            envelope.v
        )));
    }

    let nonce_bytes = B64
        .decode(&envelope.nonce_b64)
        .map_err(|e| AppError::Crypto(e.to_string()))?;
    if nonce_bytes.len() != NONCE_LEN {
        return Err(AppError::Crypto("طول Nonce غير صالح".to_string()));
    }

    let ciphertext = B64
        .decode(&envelope.ciphertext_b64)
        .map_err(|e| AppError::Crypto(e.to_string()))?;

    let cipher = Aes256Gcm::new_from_slice(key).map_err(|e| AppError::Crypto(e.to_string()))?;
    let nonce = Nonce::from_slice(&nonce_bytes);

    let compressed = cipher
        .decrypt(
            nonce,
            Payload {
                msg: &ciphertext,
                aad,
            },
        )
        .map_err(|_| AppError::Crypto("فشل فك التشفير — تحقق من مفتاح المزامنة".to_string()))?;

    zstd::decode_all(&compressed[..]).map_err(|e| AppError::Crypto(e.to_string()))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn roundtrip_encrypt_decrypt_succeeds() {
        let salt = b"al_ribat_salt_16";
        let key = derive_key("my-secret-passphrase", salt);
        let aad = b"activity-1|1796000000000";
        let msg = "مراجعة ورد القرآن وتخطيط مشروع الرباط".as_bytes();

        let env = encrypt_payload(&key, msg, aad).expect("encrypt should succeed");
        assert_eq!(env.v, 1);
        assert_eq!(env.alg, "aes-256-gcm+zstd");

        let decrypted = decrypt_payload(&key, &env, aad).expect("decrypt should succeed");
        assert_eq!(decrypted, msg);
    }

    #[test]
    fn wrong_aad_fails_decryption() {
        let key = derive_key("pass", b"1234567890123456");
        let env = encrypt_payload(&key, b"secret", b"id1|100").expect("encrypt");
        let res = decrypt_payload(&key, &env, b"id1|999");
        assert!(res.is_err());
    }
}
