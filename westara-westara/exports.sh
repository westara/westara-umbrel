# Per-install deterministic secrets derived from Umbrel's device seed.
# Same Umbrel install + label always yields the same 64-char hex secret across
# restarts and updates, keeping Postgres credentials and AES-256-GCM field
# encryption keys intact without storing plaintext secret files on disk.
export APP_WESTARA_POSTGRES_OWNER_PASSWORD="$(derive_entropy "${app_entropy_identifier}-postgres-owner-password")"
export APP_WESTARA_CAPTAIN_APP_PASSWORD="$(derive_entropy "${app_entropy_identifier}-captain-app-password")"
export APP_WESTARA_NEXTAUTH_SECRET="$(derive_entropy "${app_entropy_identifier}-nextauth-secret")"
export APP_WESTARA_CRON_SECRET="$(derive_entropy "${app_entropy_identifier}-cron-secret")"
export APP_WESTARA_INTEGRATION_SECRETS_KEY="$(derive_entropy "${app_entropy_identifier}-integration-secrets-key")"
export APP_WESTARA_BOOK_SECRETS_KEY="$(derive_entropy "${app_entropy_identifier}-book-secrets-key")"
