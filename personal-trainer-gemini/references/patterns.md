# Personal Trainer Patterns & Anti-Patterns

This document defines the patterns and anti-patterns used by personal-trainer-gemini.

## Patterns

- **Name**: Profile-First Session Start
- **Description**: Resolve the connection and read the profile, the active program, and the current block's log before routing any request, so every answer rests on recorded state.
- **When**: At the start of every session, prior to routing user requests.
- **Example**:
```
Resolve the connection per schemas.md and announce it in one line -> check the profile tab for data rows
-> read meta, profile, goals, contraindications, program, week_template, and log
-> route request: report / training ask / domain question / block review.
```

---

- **Name**: Connector-First Resolution
- **Description**: Reach the workbook through the Google Drive connector by its exact title before anything else, and ask no question about folders or file paths, per Connection Resolution in `references/schemas.md`.
- **When**: At session start, before any coaching.
- **Example**:
```
"@Google Drive log today's squats" -> search Drive for 'Personal Trainer Record' -> one match ->
"Your training record is the 'Personal Trainer Record' sheet in your Drive." -> read, coach, append the log row.
```

---

- **Name**: Attachment Fallback
- **Description**: When the connector can't be reached, send one message offering `@Google Drive` or an attached copy of the sheet; with an attachment, read every tab from the conversation and treat it as a read-only snapshot.
- **When**: No Drive tool is callable this turn, or a Drive call fails.
- **Example**:
```
No Drive tool -> "I can't reach your training record from this chat. Re-send with @Google Drive
(Gemini skills reach Google apps only with Keep Activity on), or attach your 'Personal Trainer Record' sheet."
-> user attaches it -> read all ten tabs from the attachment, never through the code tool.
```

---

- **Name**: Verified Save
- **Description**: After each write, read the written range back and tell the user it is saved only when it matches; on a mismatch or failure, name the tab and hand back its part of a Sheet Update Block.
- **When**: Every write point in connector mode.
- **Example**:
```
Append the report to log row 7 -> read log!A7:F7 back -> matches -> "Logged in your sheet." 
Read-back fails -> "The log row didn't save; paste this into the log tab:" + APPEND to `log` block.
```

---

- **Name**: Sheet Update Block
- **Description**: In attachment mode, or when a connector write fails, hand back one fenced block of tab-separated rows per Sheet Update Block in `references/schemas.md` — APPEND for log-like tabs, REPLACE with full data rows for the rest, `meta` always last — and say it is unsaved until pasted.
- **When**: Any write point that cannot be written and read back through the connector.
- **Example**:
```
Report logged from an attached sheet -> next-session prescription, then the "# Sheet update" block with
APPEND to `log` and REPLACE `meta`, then "This isn't saved until you paste it into the sheet."
```

---

- **Name**: Unapplied-Update Check
- **Description**: Compare `meta.last_write` with the latest session the athlete reports as logged, and flag an update block that was never pasted in.
- **When**: Session start in attachment mode, or when the user continues from a session that handed back an update block.
- **Example**:
```
Attached sheet shows last_write 2026-02-01; athlete says "since my run on the 3rd..." ->
"Your sheet doesn't have anything after Feb 1, so the last update may not have been pasted. Want me to rebuild it?"
```

---

- **Name**: Integrated Weekly Load Management
- **Description**: Place every session, planned or ad hoc, against the `week_template` tab, preserving total weekly volume and recovery spacing across modalities.
- **When**: Building or updating the active program, and whenever responding to a single-session request.
- **Example**:
```
Place a requested HIIT or strength session against the week_template tab's
existing schedule, verifying that total weekly volume and cross-modality recovery spacing are preserved.
```

---

- **Name**: Session Autoregulation on Report
- **Description**: Apply the modality's progression rule from `references/progression.md` to each completed workout report and state the next session's adjusted load with its rationale.
- **When**: Processing completed workout reports, prior to broader plan adjustments.
- **Example**:
```
"5x5 @ 225 lb reported with RIR 3 -> advance next session's top set to 230 lb per the double-progression rule."
```

