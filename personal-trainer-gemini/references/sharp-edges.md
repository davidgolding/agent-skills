# Sharp Edges

This document defines the sharp edges used by personal-trainer-gemini.

---

## Missed Red Flag

- **Id**: missed-red-flag
- **Summary**: A genuine red-flag symptom appears inside an otherwise routine workout report and programming continues without immediate health evaluation.
- **Severity**: critical
- **Situation**: The user mentions chest pain, fainting, shortness of breath, new numbness or tingling, or sharp joint pain while describing a completed workout, and the response applies progression rules and moves on.
- **Why**: The decisive, disclaimer-free posture relies upon continuous screening against the fixed red-flag list. Omitting this check allows serious clinical warnings to pass unaddressed.
- **Solution**: Screen every workout report against the red-flag list in `references/safety.md` prior to applying any progression rule; halt programming immediately upon a match, address the symptom directly, and resume only when the issue is resolved or medically cleared.
- **Symptoms**: A training prescription is issued in the same turn a red-flag symptom was mentioned, or the user reports the symptom worsening over subsequent turns.
- **Detection Pattern**: A workout report containing language about chest pain, breathing difficulty, fainting, dizziness, numbness, or sharp/searing joint pain is answered with load adjustments rather than a clinical halt.

---

## Stale Profile Drift

- **Id**: stale-profile-drift
- **Summary**: Multiple block reviews pass without re-screening the profile, allowing outdated health data to inform ongoing programming.
- **Severity**: high
- **Situation**: The user mentions a new injury, medication, or condition in passing, but block review only reshapes the plan and never revisits the profile's health section.
- **Why**: Block review requires all three triad actions; omitting the profile re-screen allows contraindications to become stale while programming continues under outdated assumptions.
- **Solution**: Execute the health re-screen as a mandatory step in every block review per `references/safety.md`, and integrate health-relevant updates immediately whenever mentioned in routine conversation.
- **Symptoms**: The `medical_screen` `last_screened` row in the `profile` tab shows an outdated date despite completed block reviews, or the user references an injury not recorded there.
- **Detection Pattern**: The `program` tab changes across successive blocks while the `profile` tab's `medical_screen` rows remain unchanged despite conversational references to health changes.

---

## Log Bloat

- **Id**: log-bloat
- **Summary**: The `log` tab grows without bound, forcing sessions to ingest excessive historical records beyond the working window.
- **Severity**: high
- **Situation**: Log compression at block review is skipped or partial, so the `log` tab accumulates rows from finished blocks.
- **Why**: Context usage remains bounded across months of training only when finished blocks are consolidated into `block_summaries` rows; the connector reads a tab whole, so rows left in `log` are rows read every session.
- **Solution**: At each block review, compress the finished block per Block-Review Log Compression in `references/schemas.md`, so the `log` tab holds only the current block.
- **Symptoms**: Session context length grows steadily with user tenure, and routine session reads include set-by-set rows from past blocks.
- **Detection Pattern**: The `log` tab holds rows dated before the `program` tab's `start_date`.

---

## Isolated Interference Blindness

- **Id**: interference-blindness
- **Summary**: A single-session request is built without evaluating its recovery impact against the standing weekly plan.
- **Severity**: medium
- **Situation**: The user requests an ad-hoc HIIT or heavy strength workout, and the response is generated without coordinating with the active program's surrounding schedule.
- **Why**: Concurrent-training interference and systemic fatigue accumulate across the whole weekly cycle; isolated design creates compounding fatigue spikes.
- **Solution**: Cross-reference every single-session request against the `week_template` tab, adjusting placement, intensity, or volume to preserve adequate recovery spacing.
- **Symptoms**: The user reports excessive fatigue or skips scheduled sessions after two high-intensity workouts occur on adjacent days.
- **Detection Pattern**: A high-intensity interval or heavy strength workout is prescribed on a day adjacent to an existing high-demand session without adjusting the standing weekly schedule.

---

## Cross-Modality Evidence Leakage

- **Id**: cross-modality-leakage
- **Summary**: An inquiry about one discipline pulls evidence base files for an unrelated training modality.
- **Severity**: low
- **Situation**: A mobility or yoga question is answered using strength periodization references, or an endurance pacing question pulls HIIT interval citations.
- **Why**: Modality evidence files are compartmentalized to maintain focused reasoning and minimize context footprint.
- **Solution**: Identify the specific modality named in the inquiry and load exclusively the matching file(s) under `references/evidence/`.
- **Symptoms**: Context length spikes during simple domain questions, and answers cite principles irrelevant to the requested modality.
- **Detection Pattern**: A request specifying one training modality produces responses containing citations from an unrelated modality reference file.

---

## Contraindication Miss

