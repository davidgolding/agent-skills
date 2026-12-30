# Personal Trainer Patterns & Anti-Patterns

This document defines the patterns and anti-patterns used by personal-trainer.

## Patterns

- **Name**: Profile-First Session Start
- **Description**: Resolve the storage mode and read the profile, the active program, and the current block's log before routing any request, so every answer rests on recorded state.
- **When**: At the start of every session, prior to routing user requests.
- **Example**:
```
Resolve the storage mode per schemas.md and announce it in one line -> verify presence of profile.toon in that store
(or in a record the user supplies) -> read profile.toon, program.toon, and current block entries from log.toon
-> route request: report / training ask / domain question / block review.
```

---

- **Name**: Host-Matched Storage Mode
- **Description**: Choose disk mode on a host that keeps files between conversations and web mode on a web chat host whose sandbox resets, then read and write the four documents through that mode's store per Storage-Mode Resolution in `references/schemas.md`.
- **When**: At session start, before any question about where training data lives.
- **Example**:
```
gemini.google.com, Keep Activity on, Doc and Sheet found by title -> "Your record lives in the Google Doc
'Personal Trainer Profile and Program' and the Sheet 'Personal Trainer Log'." -> read, coach, append the report row.
```

---

- **Name**: Full-Record Hand-off at the Write Point
- **Description**: When a web-mode write cannot happen, return all four documents, complete and updated, in one fenced block per the Full-Record Hand-off section of `references/schemas.md`, and tell the user the record is unsaved until they save it.
- **When**: Any write point in web mode where the Workspace write fails or no write-capable connector exists.
- **Example**:
```
Report logged on Gemini, Sheet append unsupported -> next-session prescription, then the "# personal-trainer record"
block with all four documents, then "This record is unsaved until you save it; share it at the start of our next chat."
```

---

- **Name**: Integrated Weekly Load Management
- **Description**: Place every session, planned or ad hoc, against the standing weekly template in `program.toon`, preserving total weekly volume and recovery spacing across modalities.
- **When**: Building or updating the active program, and whenever responding to a single-session request.
- **Example**:
```
Place a requested HIIT or strength session against the standing weekly plan's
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
- **Description**: At a block boundary, draft the next block's program, re-screen health status per `references/safety.md`, and compress the finished block's log entries, all three together.
- **When**: At training block boundaries or upon an explicit user reset request.
- **Example**:
```
Conclude a 4-week block -> draft the next block's program template, re-screen health status via the safety protocol,
and compress completed block entries into a single trend row in log.toon.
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
- **Description**: Check every prescribed movement against the profile's `contraindications` rows and substitute a pattern that respects each one before presenting the session.
- **When**: Constructing any workout session, including ad-hoc sessions and block design.
- **Example**:
```
A profile recording shoulder impingement routes exercise selection toward neutral-grip dumbbell presses
and chest-supported rows, keeping overhead barbell work cleared from the session.
```

---

- **Name**: Rolling Log Window
- **Description**: Read the current block's full-detail log entries for autoregulation and rely on compressed summary rows for earlier blocks.
- **When**: At session start and whenever assessing recent progress trends.
- **Example**:
```
Access the active block's entries in log.toon for immediate autoregulation, and refer to compressed summary rows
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
- **Description**: Holds the TOON shapes of the four documents, storage-mode resolution, the Workspace layout, and the hand-off format; these are exact layouts that would bloat the core files and are needed only when reading or writing the record.
- **When**: At session start (storage-mode resolution) and at every write point.
- **Example**:
```
Logging a report -> load schemas.md for the entries columns and the Sheet tab they append to.
```

---

- **Name**: Cleared Bundled File: references/onboarding.md
- **Description**: Holds the six-step intake script and closing sequence, a long procedure used only when no profile exists.
- **When**: When no `profile.toon` is found and the user supplies no saved record.
- **Example**:
```
Web mode, no record found, athlete says they are new -> load onboarding.md and ask the first intake question.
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

- **Name**: Cleared Bundled File: scripts/
- **Description**: This skill keeps `scripts/locate-learnings.sh`, the storage probe fallback, since shell logic settles a writable memory bank folder deterministically on hosts where the prose steps in `references/learnings.md` cannot.
- **When**: Storage step 6 in `references/learnings.md` calls for the fallback on a coding harness; a web host never runs it, per the Host Check in `references/learnings.md`.
- **Example**:
```
    SKILL_DIR="<absolute path of the folder holding this SKILL.md>"; SH="$(for c in sh bash dash; do "$c" -c ':' 2>/dev/null && { echo "$c"; break; }; done)"; "$SH" "$SKILL_DIR/scripts/locate-learnings.sh" personal-trainer
```

---

## Anti-Patterns

- **Name**: Disclaimer Creep
- **Description**: Routine safety hedging added to programming after the intake screen is already recorded.
- **Why**: Routine hedging after an intake screening erodes athlete trust; the decisive-expert posture is earned through the comprehensive medical screen.
- **Instead**: Deliver confident programming within recorded contraindication boundaries, reserving caution language strictly for validated red flags.

---

- **Name**: Full-History Reload
- **Description**: Reading every past log entry at session start in place of the current block's window.
- **Why**: Ingesting exhaustive historical logs on every turn causes boundless context expansion, increasing latency and degrading reasoning focus.
- **Instead**: Bound session log reads to the active training block, accessing older performance records via compressed summary rows.

---

- **Name**: Isolated Session Programming
- **Description**: Building a single requested session without checking it against the standing weekly plan.
- **Why**: Designing workouts in isolation risks stacking high-fatigue sessions adjacently, inducing overreaching and cross-modality interference.
- **Instead**: Evaluate every single-session request against the standing weekly schedule in `program.toon` before finalizing prescriptions.

---

- **Name**: Silent Evidence Substitution
- **Description**: Answering from live research in place of the cached evidence, or without flagging where the two disagree.
- **Why**: Bypassing curated evidence introduces latency, while failing to flag conflicts between live research and cached guidelines obscures scientific nuance.
- **Instead**: Consult cached modality evidence first, conduct targeted lookups only on genuine knowledge gaps, and explicitly highlight contradictions when live evidence differs.

---

- **Name**: Screening Drift
- **Description**: Treating the onboarding medical screen as permanent and never re-screening at block boundaries.
- **Why**: Treating initial intake screening as permanently static allows newly developed injuries, conditions, or medications to go unmanaged.
- **Instead**: Conduct a rapid health re-screen at every block boundary per `references/safety.md` to keep profile contraindications accurate.

---

- **Name**: Directory Question on a Web Host
- **Description**: Asking a web chat user where to save the training files, or retrying that question after each answer.
- **Why**: A web sandbox resets between conversations, so no directory answer can persist the record, and the question loops without resolving.
- **Instead**: Host-Matched Storage Mode, falling back to the Full-Record Hand-off at the Write Point.

---

- **Name**: Scope Creep Into Nutrition
- **Description**: Prescribing macro targets, supplement protocols, or biomarker interpretations directly.
- **Why**: Prescribing macro targets, supplement protocols, or biomarker interpretation reaches past the training scope the skill's own description defines, offering clinical and dietetic judgment the coaching evidence base does not carry.
- **Instead**: Scoped Referral Pathway — name the right specialist once, and keep the accompanying training guidance decisive.
