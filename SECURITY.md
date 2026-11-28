# Security Policy

## Supported Versions

| Version | Supported |
| ------- | --------- |
| 0.1.x (main) | :white_check_mark: |

## Security Architecture

- **PIN Lock**: App lock PINs are hashed with a per-user random 128-bit salt using iterated HMAC-SHA256 (`10,000` rounds), with persistent failed-attempt lockout stored across restarts.
- **API Keys**: Cloud AI keys (e.g., Groq API key) are stored in an AES-256 encrypted Hive box (`ai_secrets_box`), separate from general settings and excluded from JSON backups.
- **Local AI Models**: Downloaded GGUF models are verified for valid GGUF headers and expected byte lengths before activation.
- **Network**: Cleartext HTTP traffic is disabled on Android (`android:usesCleartextTraffic="false"`).

## Reporting a Vulnerability

If you discover a security vulnerability in Al-Ribat, please report it privately via GitHub Security Advisories or contact the maintainer directly before public disclosure.