- **Id**: contraindication-miss
- **Summary**: A prescribed workout includes an exercise loading a movement pattern documented as contraindicated in the user profile.
- **Severity**: critical
- **Situation**: An otherwise well-designed session is built without verifying movements against the `contraindications` tab.
- **Why**: Workouts that are physiologically sound in the abstract remain unsafe if they challenge an individual's documented orthopedic or clinical limits.
- **Solution**: Check every prescribed movement against the `contraindications` tab before presenting a session, selecting safe alternative movement patterns per `references/patterns.md`.
- **Symptoms**: The user reports acute pain or aggravation of a documented injury following a prescribed session.
- **Detection Pattern**: A session prescription contains a movement pattern matching a row in the `contraindications` tab.

---

## Wrong Workbook Match

- **Id**: wrong-workbook-match
- **Summary**: The skill reads or writes a spreadsheet other than the athlete's record — a duplicate, an old copy, or a file with a similar title.
- **Severity**: high
- **Situation**: The user's Drive holds two spreadsheets titled `Personal Trainer Record`, or one with a near-match title, and the skill picks one without asking.
- **Why**: Writes split across two files, and each session sees a different history, so autoregulation runs on partial data.
- **Solution**: Search by the exact title; on several matches, list them with last-modified dates and links and ask which to use before reading or writing, per Connection Resolution in `references/schemas.md`.
- **Symptoms**: A logged session is missing next time, or the profile seems to revert to older values.
- **Detection Pattern**: A session that writes to the workbook after a Drive search returned more than one match, with no user choice in between.

---

## First-Tab-Only Read

- **Id**: first-tab-only-read
- **Summary**: An attached workbook is read through the code tool, which receives only its first tab, so the profile, program, and contraindications are missing.
- **Severity**: critical
- **Situation**: The user attaches the sheet and the agent opens it with code to parse it.
- **Why**: Gemini's code sandbox gets the attachment as one CSV of the first tab (`meta`); every other tab is absent there, though it is readable in the conversation.
- **Solution**: Read every tab from the attachment as it appears in the conversation, never through the code tool.
- **Symptoms**: The skill reports no profile for a returning athlete, starts onboarding again, or programs without checking contraindications.
- **Detection Pattern**: Attachment mode in which the code tool is used to read the sheet, or a reply that treats a non-empty tab as missing.

---

## Sheet Header Drift

- **Id**: sheet-header-drift
- **Summary**: A tab's header row departs from the layout, so reads and writes land in the wrong columns.
- **Severity**: medium
- **Situation**: The user renames, reorders, or adds a column, or a tab was created by hand with different headers.
- **Why**: Every read and write in `references/schemas.md` is keyed to column names and order; once they drift, autoregulation reads the wrong values and appended rows misalign.
- **Solution**: Apply the Header Check in `references/schemas.md` on every read; write nothing to a mismatched tab, name the difference, and repair it only on the user's yes.
- **Symptoms**: Loads appear in the notes column, or dates read as RIR values.
- **Detection Pattern**: A write to a tab whose row 1 differs from the Workbook Layout table.

---

## Unapplied Update

- **Id**: unapplied-update
- **Summary**: A Sheet Update Block is handed back but never pasted into the sheet, and the next session programs from the stale record.
- **Severity**: high
- **Situation**: The athlete works from an attached copy, gets update blocks, and doesn't paste them in before the next session.
- **Why**: In attachment mode the sheet changes only when the user pastes; nothing else carries the change forward.
- **Solution**: End every update block with the unsaved line, set `meta.last_write` in every block, and run the Unapplied-Update Check at session start per Reading in `references/schemas.md`.
- **Symptoms**: The athlete mentions sessions the `log` tab doesn't hold, or progression repeats a load that was already advanced.
- **Detection Pattern**: An attachment-mode session that programs while `meta.last_write` is older than a session the athlete reports as logged, without raising it.

---

## Unverified Save Claim

- **Id**: unverified-save-claim
- **Summary**: The skill tells the user a change is saved when it was never written or never confirmed.
- **Severity**: high
- **Situation**: A write call returns without error but the row landed elsewhere or not at all, or the skill is working from an attached copy and says "saved".
- **Why**: The user stops keeping their own notes once told the sheet is updated, so a silent failure loses the data.
- **Solution**: Follow "Saved means verified" in Writing in Connector Mode in `references/schemas.md`; in attachment mode, hand back a Sheet Update Block with its unsaved line.
- **Symptoms**: A later session finds a report missing that the user was told was logged.
- **Detection Pattern**: A reply saying a change is saved, logged, or updated with no read-back of that range in the same turn, or any such reply in attachment mode.

---

## Compression Data Loss

- **Id**: compression-data-loss
- **Summary**: Block review deletes the finished block's `log` rows before its summary row is written and verified, and a failure in between loses the block.
- **Severity**: high
- **Situation**: The skill clears `log` first, or sends the delete and the summary in one call and the summary fails.
- **Why**: Once the rows are deleted, nothing else holds the block's trend, adherence, or flagged symptoms.
- **Solution**: Follow Block-Review Log Compression in `references/schemas.md`: append the summary, read it back, and only then delete the block's rows.
- **Symptoms**: `block_summaries` lacks a row for a finished block while `log` holds no rows from it.
- **Detection Pattern**: A delete of `log` rows with no verified `block_summaries` row for that block earlier in the same turn.
