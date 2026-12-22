# Progress

Status: **First release built — all 6 modules (backend + UI) on `main`, deployed (Cloudflare + Render + Supabase).** Now: testing, bug fixing and user acceptance (docs/uat.md). Next release: docs/backlog.md.
UI design canvas: https://claude.ai/artifact/KXtE8vB41BQHR9UAfsQ6UT (24 mobile screens); snapshot in docs/ui-design/module-1/. Tables and backend come after the UI is final.

- [x] Module 1 UI design reviewed (owner comments applied: email-only login + Google, create account, update password, logo + footer on all pages, milk rate page, member DOB/sex/password, team filter)
- [x] Module 1 UI app → `frontend/` (React 18 + Vite + TS + Tailwind), all 24 screens, in-memory store
- [x] Deployed: frontend on Cloudflare Workers, backend on Render, database/auth/storage on Supabase (docs/deploy.md)
- [x] Module 1 table design (tables 1–5, schema v4.2) and Spring Boot backend for Modules 1–4

- [x] Reference site 1 (Farmleo) mapped → docs/reference/farmleo/pages.md, incl. all popups
- [x] Alert requirements captured → docs/requirements/alerts.md
- [x] Reference site 2 (DairyMate) mapped → docs/reference/dairymate/pages.md
- [x] Draft schema v3 (30 tables)
- [x] Consolidated schema v4 (13 tables) → docs/schema.md; coverage → docs/requirements/coverage.md
- [x] Draft API v3 → docs/api.md
- [x] Owner: keep all requirements (procurement, barn THI, etc.)
- [x] Module 0 (part) — owner approved tables 1–5 (schema v4.2) for Modules 1–4
- [ ] Module 0 (rest) — tables 6–13 and open questions in alerts.md
- [x] Module 1 — scaffolding: `/backend` Maven project, Flyway V1, Supabase JWT, `GET /me`, problem+json errors, Swagger, CI
- [x] Module 2 — farms, settings, my profile and preferences, team members with owner-set password or email invite
- [x] Module 3 — animals: add/edit, filters, status and exit, tag lookup, parents by id or tag, photos (Supabase Storage), CSV template/import/export
- [x] Module 4 — groups: add/edit/delete, set animals, manager, animal counts
- [ ] api.md: Modules 5–15 rows still drafts
- [x] Frontend: in-memory store replaced with API calls + Supabase sign-in (checked end to end in a browser)
- [ ] Open: Google sign-in (needs Google OAuth in Supabase); milk/flags/days-in-milk fields wait for later modules
- [x] Daily records backend (Canvas 2): Flyway V3 (`contact`, `production_record`, `farm_event`, `farm.milk_grading`); contacts; milk day/trend/grades/herd sheet/one cow/sales with withdrawal check; expected yield by lactation day and A–D grade rules; weight/height/BCS with gain per day; health records, batch, follow-ups, withdrawals. Contract: docs/api-daily-records.md. 69 backend tests pass.
- [x] Breeding & calves backend (Canvas 3): Flyway V4 (`breeding_record`, `item`, `item_txn`, `animal.lactation_number`, `farm.breeding_settings`); breeding settings; status per female (open/served/pregnant/overdue, days open, missed heats, failed services, spend, keep-or-sell suggestion); overview + 14-day calendar; heat watch; breeding history by lactation; heats; services with AI technician/bull fees and semen straws from stock; pregnancy checks; calving (creates calves, starts the new lactation, retained placenta → health follow-up); colostrum; semen stock; calves list, feeding (one calf or group sheet); family tree, mate check, next free tag. Contract: docs/api-breeding.md. 82 backend tests pass.
- [x] Feed & ration backend (Canvas 4): Flyway V5 (`feed_formula`, `feed_formula_line`, `ration_rule`, feed columns on `item_txn`); feed items with nutrients, max inclusion, exclusion, reorder level, lead time and supplier; stock by purchase, harvest and adjustment; feeding sheet per session for the farm, a group or an animal (plan vs actual, warnings); concentrate formulas (cost/kg, nutrients vs target, excluded blocked, over-max warned), batch preview and preparation (ingredients out, mix in, mix cost); ration per animal (body weight source, milk yesterday, lactation stage limits, concentrate cap, nutrient check), ration summary, farm feed need with shortfalls; ration rules with effective dates. Breeding: pregnancy check at least `pdMinDays` (28) after service. Contract: docs/api-feed.md. 88 backend tests pass.
- [x] Feed purchases posted to Finance (Canvas 5)
- [x] Procurement notes from feed shortfalls (Canvas 5) and procurement alerts (Canvas 6)
- [x] Money & team backend (Canvas 5): Flyway V6 (`finance_entry`, `attendance`, `procurement_note`, service columns on `item_txn`) and V6.1 backfill; automatic finance entries kept in step with milk sales, purchases (feed, semen, procurement), health costs, breeding fees and pregnancy checks, animal purchase/sale prices and equipment services; finance summary (margin, pending, categories), manual entries, P&L for the farm and per animal (head-day feed split); workers, weekly attendance, wages due (daily/monthly, leave allowance, advances) and payments; equipment with service schedule; procurement notes with low-stock suggestions, order, receive and plan-from-feed-need. All owner only. Contract: docs/api-money.md. 95 backend tests pass.
- [x] Home, alerts & reports backend (Canvas 6): Flyway V7 (`alert`, `health_schedule`, `checklist_task`, `checklist_tick`, `farm.alert_rules`, `animal.cull_keep_until`); alert engine with 23 rules (reproduction, calves, health incl. deworming/vaccination schedules, milk, feed, finance & operations), daily 05:00 job + refresh + lazy refresh, auto-close when resolved, worker visibility; reminders with repeat, done/dismiss/snooze; alert rules editor (shared numbers written to breeding settings, milk grading and farm settings); health schedules with defaults; home by role; daily checklist (auto ticks from milk, feeding and barn readings; custom tasks); barn readings with THI; reports summary + JSON/CSV (milk, cows, breeding, feed, health, P&L); cull advisor (score, verdict, keep 90 d, mark dry); compare cows. Contract: docs/api-home-alerts.md. 104 backend tests pass.
- [x] Feed: ration switched to TMR (dry-matter based) — DMI by stage/age, DM shares per category, concentrate by milk or DMI, optional fixed-kg green items (hydroponic, azolla), water. 106 backend tests pass.
- [x] Ration rule screen: water base input removed (shown as an example line), "DMI share" → "TMR share", step-by-step DMI example, green/dry rows show item DM % from Feed Master + Share % with mix DM % and per-item kg for the example cow. UI only.
- [x] Claude Code setup: CLAUDE.md, .claude/settings.json, slash commands /plan, /check, /wrap-up.
- [x] Feed: BIS grade check for concentrate formulas (IS 2052:2023 Type I / II, dry-basis limits incl. moisture, Ca, P, aflatoxin B1); feed items gain fat, fibre, acid insoluble ash and aflatoxin; "Excluded" toggle replaced by max inclusion 0 %. Typical as-fed values filled for farm 1 ingredients (aflatoxin left blank — needs a lab or supplier figure). 109 backend tests pass.
- [x] Feed: "Mix" shown as "Mix targets" (nutrients only, merged "Nutrients per 100 kg" panel on every feed item); formulas compare all 9 nutrients against the chosen Mix targets item (±10 %); Mix targets filter chip on stock. Type I/II mix targets filled from BIS limits at 89 % DM.
- [x] Milk rate & margins: feeding times — morning/evening TMR delivery (default 1 h after each milking) and 3 feed push-ups (09:00, 13:00, 21:00) in farm settings; Home Feeding AM/PM due times now use the TMR times (PM was 90 min before evening milking). Milking & feeding notes card (summer 40/60 split, 9 PM push-up, morning bunk leftover check). Margin alert slider locked until Edit is tapped (no accidental changes while scrolling). Page renamed "Milking & Feeding Margins"; paid leave days per month moved to Farm profile (owner only).
- [x] Bottom nav: Home · Milk · + · Feed · More (alert badge on More). More: Herd under Records; Alerts under Alerts & tasks (shown to workers too, rule/schedule/checklist rows owner only). Farm pick and unknown routes land on Home.
- [x] Fix: Daily checklist "Check heat stress" → Open now opens the barn reading sheet in place (was sending users to Home).
- [x] Navigation: main menu on every farm screen except forms (form list in `App.tsx`, shown by `Screen`); back/✕ go to the previous screen (fallback to the page's own target when opened directly); saves and deletes replace the form in history; every popup (`Sheet`) has a ✕.
- [x] Deploy fix (29 Oct 2026): Cloudflare Workers Builds failed for 437ea8a, ef9a537 and 1bc2cb9 while GitHub CI passed — the build was fine; `wrangler deploy` failed on the asset upload API call (`assets-upload-session`, code 10013, Cloudflare-side). No code change; redeployed with an empty commit (f2cf097), build passed.
- [x] Fix (29 Oct 2026): animal profile no longer shows "Coming in a later module" — Milk and Breeding tabs are hidden for male animals (calves, bulls); the Breeding quick button on a male explains that breeding records are kept for females. UI only.
- [x] Maintenance (Dec 2026): RLS on all tables (V11); keep-awake job for Render (Supabase Cron); nightly encrypted DB backup (GitHub Actions). Setup and restore: maintenance/README.md. Fix: "date can't be in the future" checks now use India time (servers run on UTC, so today's date was rejected from midnight to 05:30). 115 backend tests pass. Open: owner adds the two backup secrets and runs a test restore.
- [ ] Next release items → docs/backlog.md

## Branches
- `main` only (design docs, `frontend/`, `backend/`); pushes to `main` deploy both apps.

## Decisions
- DB: Supabase Postgres; access only through Spring Boot; RLS on for all tables with no policies, so the public Data API sees nothing (V11, Dec 2026); roles in Spring Security.
- Auth: Supabase Auth JWT, validated by Spring as OAuth 2.0 resource server.
- Roles per farm: OWNER, WORKER. Workers see health + feeding alerts only.
- Multi-farm: farm_id on every business table; API under /farms/{farmId}.
- Species: all six. Currency INR only; units kg and litres only.
- Milk: both per-animal and farm-total entries.
- Deployment: OpenShift later, not now.
- Auth: email + password and Google sign-in (no phone OTP).
- Worker logins: both owner-set password and email invite (owner's choice per member).
- Backend: Spring Boot 4.1 (Spring Framework 7, Jackson 3, Hibernate 7), owner request.
- JWT: checked against the project's JWKS; legacy HS256 secret supported via SUPABASE_JWT_SECRET.
- Margin alert: total margin below X % (default 30 %), weekly; milking times stored in farm settings.
- Reference sites are functional references only (text notes, no screenshots); UI is our own design.
- All records are saved online immediately; no offline mode or later sync.
- Team members: owners set member passwords manually; no invites.
- Hosting: frontend on Cloudflare Workers (static assets, free); backend on Render free (sleeps after 15 min, 512 MB); OpenShift remains the long-term target.
- Concentrate quality: IS 2052:2023 Type I and II only (Type III removed by BIS in 2021); a formula picks its grade. Max inclusion 0 % = excluded.
- Formula editor: ingredient lines are added as Concentrate or Mineral (dropdown limited to that category); "Custom mix" makes nutrient targets editable for comparison only (not saved). Stock on hand chips: Reorder items (default, replaces All), Green, Dry, Concentrate, Mineral, Mix targets — each with a count. Mix targets items now show everything like other items (stock tiles, Buy, Prepare batch, Adjust ±, cost, use limits, reorder, supplier) and can be bought on Buy feed; stock = batches + purchases ± adjustments − feeding; no harvest/add-stock for a mix (Oct 2026).
- Ration rule page (Oct 2026): panel is "Concentrate" only — water inputs and water example removed (saved water values still used on the plan); Concentrate item lists Mix targets only, starting with "Choose" (empty = first mix item).
- Ration planner (Oct 2026): TMR, so no feeding-time text (6 AM / after milking / session split) on the plan; concentrate ingredients collapsed by default; Total fresh feed and DMI shown as two explained tiles; milk tile reads "Day N since calving · <stage> lactation".
- Responsive layout (Oct 2026, branch `responsive`): tablet 720 px column, wide screens (dashboards, lists, reports) 1040 px on laptops, forms stay 720 px; Home tiles/More 4 across and tasks | herd lists side by side on laptops; Herd cards 2–3 across; bottom nav → left rail on desktop; sheets and dialogs centred on tablet+.
- Feeding groups (Oct 2026): 10 groups — Fresh, Early, Mid, Late, Close-up, Steaming-up, Dry & mature heifers, Growing heifers, Calves, Bulls — calculated daily, one ration rule each (V8 copied MILKING/DRY rules). For shed identification and feed management; pens are grouped offline, no pen names or move list in the app. Heifer maturity uses the breeding settings (first service age/weight).

- Log feeding matches the ration planner (Oct 2026): "Group" = feeding group (same as planner "By group"), stored in `item_txn.feed_group` (V9); AM + PM planned = day plan (PM takes the rounding rest); ration parts with no item picked (e.g. Calves/Bulls green and dry) show as a planned-only line so Whole farm / Animal totals match. Farm feed need: concentrate ingredients collapsed by default. 113 backend tests pass.
- Milk screens (Oct 2026): milking sheet groups by lactation stage (All / Fresh / Early / Mid / Late, from days in milk) in Fresh→Late panels; top tiles show saved totals, bottom bar live. A milk sale for a session (or whole day) locks that session's milk log on the sheet and one-cow page (backend 409, no owner override). One cow: date first; Morning/Evening ticks choose which sessions are saved and graded. Per-session grade = session litres vs half the expected day (`/milk/grades?session=`), shown under Morning/Evening on Milk home. Milk home chart: 7 d / 30 d / Month (avg L/day per month, last 12 months) / Custom ≤ 1 year, tap/hover tooltip; range shows total yield, withdrawal litres and grade counts; Quality (30 d) panel removed. Sale page: Morning/Evening only, Whole day only when both logged and neither sold alone (backend rejects mixing); Manure/Other have no session; product/date/session in the URL; list rows open that record; Finance "Added automatically from" opens the exact sale.
- Milk & money follow-ups (Oct 2026): Other produce sale = No. of units × Unit price − Discount (V10 `discount` column; Finance gets the net). Milk home cow table: Expected column + farm expected total; no-grade reason in red per row. One cow: Morning/Evening pre-filled from her last values when the date has nothing saved. Home (owner): Today feed cost (fed × item cost), milk sale income, milk − feed margin, other income − other (non-feed) expenses; each opens /money/trend/:kind with 7 d / 30 d / 12 months / custom ≤ 1 year (`GET /finance/daily`). Shared chart + range picker in components/charts.tsx, data/charts.ts. 115 backend tests pass.

## Notes / blockers
- `V6_1__Finance_backfill` (Java migration) runs `FinanceSql.statements()` on a fresh DB, before later migrations: that SQL must only use columns that exist at V6 (e.g. not `production_record.discount`, V10). Run tests on an empty database before pushing a schema change.
- Before first deploy: create the private `animal-photos` bucket and keep email confirmation on (see backend/README.md).
- Cloudflare deploy failing with GitHub CI green: open the build log (Workers & Pages → dairy-farm-system → Deployments). Code 10013 on `assets-upload-session` is Cloudflare-side: Retry build or push an empty commit; if it keeps failing, renew the API token under Settings → Build, then try `npx wrangler deploy` from `frontend/` (docs/deploy.md).
- Tests use Testcontainers in CI; locally they can use an existing Postgres via `TEST_DATABASE_URL`.
