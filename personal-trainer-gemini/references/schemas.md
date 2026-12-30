# Workbook Schema and Record Access

This document defines where the athlete's record lives, how to reach it, its exact layout, and how to read and write it. The whole record — profile, program, log, measurements, and this skill's learnings — lives in one Google Sheets workbook. Every read and write in this skill goes through the procedures below.

---

## Connection Resolution

Resolve the connection once at session start, before routing any request.

```mermaid
flowchart TB
  S[Session start] --> C{Google Drive tool<br/>callable this turn?}
  C -->|yes| F{Search Drive for<br/>'Personal Trainer Record'}
  F -->|one match| R[Connector mode:<br/>read and write the workbook]
  F -->|several| M[List matches, ask which]
  F -->|none| N[Ask once: record under another<br/>title, or starting fresh?]
  C -->|no, or a call fails| A{Workbook attached?}
  A -->|yes| T[Attachment mode:<br/>read; writes become update blocks]
  A -->|no| U[One message: re-send with @Google Drive,<br/>or attach the sheet]
```

1. **Check the connector.** Determine whether a Google Drive tool can be called this turn, such as when the user's message includes `@Google Drive`. Ask no question about folders, directories, or file paths: the workbook is the only store.
2. **Find the workbook.** Search Drive for a spreadsheet titled exactly `Personal Trainer Record`.
    - **One match**: connector mode. Read it per Reading below.
    - **Several matches**: list each with its title, last-modified date, and link, and ask which to use. Write nothing until the user answers.
    - **No match**: ask once: "I don't see a sheet titled 'Personal Trainer Record' in your Drive. Is your training record under another name (tell me the name or attach it), or are we starting fresh?" A new athlete goes to onboarding (`references/onboarding.md`).
3. **Connector unreachable.** When no Drive tool is callable, or a Drive call fails, send one message that says the record can't be reached from this chat and offers two fixes: re-send the request with `@Google Drive` (Gemini skills reach Google apps only when Keep Activity is turned on), or attach the `Personal Trainer Record` sheet and continue from it. End the turn, unless the request needs no record — a general exercise-science question is answered directly.
4. **Attachment mode.** When the user attaches the workbook:
    - Read every tab from the attachment as it appears in the conversation. Never read it through the code tool: the code sandbox receives only the first tab, as a CSV.
    - Apply the Header Check below.
    - The attachment is a read-only snapshot. Every write point produces a Sheet Update Block (below); never say anything was saved.
    - If the connector becomes reachable later in the session, switch to connector mode against the Drive copy and say so in one line.
5. **Announce the mode** in one line the first time the session touches the record — for example, "Your training record is the 'Personal Trainer Record' sheet in your Drive" or "I'm working from the copy you attached, so I'll give you rows to paste back into the sheet."
6. **Scope of access.** Read and write only the resolved workbook. Never open, create, or change any other Drive file.

---

## Workbook Layout

One spreadsheet titled exactly `Personal Trainer Record`, holding these ten tabs in this order. Row 1 of each tab is its header row, exactly as listed; each later row is one record.

| Tab | Header row (row 1) | Shape |
|---|---|---|
| `meta` | `key`, `value` | key/value |
| `profile` | `section`, `field`, `value` | key/value |
| `goals` | `goal`, `target_date`, `priority` | row set |
| `contraindications` | `movement_pattern`, `reason`, `severity` | row set |
| `program` | `field`, `value` | key/value |
| `week_template` | `day`, `modality`, `focus`, `notes` | row set |
| `log` | `date`, `modality`, `planned`, `actual`, `rir_or_rpe`, `notes` | append-only |
| `block_summaries` | `block_name`, `date_range`, `summary` | append-only |
| `measurements` | `date`, `metric`, `value` | append-only |
| `learnings` | `id`, `title`, `target`, `kind`, `observation`, `evidence`, `proposed_change`, `status`, `recurrences`, `first_seen`, `last_seen` | append-only, rows updated in place |

### `meta`

| key | value (example) | Meaning |
|---|---|---|
| `schema_version` | `1` | Layout version of this document |
| `skill` | `personal-trainer-gemini` | The skill that owns the workbook |
| `created` | `2026-01-15` | Onboarding close |
| `profile_updated` | `2026-01-15` | Last change to `profile`, `goals`, or `contraindications` |
| `last_write` | `2026-02-03` | Last successful write point; drives the Unapplied-Update Check |

### `profile`

One row per field, in this order:

| section | fields |
|---|---|
| `identity` | `name`, `age`, `sex`, `training_age_years` |
| `history` | `background`, `current_capacity` |
| `equipment` | `access`, `home_backup` |
| `schedule` | `days_per_week`, `session_length_minutes`, `fixed_days` |
| `preferences` | `likes`, `dislikes`, `modalities_of_interest` |
| `medical_screen` | `conditions`, `medications`, `injuries`, `surgeries`, `pregnancy`, `cardiac_flags`, `last_screened` |

