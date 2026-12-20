# Yaadein — Hidden in Plain Sight

A Flutter + Serverpod app for discovering and pinning sourced, multilingual (`EN` / `HI` / `TE`) place stories and **Then & Now** comparisons.

## Structure
- `yaadein_server/` — Serverpod backend, `.spy.yaml` models, endpoints, migrations, and integration tests
- `yaadein_client/` — Generated Serverpod RPC client (never hand-edit)
- `yaadein_flutter/` — Flutter app (`lib/core/`, `lib/providers/`, `lib/widgets/`, `lib/features/`)

## Secrets

No secret values or API keys are committed to this repository, and no secrets are ever loaded in `yaadein_flutter`.

### Server Secret Keys
`yaadein_server/config/passwords.yaml` uses these Serverpod key names (by run mode: `development`, `test`, `staging`, `production`):
- `database` — PostgreSQL password
- `redis` — Redis password (`development`, `test`)
- `serviceSecret` — internal Serverpod service protocol secret (`development`, `staging`, `production`)
- `jwtHmacSha512PrivateKey` — JWT signing private key
- `jwtRefreshTokenHashPepper` — JWT refresh token hash pepper
- `emailSecretHashPepper` — default template pepper (email login is disabled in Yaadein)

Yaadein currently uses **zero** third-party API keys (OpenStreetMap and Wikimedia Commons assets require no keys).

### Local Setup
1. Copy `yaadein_server/config/passwords.example.yaml` to `yaadein_server/config/passwords.yaml` and replace `"REPLACE_ME"` with local values (or let `Serverpod App Studio` / `serverpod create` generate it).
2. Optionally copy `.env.example` to `.env` at the repo root for non-Serverpod server environment variables, or export `SERVERPOD_PASSWORD_<name>` environment variables (for example, `SERVERPOD_PASSWORD_database`).

### Production (Serverpod Cloud)
Set production secrets on Serverpod Cloud using the Serverpod Cloud CLI (never commit them):

```sh
serverpod cloud password set <NAME>
```

## Sample Data

The campus stories around **CMR Technical Campus** (labelled with a **Sample** badge and source `"Sample story for demo"`) are fictional, opinion-style demo samples seeded automatically on server startup from `yaadein_server/assets/sample_media/`.

To delete all sample memories in one step, run from `yaadein_server/`:

```sh
dart run bin/delete_sample_data.dart
```

(Or call `deleteAllSampleMemories(session)` on the server.)