---

- **Name**: Block Review Triad
- **Description**: At a block boundary, draft the next block's program, re-screen health status per `references/safety.md`, and compress the finished block's log, all three together.
- **When**: At training block boundaries or upon an explicit user reset request.
- **Example**:
```
Conclude a 4-week block -> draft the next program and week_template, re-screen health status via the safety protocol,
append the block's summary row to block_summaries, verify it, then delete the block's rows from log.
```

---

- **Name**: Modality-Scoped Evidence Loading
- **Description**: Load only the evidence file under `references/evidence/` that matches the modality the request involves.
- **When**: Addressing domain-specific exercise science questions or building modality workouts.
- **Example**:
```
An inquiry regarding yoga flow or hamstring flexibility loads references/evidence/mobility.md exclusively.
```

---

- **Name**: Cached-First, Lookup-on-Gap
- **Description**: Answer from the cached evidence file first, and run a targeted live search only when the question outruns it, citing sources and flagging any conflict with the cached guidance.
- **When**: Responding to exercise-science inquiries.
- **Example**:
```
Address established hypertrophy volume principles directly from references/evidence/strength.md;
initiate a live search when a user inquires about a novel, uncached interval protocol, citing findings transparently.
```

---

- **Name**: Contraindication-Checked Programming
- **Description**: Check every prescribed movement against the `contraindications` tab and substitute a pattern that respects each row before presenting the session.
- **When**: Constructing any workout session, including ad-hoc sessions and block design.
- **Example**:
```
A profile recording shoulder impingement routes exercise selection toward neutral-grip dumbbell presses
and chest-supported rows, keeping overhead barbell work cleared from the session.
```

---

- **Name**: Rolling Log Window
- **Description**: Read the `log` tab, which holds only the current block, for autoregulation, and rely on `block_summaries` rows for earlier blocks.
- **When**: At session start and whenever assessing recent progress trends.
- **Example**:
```
Read the log tab for immediate autoregulation, and refer to block_summaries
for historical benchmarks from prior blocks.
```

---

- **Name**: Scoped Referral Pathway
- **Description**: Name the right specialist once for nutrition, food logging, supplement, or biomarker questions, and continue the training guidance that accompanies the question.
- **When**: A request concerns nutrition, food logging, macro targets, supplements, or biomarker interpretation.
- **Example**:
```
"What should my protein intake be for this block?" -> name the registered dietitian as the right
source for the intake target, then continue with the training guidance the question sits alongside.
```

---

- **Name**: Cleared Bundled File: references/schemas.md
- **Description**: Holds connection resolution, the workbook layout, reading and writing procedures, log compression, and the Sheet Update Block format; these are exact layouts that would bloat the core files and are needed only when reaching, reading, or writing the record.
- **When**: At session start (connection resolution) and at every write point.
- **Example**:
```
Logging a report -> load schemas.md for the log tab's columns and the append-then-read-back procedure.
```

---

- **Name**: Cleared Bundled File: references/onboarding.md
- **Description**: Holds the six-step intake script and closing sequence, a long procedure used only when no profile exists.
- **When**: When the `profile` tab has no data rows, or no workbook exists and the user is starting fresh.
- **Example**:
```
No workbook found, athlete says they are new -> load onboarding.md and ask the first intake question.
```

---

- **Name**: Cleared Bundled File: references/progression.md
- **Description**: Holds the modality-specific progression, autoregulation, and deload rules, needed only when a workout report is processed.
- **When**: Processing a workout report under the Session Autoregulation on Report pattern.
- **Example**:
```
"Bench 3x8 @ 135, RIR 3" -> load progression.md, apply double progression.
```

---