Example rows:

| section | field | value |
|---|---|---|
| identity | name | Alex |
| identity | age | 34 |
| schedule | fixed_days | Mon, Tue, Thu, Sat |
| medical_screen | injuries | Right shoulder impingement, resolved 2024, occasional stiffness overhead |
| medical_screen | last_screened | 2026-01-15 |

- `medical_screen.last_screened` is the field block review checks for staleness.

### `goals`

| goal | target_date | priority |
|---|---|---|
| General strength and a first pull-up | 2026-07-01 | primary |
| Improve 5k time | | secondary |

- `priority` is `primary` or `secondary`.

### `contraindications`

| movement_pattern | reason | severity |
|---|---|---|
| Heavy overhead pressing | History of right shoulder impingement | caution |

- Derived from the `medical_screen` rows per `references/safety.md`, never restated from them. This is the tab programming checks every prescribed movement against.
- `severity` is `caution` (modify and monitor) or `hard` (exclude entirely).

### `program`

| field | value |
|---|---|
| name | Block 3 — strength base |
| start_date | 2026-01-15 |
| end_date | 2026-02-26 |
| goal_focus | General strength and a first pull-up |
| current_week | 3 |

### `week_template`

| day | modality | focus | notes |
|---|---|---|---|
| Mon | strength | Lower body — squat pattern | |
| Tue | endurance | Zone 2 run 30min | |
| Thu | strength | Upper body — press/pull | Watch overhead volume per contraindication |
| Sat | hiit | Intervals 6x400m | Placed 48h after Thu upper session |

- The standing weekly allocation this block programs against; every single-session request is checked against it (Integrated Weekly Load Management pattern).
- Reshaped in full at block review. Session-level autoregulation never edits it; it adjusts the next session's prescribed loads instead.

### `log`

| date | modality | planned | actual | rir_or_rpe | notes |
|---|---|---|---|---|---|
| 2026-02-01 | strength | Squat 5x5 @185 | Squat 5x5 @185 | RIR 3 | Felt strong |
| 2026-02-03 | endurance | Zone 2 run 30min | Zone 2 run 28min | RPE 5 | Cut short - time |

- Holds only the current block's rows. Block review moves the finished block into `block_summaries` and deletes its rows here, so reading `log` whole is the bounded session window.

### `block_summaries`

| block_name | date_range | summary |
|---|---|---|
| Block 2 — hypertrophy | 2025-12-04..2026-01-14 | Squat 155->185x5, deadlift 205->225x5, 1 missed session (illness wk3), no pain reported |

- One row per finished block. Preserves trend (start->end numbers), adherence (missed sessions), and any flagged pain or symptoms — not set-by-set detail.

### `measurements`

| date | metric | value |
|---|---|---|
| 2026-01-15 | bodyweight_lb | 142 |
| 2026-01-15 | squat_1rm_est_lb | 205 |
| 2026-02-01 | bodyweight_lb | 141 |

- Free-form `metric` names, so any tracked marker (bodyweight, estimated 1RMs, 5k time, resting HR) fits the same tab.
- Read whole, or filtered by `metric` for a trend question; it stays small enough that it needs no compression.

### `learnings`

The memory bank defined in `references/learnings.md`, one row per entry.

### Value Rules

- Dates are `YYYY-MM-DD` text; a date range is `YYYY-MM-DD..YYYY-MM-DD`.
- `learnings.status` is `candidate`, `confirmed`, `stale`, or `promoted-pending`.
- `learnings.evidence` holds one or more `YYYY-MM-DD - <citation>` items separated by ` || `.
- No cell contains a tab or a line break, so any row can travel as one line of a Sheet Update Block.

---

## Header Check

On every read, compare row 1 of each tab the turn uses with the Workbook Layout.

- **Match**: proceed.
- **Missing tab, or a header that is renamed, reordered, added, or removed**: write nothing to that tab. Name the difference to the user and offer to repair it; a repair changes the user's file, so make it only on their yes.
- **Extra tabs** not in the layout: ignore them. Never edit or delete them.
- **Newer schema**: when `meta.schema_version` is greater than `1`, read only, and tell the user the workbook was written by a newer version of this skill.

---

## Reading

1. **Session read**: before routing any request, read `meta`, `profile`, `goals`, `contraindications`, `program`, `week_template`, and `log`.
2. **Bounded history**: read `block_summaries` only for a trend question or a block review. Never reconstruct past blocks from anything else.
3. **Measurements**: read whole, or filtered by `metric` for a trend question.
4. **Learnings**: read per the Reading section of `references/learnings.md`.
5. **Unapplied-Update Check**: in attachment mode, or when the user says they are continuing from a session that gave them a Sheet Update Block, compare `meta.last_write` with the latest session the athlete reports as already logged. When `last_write` is older, say the last update may not have been pasted in, and offer to rebuild it from what they report.

