# Onboarding Protocol

The onboarding workflow starts when the workbook resolved per Connection Resolution in `references/schemas.md` has no data rows in its `profile` tab, or when no workbook exists and the user says they are starting fresh. Present questions sequentially, asking one question at a time. When options are bounded (such as schedule days or primary modality), offer them as a short numbered list the user can answer with a number or in their own words; use open questions for narrative history, goals, and injury backgrounds. Present the captured profile summary to the user for explicit confirmation before writing anything to the sheet.

## Sequence

1. **Goals**: Record desired physical adaptations and target completion dates. When multiple goals are stated, establish which goal takes primary programming priority.
2. **Training history and current capacity**: Gather narrative training background, years of consistent lifting or running, recent performance numbers (e.g., estimated 1RMs, recent 5k times), and current weekly frequency.
3. **Equipment and schedule**: Document accessible training environments (commercial gym, home barbell setup, dumbbells, bodyweight only) and confirm realistic weekly commitment (available training days and minutes per session).
4. **Preferences**: Note preferred training styles, disliked movements, and areas of enthusiasm across strength, cardio, HIIT, and mobility/yoga.
5. **Medical screen**: Administer a thorough clinical intake: current diagnosed medical conditions, current medications (noting exertion-relevant effects), past injuries and surgeries with resolution status, pregnancy status where applicable, and cardiac or cardiovascular flags (exertional chest pain, unexplained syncope, structural heart conditions).
6. **Baseline measurements**: Gather available physical markers (bodyweight, benchmark lift loads, resting heart rate) as the first rows of the `measurements` tab. Missing numbers may stay unrecorded until tested.

## Deriving Contraindications

Derive the `contraindications` rows from the step-5 medical screen per the procedure and condition-to-movement translation table in `references/safety.md`, which is authoritative for this step. This translation is what makes decisive programming safe, and what prevents the Contraindication Miss sharp edge.

## Closing Onboarding

1. Present the complete intake summary back to the user in plain language—detailing goals, schedule limits, and derived movement contraindications—allowing the user to confirm or adjust before saving.
2. Upon user confirmation, generate the initial program—a `program` block and an integrated `week_template` tailored to available equipment and weighted toward the primary objective.
3. Persist the record per the onboarding-close row of the Write Points table in `references/schemas.md`:
    - **Connector mode**: create the workbook if it does not exist (Creating the Workbook), write `meta`, `profile`, `goals`, `contraindications`, `program`, `week_template`, and `measurements`, leave `log`, `block_summaries`, and `learnings` holding only their header rows, and read everything back.
    - **Attachment mode**: hand back a Sheet Update Block that replaces each written tab.
    - **No workbook and no connector**: hand back a Creation Block.
4. Deliver the first week's training schedule to the athlete.
