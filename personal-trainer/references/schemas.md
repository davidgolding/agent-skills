# Data Schemas

This document defines the TOON shape of the four persistent documents. TOON is indentation-based key:value notation; arrays of uniform objects use the compact tabular form `name[N]{col1,col2,...}:` followed by one comma-separated row per item.

All four documents live together in one store, chosen once per session by the storage-mode resolution below. The TOON shapes in this file are the single schema for every mode: the Workspace record and the hand-off carry the same content in the same columns.

---

## Storage-Mode Resolution

Resolve the storage mode once at session start, before any question about where data lives, and use it for every read and write of the four documents.

```mermaid
flowchart TB
  S[Session start] --> P{Host keeps files<br/>between conversations?}
  P -->|yes| D[Disk mode:<br/>Directory Resolution]
  P -->|no| W{Workspace Doc and Sheet<br/>found by exact title?}
  W -->|yes| R[Workspace mode:<br/>read from Doc and Sheet]
  W -->|no| Q[Ask once: supply an existing<br/>record, or onboard as new]
  R --> X[Coach the session]
  Q --> X
  X --> V{Write point reached}
  V --> T{Workspace write<br/>succeeds?}
  T -->|yes| OK[Doc and Sheet updated]
  T -->|no| H[Full-record hand-off]
```

1. **Identify the host.** Classify it per the Host Check in `references/learnings.md`, once per session: a coding harness uses disk mode, and a web host uses web mode and asks no directory question, since a directory there cannot persist anything.
2. **Announce the mode** in one line the first time the session touches the record — for example, "Your training record lives in the Google Doc and Sheet named below" or "No Workspace write access here, so I'll hand back your full record to save at the end of each update." In Workspace mode, when the run also creates the learnings Doc, name it in the same announcement, which gives the one-time notice in Web Storage step 3 of `references/learnings.md`.
3. **Disk mode** follows Directory Resolution below, unchanged from earlier versions of this skill.
4. **Web mode** reads the Workspace record (below) through the platform's Google Workspace connector. When a write-capable connector is present, it is Workspace mode; when the record cannot be written, every write point produces the full-record hand-off (below) in its place.

### Directory Resolution (disk mode)

These instructions name no path. The storage location comes from the environment or from the user:

1. **A path supplied by the agent environment** — a directory recorded in the environment's own settings or project instructions. This wins whenever it exists.
2. **A path the user named** — in this conversation, or in a prior session this conversation can still see.
3. **Ask** — when neither is available, ask the user where the training data lives, or where it should live, before reading or writing anything.

Resolution ending in a question is the normal case on first contact in disk mode, not a failure. Asking costs one turn; guessing a path risks reading an empty directory, reporting no profile, and re-onboarding an athlete whose data sits somewhere this session was never told about. Once the directory is resolved, state it plainly the first time a file is written, per the Transparent Data Ownership principle.

### Finding the Record (web mode)

1. Look up the Workspace Doc and Sheet by their exact titles. When both are found, read the profile and program from the Doc and the current block's rows from the Sheet.
2. When the user supplies a hand-off block or a saved record file at session start, read it as the record; it takes precedence over a Workspace copy older than its `saved` date.
3. When nothing is found, ask once: "Do you have a saved training record to share (a Drive file, an upload, or pasted text), or are we starting fresh?" A new athlete goes to onboarding; an existing athlete supplies the record and the session continues from it.
4. On Gemini, when Connected Apps are unavailable to the skill, tell the user once that skills reach Google Workspace only with Keep Activity turned on, then continue in hand-off mode.

---

## Workspace Record (web mode)

Two files, each found and written by its exact title. Name both titles to the user the first time either is written.

### Doc: `Personal Trainer Profile and Program`

Two sections under the level-1 headings `profile.toon` and `program.toon`, each holding that document's TOON content verbatim, in plain text exactly as specified below. Rewrite a section in full whenever it changes; a section is one document, never patched line by line.

### Sheet: `Personal Trainer Log`

Three tabs, each mirroring one TOON table. Row 1 of each tab holds the header names exactly as listed; each later row is one TOON row.

| Tab | Mirrors | Header row |
|---|---|---|
| `entries` | `log.toon` `entries` | `date`, `modality`, `planned`, `actual`, `rir_or_rpe`, `notes` |
| `compressed` | `log.toon` `compressed` | `block_name`, `date_range`, `summary` |
| `measurements` | `measurements.toon` `entries` | `date`, `metric`, `value` |

- A logged report appends one row to `entries`; a new measurement appends one row to `measurements`.
- Block-review compression appends the block's summary row to `compressed` and then removes that block's rows from `entries`, so `entries` holds only the current block.
- When a write would need an action the connector lacks (creating the file, appending, removing rows), produce the full-record hand-off for that write point in its place.

