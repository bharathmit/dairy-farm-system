# Maintenance

| Job | Where it runs | When (India time) | File |
|---|---|---|---|
| Keep backend awake | Supabase Cron → Render `/actuator/health` | every 10 min, 03:30–23:20 | `keep-awake.sql` |
| Clean cron history | Supabase Cron | weekly | `keep-awake.sql` |
| DB backup | GitHub Actions | nightly, 00:47 | `backup.sh`, `.github/workflows/db-backup.yml` |

## Sleeping
- **Frontend (Cloudflare):** static files, never sleeps. Nothing to do.
- **Backend (Render free):** sleeps after 15 idle minutes; the keep-awake job prevents it during farm hours. It uses
  about 620 of the 750 free hours a month, shared with any other free Render service in the workspace.
- **Database (Supabase free):** may pause after a week of low activity. The backend health check and the nightly
  backup both use the database, which should help, but only a paid plan guarantees no pause. Watch for Supabase's
  warning email. If paused: Supabase dashboard → project → **Restore**. The jobs then carry on by themselves.

Check the keep-awake job (Supabase → SQL Editor):

```sql
select status_code, error_msg, created from net._http_response order by created desc limit 5;  -- expect 200
```

While the backend is asleep or waking, a call may show 429 or a timeout; the next one, 10 minutes later, should be 200.

Backend address changed? Edit the URL in `keep-awake.sql` and run the file again.
Stop it: `select cron.unschedule('keep-render-awake');`

## Backup: one-time setup
GitHub → repo → **Settings → Secrets and variables → Actions → New repository secret**:

| Secret | Value |
|---|---|
| `BACKUP_DB_URL` | Supabase → **Connect** → **Session pooler** URI with the real password (URL-encode special characters) |
| `BACKUP_PASSPHRASE` | A random passphrase, 24+ characters (`openssl rand -base64 32`) |

Keep the passphrase in a password manager too: **without it no backup can be opened**, and GitHub never shows it again.
Then **Actions → DB backup → Run workflow** and check it turns green.

- Contents: farm data (`public`) and logins (`auth`). Animal photos (Supabase Storage) are not included.
- Kept: daily 30 days; 1st of the month 90 days (GitHub's limit for a public repo). Download one now and then to
  keep it longer.
- This repo is public, so signed-in GitHub users can download the backup files. They are AES-256 encrypted; never
  commit or upload an unencrypted dump.

## Restore
Needs gpg and PostgreSQL 17 client tools. Download the file from the workflow run (**Artifacts**), unzip, then:

```bash
gpg --decrypt --output dairy.dump dairy-daily-YYYY-MM-DD.dump.gpg
```

**Test restore** into an empty local database (do this once now, then every few months):

```bash
createdb restore_test
pg_restore --exit-on-error --clean --if-exists --no-owner --no-privileges --schema=public --dbname=restore_test dairy.dump
psql restore_test -c "select count(*) from animal"
```

**Real restore:** restore into a new Supabase project, never straight over the live one. Restore `public` as above
using the new project's URL, then run `alter table flyway_schema_history enable row level security;` and
`keep-awake.sql`. Logins: load `auth.users` and `auth.identities` only (`--data-only --schema=auth --table=users
--table=identities`). Then point Render and `frontend/.env` at the new project. Only the local test restore above has been tried so far; the real restore has not.
Delete `dairy.dump` afterwards; it is not encrypted.