---

## Write Points

Persist at each of these:

| Write point | Tabs written |
|---|---|
| Onboarding close | all ten (creation), with `log` and `learnings` holding only headers |
| Logged workout report | `log`, `meta` |
| Profile change raised in conversation | `profile`, `goals` or `contraindications` as affected, `meta` |
| New measurement | `measurements`, `meta` |
| Block-review triad | `program`, `week_template`, `profile`, `contraindications`, `block_summaries`, `log`, `meta` |
| Learnings capture | `learnings` (and `meta` only when another write point runs in the same turn) |

Every write point except a learnings capture on its own sets `meta.last_write` to today. A change to `profile`, `goals`, or `contraindications` also sets `meta.profile_updated`.

---

## Writing in Connector Mode

1. **Append** (`log`, `block_summaries`, `measurements`, new `learnings` rows): read the tab to find its last non-empty row, write the new rows to the rows after it starting in column A, then read the written range back and confirm it matches. The connector has no native append, so the read before the write is what keeps an existing row from being overwritten.
2. **Key/value update** (`meta`, `profile`, `program`): find the row by `key`, by `section` and `field`, or by `field`; overwrite its `value` cell; read it back. Add a row only for a key the layout lists that is missing.
3. **Row-set replace** (`goals`, `contraindications`, `week_template`): write the new rows from row 2 down, delete any rows left below them, then read the tab back and confirm it holds exactly the new set.
4. **Learnings update**: find the row by `id`, overwrite it in place, read it back.
5. **Batching**: send each write point's edits in as few calls as the connector allows; the block-review triad goes together.
6. **Saved means verified**: tell the user something is saved only after its read-back matches. When a write or read-back fails, name the tab that didn't save and give that tab's part of a Sheet Update Block.

### Creating the Workbook

At onboarding close in connector mode, when no workbook exists:

1. Create a spreadsheet titled exactly `Personal Trainer Record`.
2. Create the ten tabs in layout order, renaming the default first tab to `meta`, and write each header row.
3. Write the onboarding data per the Write Points table, then read every tab's header and data back.
4. Tell the user once, with the sheet's link, that this sheet is their training record and that the skill reads and writes it each session.

### Block-Review Log Compression

1. Append the finished block's summary row to `block_summaries` and read it back.
2. Only after step 1 is verified, delete that block's rows from `log`, then confirm `log` holds only its header row and any rows dated on or after the new block's `start_date`.

The order is fixed: a failure between the steps leaves the block's data in `log`, never lost.

---

## Sheet Update Block

The write path in attachment mode, and the fallback for any connector write that fails. It gives the user rows to paste into the sheet themselves.

````
# Sheet update - Personal Trainer Record - 2026-02-03

## APPEND to `log` (click the first empty cell in column A, paste)
2026-02-03	endurance	Zone 2 run 30min	Zone 2 run 28min	RPE 5	Cut short - time

## REPLACE `meta` (click A2, paste over the existing rows)
schema_version	1
skill	personal-trainer-gemini
created	2026-01-15
profile_updated	2026-01-15
last_write	2026-02-03
````

- **One fenced block**, headed `# Sheet update - Personal Trainer Record - <today>`, with one section per changed tab, in layout order, and a `REPLACE meta` section always last.
- **Separators**: columns are separated by real tab characters, never spaces or commas, so a paste splits into cells. Header rows are left out, except in a creation block.
- **APPEND** applies to `log`, `block_summaries`, `measurements`, and new `learnings` rows: only the new rows.
- **REPLACE** applies to every other tab and carries the tab's complete data rows after the change, never only the changed rows, so the user never has to find a row by hand. Its instruction reads "select row 2 to the last row, delete rows, click A2, paste" for a row set, and "click A2, paste over the existing rows" for a key/value tab.
- A change to an existing `learnings` row uses `REPLACE learnings`. Block-review log compression uses `REPLACE log`, carrying the new block's rows (usually none).
- **Closing line**: end the reply with one line saying the update isn't saved until it's pasted into the sheet, and that the next session checks `last_write` to catch a missed paste.

### Creation Block

When a new athlete finishes onboarding with no workbook and no reachable connector, give a creation block in place of an update block:

1. One sentence: create a Google Sheets spreadsheet titled exactly `Personal Trainer Record` with ten tabs named `meta`, `profile`, `goals`, `contraindications`, `program`, `week_template`, `log`, `block_summaries`, `measurements`, `learnings`, in that order.
2. One `REPLACE` section per tab, each starting with that tab's header row, followed by its onboarding data. `log`, `block_summaries`, and `learnings` hold only the header row; `measurements` holds the baseline rows.
3. One line recommending `@Google Drive` next session, so later updates are written directly.
