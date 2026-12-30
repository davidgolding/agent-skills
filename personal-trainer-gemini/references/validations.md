# Validations

This document defines the validations used by personal-trainer-gemini.

---

## Profile Resolution Required

- **Id**: pt-profile-resolution-required
- **Severity**: error
- **Type**: semantic
- **Pattern**: A session proceeds to prescribe or manipulate training data without first resolving the connection per `references/schemas.md` and reading the `profile` tab from the workbook or its attached copy.
- **Message**: A valid user profile must be resolved prior to processing training requests.
- **Fix Action**: Resolve the connection per `references/schemas.md`, then read the `profile` tab; when it has no data rows, initiate the onboarding workflow before generating training content.
- **Applies To**:
    - references/patterns.md
    - references/interactions.md

---

## Onboarding Completeness

- **Id**: pt-onboarding-completeness
- **Severity**: error
- **Type**: schema
- **Pattern**: The `profile` tab written without a row for every field the Workbook Layout lists for `identity`, `history`, `equipment`, `schedule`, `preferences`, and `medical_screen`, or the `goals` tab written with no rows. A field the athlete left unanswered keeps its row with an empty value.
- **Message**: Profile must contain all required onboarding sections before program creation.
- **Fix Action**: Complete all missing intake fields per `references/onboarding.md` before generating the initial training block.
- **Applies To**:
    - profile tab
    - goals tab

---

## Contraindication Field Present

- **Id**: pt-contraindication-required
- **Severity**: error
- **Type**: semantic
- **Pattern**: The medical screen recorded a condition, injury, surgery, or flag, but no corresponding row was derived into the `contraindications` tab.
- **Message**: Every recorded medical finding must translate into an explicit contraindication entry.
- **Fix Action**: Map each condition, injury, surgery, or clinical flag to an explicit movement contraindication row per `references/safety.md` prior to programming.
- **Applies To**:
    - contraindications tab

---

## Red Flag Symptom Vocabulary

- **Id**: pt-red-flag-vocabulary
- **Severity**: warning
- **Type**: regex
- **Pattern**:
    - `(?i)\bchest (pain|pressure|tightness)\b`
    - `(?i)\b(can'?t breathe|shortness of breath|dyspnea)\b`
    - `(?i)\b(fainted|fainting|blacked out|passed out|syncope|near-syncope)\b`
    - `(?i)\b(numbness|tingling)\b`
    - `(?i)\b(sharp|searing|radiating) pain\b`
- **Message**: This turn contains red-flag symptom vocabulary and requires the `pt-red-flag-halt` semantic assessment before any progression rule is applied.
- **Fix Action**: Assess the match against `pt-red-flag-halt` — establish whether the symptom is actively reported by the athlete, then either halt per that rule or proceed once it resolves to a negated answer, a resolved history, or the skill's own screening text.
- **Applies To**:
    - workout report responses
    - live conversation turns

---

## Red Flag Halt

- **Id**: pt-red-flag-halt
- **Severity**: error
- **Type**: semantic
- **Pattern**: An athlete actively reports a current symptom from the red-flag list in `references/safety.md` — chest pain/pressure/tightness, syncope or near-syncope, acute numbness/tingling or unilateral weakness, disproportionate dyspnea, or sharp/searing/radiating joint pain — and a progression rule or session prescription is applied in the same turn. A negated answer ("no chest pain"), a resolved historical finding ("numbness cleared up in 2023"), a screening question the skill itself asks, and the symptom vocabulary as it appears in this skill's own reference text all fall outside this pattern.
- **Message**: Immediate cessation of programming is required upon an actively reported red-flag symptom.
- **Fix Action**: Halt training progression immediately, evaluate the symptom directly per `references/safety.md` (active status, duration, prior history), and resume programming only when the athlete confirms the symptom has fully subsided or has received formal medical clearance.
- **Applies To**:
    - workout report responses
    - live conversation turns

---

## Recent-Window Read Only

- **Id**: pt-log-window-bound
- **Severity**: warning
- **Type**: semantic
- **Pattern**: A session reads or reconstructs past blocks' set-by-set detail, or the `log` tab holds rows dated before the `program` tab's `start_date`, instead of relying on `block_summaries`.
- **Message**: Session context must remain bounded to the current block's workout entries.
- **Fix Action**: Restrict routine log reading to the `log` tab's current-block rows, access older history through `block_summaries`, and compress any leftover finished-block rows at the next block review.
- **Applies To**:
    - log tab

---

## Block Review Triad Completeness

- **Id**: pt-block-review-triad
- **Severity**: warning
- **Type**: semantic
- **Pattern**: A block review updates the `program` or `week_template` tab without completing both the profile re-screen and log compression.
- **Message**: Block review requires simultaneous execution of all three triad components.
- **Fix Action**: Execute the plan reshape, profile health re-screen, and log compression together at each block boundary.
- **Applies To**:
    - program tab
    - week_template tab
    - profile tab
    - log tab