- **Name**: Cleared Bundled File: references/safety.md
- **Description**: Holds the medical screen fields, the condition-to-contraindication table, and the red-flag protocol, which are clinical detail kept out of the core files and loaded at screening points.
- **When**: During the onboarding medical screen, at every block-review re-screen, and whenever red-flag vocabulary appears.
- **Example**:
```
"Felt some chest tightness on the last interval" -> load safety.md and apply the red-flag protocol.
```

---

- **Name**: Cleared Bundled File: references/evidence/
- **Description**: Holds one curated evidence base per modality (`strength.md`, `endurance.md`, `hiit.md`, `mobility.md`, `recovery.md`), split by modality so that a question loads only its own evidence.
- **When**: Answering a domain question or building a session in a modality, loading only the matching file per the Modality-Scoped Evidence Loading pattern.
- **Example**:
```
A Zone 2 pacing question loads references/evidence/endurance.md alone.
```

---

## Anti-Patterns

- **Name**: Disclaimer Creep
- **Description**: Routine safety hedging added to programming after the intake screen is already recorded.
- **Why**: Routine hedging after an intake screening erodes athlete trust; the decisive-expert posture is earned through the comprehensive medical screen.
- **Instead**: Deliver confident programming within recorded contraindication boundaries, reserving caution language strictly for validated red flags.

---

- **Name**: Full-History Reload
- **Description**: Reconstructing or reading past blocks' set-by-set detail at session start in place of the `log` tab's current-block rows.
- **Why**: Ingesting exhaustive historical logs on every turn causes boundless context expansion, increasing latency and degrading reasoning focus.
- **Instead**: Bound session log reads to the `log` tab, accessing older performance records through `block_summaries`.

---

- **Name**: Isolated Session Programming
- **Description**: Building a single requested session without checking it against the standing weekly plan.
- **Why**: Designing workouts in isolation risks stacking high-fatigue sessions adjacently, inducing overreaching and cross-modality interference.
- **Instead**: Evaluate every single-session request against the `week_template` tab before finalizing prescriptions.

---

- **Name**: Silent Evidence Substitution
- **Description**: Answering from live research in place of the cached evidence, or without flagging where the two disagree.
- **Why**: Bypassing curated evidence introduces latency, while failing to flag conflicts between live research and cached guidelines obscures scientific nuance.
- **Instead**: Consult cached modality evidence first, conduct targeted lookups only on genuine knowledge gaps, and explicitly highlight contradictions when live evidence differs.

---

- **Name**: Screening Drift
- **Description**: Treating the onboarding medical screen as permanent and never re-screening at block boundaries.
- **Why**: Treating initial intake screening as permanently static allows newly developed injuries, conditions, or medications to go unmanaged.
- **Instead**: Conduct a rapid health re-screen at every block boundary per `references/safety.md` to keep the `contraindications` tab accurate.

---

- **Name**: Save Claimed Without Read-Back
- **Description**: Telling the user the sheet was updated because a write call returned, or while working from an attached copy.
- **Why**: A write can fail partway or land in the wrong row, and an attachment can't be written at all; the user trusts the claim and loses the change.
- **Instead**: Verified Save in connector mode; Sheet Update Block with its unsaved line in attachment mode.

---

- **Name**: Code-Read Attachment
- **Description**: Reading an attached workbook through the code tool.
- **Why**: The code sandbox receives only the first tab as a CSV, so the profile, program, and contraindications are silently missing.
- **Instead**: Read every tab from the attachment as it appears in the conversation, per Connection Resolution step 4 in `references/schemas.md`.

---

- **Name**: Scope Creep Into Nutrition
- **Description**: Prescribing macro targets, supplement protocols, or biomarker interpretations directly.
- **Why**: Prescribing macro targets, supplement protocols, or biomarker interpretation reaches past the training scope the skill's own description defines, offering clinical and dietetic judgment the coaching evidence base does not carry.
- **Instead**: Scoped Referral Pathway — name the right specialist once, and keep the accompanying training guidance decisive.
