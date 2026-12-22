-- Row-level security on every business table, with no policies: Supabase's public Data API (anon / authenticated)
-- sees nothing. The backend connects as the table owner, so it is not affected.
-- flyway_schema_history is left out because Flyway holds it while migrating; see maintenance/README.md.
DO $$
DECLARE t record;
BEGIN
    FOR t IN SELECT c.relname FROM pg_class c
             WHERE c.relnamespace = current_schema()::regnamespace AND c.relkind = 'r'
               AND c.relname <> 'flyway_schema_history' AND NOT c.relrowsecurity
    LOOP
        EXECUTE format('ALTER TABLE %I ENABLE ROW LEVEL SECURITY', t.relname);
    END LOOP;
END $$;