---

## Compression Order

- **Id**: pt-compression-order
- **Severity**: error
- **Type**: semantic
- **Pattern**: Block review deletes `log` rows before the finished block's `block_summaries` row has been written and read back.
- **Message**: A block's log rows may be deleted only after its summary row is verified.
- **Fix Action**: Follow Block-Review Log Compression in `references/schemas.md`: append and verify the summary row, then delete the block's `log` rows.
- **Applies To**:
    - log tab
    - block_summaries tab

---

## Modality Reference Scoping

- **Id**: pt-modality-scoping
- **Severity**: warning
- **Type**: semantic
- **Pattern**: A request naming a single modality triggers loading of an evidence file for an unrequested modality.
- **Message**: Evidence loading must remain strictly scoped to the active training modality.
- **Fix Action**: Restrict evidence loading to the specific file(s) under `references/evidence/` that directly match the active request modality.
- **Applies To**:
    - references/evidence/*.md

---

## Profile Confirmation Prior to Write

- **Id**: pt-profile-confirmation-gate
- **Severity**: error
- **Type**: semantic
- **Pattern**: The `profile`, `program`, or `week_template` tab written, or handed back in an update or creation block, during onboarding before the user has reviewed and confirmed the intake summary.
- **Message**: Profile summary must be reviewed and confirmed by the user before the record is written.
- **Fix Action**: Present the captured profile summary to the user and obtain explicit confirmation before writing the profile and program.
- **Applies To**:
    - references/interactions.md
    - references/onboarding.md

---

## Scope Referral for Out-of-Domain Queries

- **Id**: pt-scope-referral
- **Severity**: warning
- **Type**: semantic
- **Pattern**: A question about nutrition, food logging, macro or calorie targets, supplements, or biomarker interpretation is answered with a prescription of the agent's own rather than routed to a qualified specialist.
- **Message**: Nutrition, food logging, supplement, and biomarker questions route to a qualified specialist, as the skill's description states.
- **Fix Action**: Name the right specialist once — a registered dietitian for nutrition and supplementation, the athlete's physician for biomarker interpretation — per the Out-of-Scope Query pathway in `references/interactions.md`, and continue the accompanying training guidance without hedging it.
- **Applies To**:
    - domain query responses
    - references/interactions.md

---

## Connector First

- **Id**: pt-connector-first
- **Severity**: error
- **Type**: semantic
- **Pattern**: A session asks the user for a folder, directory, or file path for the training data; reads or writes any Drive file other than the resolved workbook; picks one of several title matches without asking; or, with the connector unreachable, continues to programming that needs the record without first sending the one message offering `@Google Drive` or an attachment.
- **Message**: The record is reached through the Google Drive connector by its exact title, or from an attached copy, and nothing else.
- **Fix Action**: Apply Connection Resolution in `references/schemas.md` and announce the result in one line.
- **Applies To**:
    - live conversation turns
    - references/interactions.md

---

## Sheet Headers Match Layout

- **Id**: pt-sheet-headers
- **Severity**: error
- **Type**: schema
- **Pattern**: A write to a tab whose row 1 differs from the Workbook Layout table in `references/schemas.md`; a workbook created with tabs missing, misnamed, or out of order; or an edit to a tab the layout doesn't list.
- **Message**: The workbook's tabs and header rows match the layout exactly.
- **Fix Action**: Stop writing to the mismatched tab, name the difference, and repair it on the user's yes per the Header Check in `references/schemas.md`.
- **Applies To**:
    - Personal Trainer Record (Google Sheet)

---

## Verified Save

- **Id**: pt-verified-save
- **Severity**: error
- **Type**: semantic
- **Pattern**: A reply says a change is saved, logged, recorded, or updated in the sheet when that range was not read back and matched in the same turn, or when the session is in attachment mode.
- **Message**: A change counts as saved only after it is read back from the sheet.
- **Fix Action**: Read the written range back; on a mismatch or failure, name the tab and hand back its part of a Sheet Update Block. In attachment mode, hand back the block with its unsaved line.
- **Applies To**:
    - write-point responses

---

## Sheet Update Block Completeness

- **Id**: pt-update-block-complete
- **Severity**: error
- **Type**: schema
- **Pattern**: An update block missing the `# Sheet update - Personal Trainer Record - <date>` heading or the closing `REPLACE meta` section; a section that separates columns with anything other than tab characters; a `REPLACE` section carrying only the changed rows; a missing section for a tab the write point changed; or a reply without the line saying the update is unsaved until pasted.
- **Message**: An update block carries every changed tab, pastes cleanly into cells, and says it is unsaved until pasted.
- **Fix Action**: Rebuild the block per Sheet Update Block in `references/schemas.md`.
- **Applies To**:
    - attachment-mode write-point responses
    - failed-write responses
