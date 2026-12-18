# Worked example: a daily scraping tool

**The goal:** every morning, check several public websites for listings that match your clients' criteria, and email a short report.

**The danger:** a website changes, the tool quietly gets nothing, and the report says "no matches". Nobody notices for weeks.

## 1. Setup (day 1)
You paste the setup prompt. The AI asks what you want, then creates:

| Record | What goes in it (example) |
|---|---|
| CONTEXT_BRIEF | Two clients; five public sites; daily report by 8 a.m.; captures include people's names, so they're stored on your computer only and deleted after 90 days |
| DECISIONS | D-001 site terms reviewed and use agreed (date, who); D-002 reports go to you, not straight to clients; D-003 captures are deleted after 90 days |
| SPEC | C-01 "price ≤ $400,000" (field: price; units: USD; test: a known $399,000 listing passes, $401,000 fails); C-02 "within these 4 towns"... |
| RUNBOOK | R-01 scraper for site A; R-02 checks for site A; R-03 known-match control for A; ... R-10 daily report |
| STANDING_ORDERS | "Build until the daily run works for all five sites. Budget: X. Run daily at 6 a.m." |
| OPEN_QUESTIONS | Q-001 "Does 'near the water' mean within 1 mile or 2?" (Default: hold the criterion; flag possible matches for review.) |

## 2. Building (days 1-5)
The AI builds one site at a time (R4.3: a clear goal, done when that site's known-match control passes). For each site it adds the every-run checks from [PIPELINES.md](PIPELINES.md):

| Check | Example |
|---|---|
| Freshness | The newest listing today is from today or yesterday |
| Volume | Site A usually has 40-60 listings; today 3 → **alarm** |
| Field fill | The price field is empty on 30% of rows → **alarm** (the layout changed) |
| Layout fingerprint | The page structure differs from last week's → **alarm** |
| Block page | The page says "Are you a robot?" → **alarm** |
| Known-match control | A listing you know matches must appear and pass → missing = **FAIL** |

Then the AI **proves each check can fail** (R3.1). For example, it feeds in a saved page with the price field removed and shows the fill check fires. The proof goes beside the step in the runbook.

A second AI reviews the code (R4.1), looking for silent-miss paths: errors swallowed, "missing" treated as "no", pagination that stops early.

## 3. The real-world check (day 5)
The tool runs for real, on the live sites, the way it will every morning. You compare its report with a manual check of one site. Only then is it marked real-proven (R14).

## 4. Every day after
At 6 a.m. a scheduled task runs the scrape (R13.5). The report you get:

```text
Daily report, 18 Dec
Done: 5 of 5 sites checked. All checks passed. Known-match controls found on all sites.
Matches: 2 new (details below). Needs review: 1 (missing the size field).
Need from you: none.
Next: weekly golden-set run on Sunday.
```

On a bad day:

```text
Daily report, 19 Dec
PROBLEM: Site C failed its layout check (page structure changed). Site C was NOT searched today.
Done: 4 of 5 sites. Matches: 1 new.
Need from you: nothing. Fixing site C now (runbook R-21); a postmortem will follow.
```

That second report is the whole point. Without the method, it would have said "1 match" and nobody would know site C was blind.

<!-- END OF FILE: docs/EXAMPLE_DAILY_SCRAPER.md -->