### Write Points

Persist at each of these, in disk and web mode alike: onboarding close (all four documents), a logged workout report (`log.toon`), a profile change raised in conversation (`profile.toon`), a new measurement (`measurements.toon`), and the block-review triad (`program.toon`, `profile.toon`, `log.toon`).

---

## Full-Record Hand-off

The fallback whenever a web-mode write cannot happen. It returns the whole record so that the next conversation can rebuild state from this block alone, on any platform, with or without a Google connector.

- Hand back all four documents, complete, after applying the change — never a diff or only the changed rows.
- Place them in one fenced block, in this order and form:

```
# personal-trainer record
saved: 2026-02-03
## profile.toon
<full profile.toon content>
## program.toon
<full program.toon content>
## log.toon
<full log.toon content>
## measurements.toon
<full measurements.toon content>
```

- Where the host can create a downloadable file or a new Google Doc in chat, also offer the same content as a file named `personal-trainer-record.md`.
- Close with one line: the record is unsaved until the user saves it (as a file, a Drive Doc, or a project file), and they supply it at the start of the next conversation.

---

## `profile.toon`

```
updated: 2026-01-15
identity:
  name: Alex
  age: 34
  sex: female
  training_age_years: 2
goals[2]{goal,target_date,priority}:
  General strength and a first pull-up,2026-07-01,primary
  Improve 5k time,,secondary
history:
  background: Recreational lifter, ran track in college, 2 years off before restarting.
  current_capacity: Squat 185x5, deadlift 225x5, can run 5k in 28:00.
equipment:
  access: Full commercial gym, 4x/week
  home_backup: Adjustable dumbbells, pull-up bar
schedule:
  days_per_week: 4
  session_length_minutes: 60
  fixed_days: Mon,Tue,Thu,Sat
preferences:
  likes: Barbell work, running outdoors
  dislikes: Group classes, burpees
  modalities_of_interest: strength,endurance,mobility
medical_screen:
  conditions: none
  medications: none
  injuries: Right shoulder impingement, resolved 2024, occasional stiffness overhead
  surgeries: none
  pregnancy: not applicable
  cardiac_flags: none
  last_screened: 2026-01-15
contraindications[1]{movement_pattern,reason,severity}:
  Heavy overhead pressing,History of right shoulder impingement,caution
```

- `goals` — array; `priority` is `primary` or `secondary`.
- `contraindications` — derived from `medical_screen`, not restated from it; this is the field programming actually checks against (see `references/safety.md`). `severity` is `caution` (modify/monitor) or `hard` (exclude entirely).
- `medical_screen.last_screened` — the field block review checks for staleness.

---

## `program.toon`

```
block:
  name: Block 3 — strength base
  start_date: 2026-01-15
  end_date: 2026-02-26
  goal_focus: General strength and a first pull-up
week_template[4]{day,modality,focus,notes}:
  Mon,strength,Lower body — squat pattern,
  Tue,endurance,Zone 2 run 30min,
  Thu,strength,Upper body — press/pull,Watch overhead volume per contraindication
  Sat,hiit,Intervals 6x400m,Placed after 48h from Thu upper session
current_week: 3
```

- `week_template` is the standing weekly allocation this block programs against — this is what single-session requests get checked against (Integrated Weekly Load Management pattern).
- Reshaped in full at block review; not touched by session-level autoregulation, which instead adjusts the next log entry's prescribed loads.

---

## `log.toon`

Two sections: recent full-detail entries (current block) and compressed prior-block summaries.

```
entries[2]{date,modality,planned,actual,rir_or_rpe,notes}:
  2026-02-01,strength,Squat 5x5 @185,Squat 5x5 @185,RIR 3,Felt strong
  2026-02-03,endurance,Zone 2 run 30min,Zone 2 run 28min,RPE 5,Cut short - time
compressed[1]{block_name,date_range,summary}:
  Block 2 — hypertrophy,2025-12-04..2026-01-14,"Squat 155->185x5, deadlift 205->225x5, 1 missed session (illness wk3), no pain reported"
```

- `entries` — only the current block's rows; this is the bounded window sessions read.
- `compressed` — one row per prior block, written by block review's compression step. Preserves trend (start->end numbers), adherence (missed sessions), and any flagged pain/symptoms — not set-by-set detail.

---

## `measurements.toon`

```
entries[3]{date,metric,value}:
  2026-01-15,bodyweight_lb,142
  2026-01-15,squat_1rm_est_lb,205
  2026-02-01,bodyweight_lb,141
```

- Free-form `metric` names so any tracked marker (bodyweight, estimated 1RMs, 5k time, resting HR) fits the same table.
- Read in full, or filtered by metric for a specific trend question — this file stays small enough that compression isn't needed.
