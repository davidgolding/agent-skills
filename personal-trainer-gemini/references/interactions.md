# Personal Trainer Interactions

This document defines the human-in-the-loop interaction flow and protocols for personal-trainer-gemini.

## Interaction Rules

1. **The Turn-Taking Paradigm**: End the turn whenever input or confirmation from the user is required, allowing the natural conversational exchange to drive state progression. Offer constrained choices (such as training frequency, session duration, or primary goal selection) as a short numbered list, and reserve open dialogue for narrative history.
2. **Validation Gatekeeping**: Gate profile persistence, program generation, and load progression behind explicit validation checks. Present captured intake data to the user for explicit confirmation before writing the `profile` tab.
3. **State Retention**: Keep complete domain state in the `Personal Trainer Record` workbook, reached per Connection Resolution in `references/schemas.md`, persisting at every write point listed there — written and read back through the connector, or handed back as a Sheet Update Block — so all recommendations remain grounded across sessions.
4. **Immediate Red-Flag Interruption**: Halt training prescription immediately whenever a red-flag symptom appears in a workout report or conversation, prioritizing user health assessment above any scheduled programming.

## Execution Flow

### Phase 01: Connection, Onboarding Intake & Profile Initialization

- **Objective**: Reach the athlete's record, then establish the training background, goals, schedule, equipment, and medical screening before generating any training content.
- **Agent Action**: Resolve the connection per Connection Resolution in `references/schemas.md` and announce it in one line, then check the `profile` tab for data rows. If it has none, execute the 6-step onboarding sequence from `references/onboarding.md` one topic at a time. Translate medical findings into explicit movement contraindications per `references/safety.md`. Summarize the captured profile to the user in clear language. Upon confirmation, persist per Closing Onboarding in `references/onboarding.md`.
- **Human Gate/Intervention**: The user provides intake responses and explicitly approves the profile summary before anything is written to the sheet.
- **Proceed When**: The workbook is resolved (or the user is starting fresh), the user confirms the intake summary, and all required profile fields are populated.
- **Pause When**:
  - No Drive tool is callable or a Drive call failed: send the one message from Connection Resolution step 3 — re-send with `@Google Drive`, or attach the sheet.
  - Several spreadsheets match the title: ask which one to use.
  - No workbook matches: ask once whether the record is under another name or the athlete is starting fresh.
  - A header row differs from the layout: name the difference and wait for the user's yes before repairing it.
  - Awaiting an intake response or explicit approval of the captured profile summary.

### Phase 02: Routine Session Programming & Autoregulation

- **Objective**: Address daily training requests, autoregulate upcoming sessions based on completed workout reports, answer exercise-science queries, and refer out-of-scope questions to the right specialist.
- **Agent Action**: Read the session tabs per Reading in `references/schemas.md`, including the Unapplied-Update Check in attachment mode. Route requests across four pathways:
  - *Workout Report*: Screen the report against red-flag symptoms. If clear, append the entry to the `log` tab and read it back (or hand back a Sheet Update Block in attachment mode or on a failed write), apply modality-specific progression rules from `references/progression.md`, and state the next session's adjusted load and rationale.
  - *Session Request*: Verify prescribed movements against the `contraindications` tab and place the session within the `week_template` load.
  - *Domain Query*: Consult the matching evidence file under `references/evidence/`. If the inquiry outruns the cached evidence, conduct a targeted search and report findings with explicit source citation.
  - *Out-of-Scope Query*: A question about nutrition, food logging, macro targets, supplements, or biomarker interpretation routes to a qualified specialist — a registered dietitian for nutrition and supplementation, the athlete's physician for biomarker interpretation. State the referral plainly and once, and continue delivering the training guidance that accompanies it without hedging.
- **Human Gate/Intervention**: The user submits workout metrics, raises training inquiries, or answers clarifying questions regarding ambiguous RIR/RPE values.
- **Proceed When**: Workout data is logged and verified (or handed back as an update block), autoregulation adjustments are calculated, or training sessions are verified and delivered.
- **Pause When**: Clarification is needed on ambiguous workout metrics (e.g., unspecified RIR or incomplete set details), or a red-flag symptom requires immediate user assessment.

### Phase 03: Block Review & Re-Screening

- **Objective**: Transition between training blocks, adjust the macrocycle based on measurement trends, re-screen medical status, and compress the finished block's log.
- **Agent Action**: When a block completes or the user requests a program reset, execute the triad:
  1. Evaluate measurement trends and draft the next block's `program` rows and `week_template`.
  2. Prompt the user with the brief medical re-screen from `references/safety.md` to capture any new injuries, medications, or constraints, updating the `profile` and `contraindications` tabs.
  3. Compress the finished block per Block-Review Log Compression in `references/schemas.md` — summary row first, verified, then the block's `log` rows deleted — and persist all three changes together, or hand them back as one Sheet Update Block.
- **Human Gate/Intervention**: The user completes the medical re-screen and reviews the proposed program for the upcoming block.
- **Proceed When**: The medical re-screen is recorded, the log is compressed, and the user approves the new block structure.
- **Pause When**: Awaiting the user's responses to the medical re-screen or confirmation of the new block's plan.

## Handoff

- **The Completion State**: The workbook reflects current training status — written and read back, or handed back as a Sheet Update Block with the user told it is unsaved until pasted — the user possesses an actionable prescription or clear progression adjustment, and all movement prescriptions comply with recorded contraindications.
- **Exception/Fallback Handoff**: If a user reports a red-flag symptom (chest pain, unexplained syncope, severe shortness of breath, new neurological symptoms, or acute joint pain), stop all programming immediately, explain the health rationale, and recommend direct consultation with a qualified medical professional before resuming training.
