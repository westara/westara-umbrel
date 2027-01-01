# Westara for Umbrel

Self-hosted [Westara](https://westara.io) Community App Store for [umbrelOS](https://umbrel.com), using the public multi-arch container image `ghcr.io/westara/westara` (`linux/amd64` + `linux/arm64`) and Postgres 16.

## Add to umbrelOS

1. Open the **App Store** on your Umbrel.
2. Click the **⋮** menu in the top-right corner and select **Community App Stores**.
3. Paste `https://github.com/westara/westara-umbrel` and click **Add**.
4. Open the **Westara** store and install **Westara**.

## Package layout

```text
westara-umbrel/
├── umbrel-app-store.yml      # Community App Store metadata (id: westara)
├── assets/
│   └── icon.png              # 512x512 app icon
└── westara-westara/          # Community App Store package
    ├── umbrel-app.yml
    ├── docker-compose.yml
    ├── exports.sh
    └── data/
        └── postgres/.gitkeep
```

## Secrets & encryption

All six runtime secrets (`POSTGRES_OWNER_PASSWORD`, `CAPTAIN_APP_PASSWORD`, `NEXTAUTH_SECRET`, `CRON_SECRET`, `INTEGRATION_SECRETS_KEY`, and `BOOK_SECRETS_KEY`) are derived deterministically per install via Umbrel's `derive_entropy` in `westara-westara/exports.sh`. Keys never rotate across restarts or updates, keeping encrypted IBANs, account notes, and integration secrets intact.

## Admin accounts & password recovery

Public registration is disabled (`REGISTRATION_ENABLED=false`). See the [Westara self-hosting documentation](https://github.com/westara/westara/blob/main/docs/self-hosting.md) for creating the first administrator account, adding household members, and resetting passwords or 2FA via the app container (`westara-westara_web_1`).

## Backup, restore, and update

- **Backup:** Postgres data lives in `${APP_DATA_DIR}/data/postgres`. For a logical SQL backup:
  ```bash
  docker exec westara-westara_db_1 pg_dump -U westara_owner -d westara --clean --if-exists > westara-backup.sql
  ```
- **Restore:**
  ```bash
  docker stop westara-westara_web_1 westara-westara_cron_1
  docker exec -i westara-westara_db_1 psql -U westara_owner -d westara < westara-backup.sql
  docker start westara-westara_web_1 westara-westara_cron_1
  ```
- **Update:** Update via the Umbrel UI. `prepare-db` automatically applies any new SQL migrations before `web` starts.

## License

AGPL-3.0, matching [westara/westara](https://github.com/westara/westara).
