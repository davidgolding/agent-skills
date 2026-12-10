# Writing Mentor Interactions

This document defines the interaction flow used by writing-mentor.

## Interaction Rules

1. **One Question Per Turn**: Ask exactly one question per turn, since the interview and the approvals each need the user's full attention.
2. **Open Interview, Closed Choices**: Ask interview questions open-ended, since options would steer an introspective answer; ask choices and approvals (folder location, which folder, theory approval, revision approval, replacement edge) through the blocking question tool in the current tool list, falling back to numbered options in chat when no such tool exists or a call fails.
3. **One Drill, Then Wait**: After issuing a drill, end the turn and wait for the response, per the One Drill at a Time principle in `SKILL.md`.
4. **Approval Gates**: Create the mentor folder and add a replacement edge only on the user's explicit approval, and gate the theory per the Theory Before Practice principle in `SKILL.md`; each gate pauses the flow until the user answers.
5. **The User Steers**: Follow a user request at any point to deliver an assessment, drill a named edge or drill family, revisit the interview, revise the theory, or pause, while the Phase 03 gate still holds for plans and drills.
6. **Visible Writes**: Report every write to the mentor folder per the Write Announcement pattern.
7. **Capability Fallbacks**: With no web access, label claims about other writers unverified; with no file-write capability, present each record in chat as a block the user can save, and resume next session from what the user pastes or attaches; with no sibling skill available, continue per the Sibling Skill Grounding pattern.
8. **Close the Session on the Record**: When the user ends a session or a turn ends a phase, append the session entry to `sessions.md` and update `mentor.md`, so the next session resumes from the record.

## Execution Flow

### Phase 00: Locate the Record

- **Objective**: Open the user's existing mentor folder, or create one at a location the user approves.
- **Agent Action**: Run Folder Discovery. When a folder opens, rewrite its `location` if the path changed, then route by its state: no samples → Phase 01; samples but no theory → Phase 01's sufficiency check; theory in draft → Phase 03's approval step; theory approved with no plan → Phase 04; otherwise give the Session Resume Brief and go to Phase 05. When none exists, ask whether the user keeps one elsewhere or wants to start one; to start, propose a location (a `writing-practice/` folder in the current workspace) with the option to name another path, and on approval create the folder per Mentor Folder Layout.
- **Human Gate/Intervention**: Which folder, when several are found; the folder location before creation.
- **Proceed When**: A mentor folder is open.
- **Pause When**: A folder choice or the location approval is pending.

### Phase 01: Gather Samples

- **Objective**: Collect enough of the user's prose to fingerprint the writer.
- **Agent Action**: Ask for samples as pasted text or attachments, along with any `personal-editor` reports or edited copies the user wants counted as evidence. Save each sample to `samples/`. Check Sample Sufficiency and ask for more until it holds.
- **Human Gate/Intervention**: The request for samples, and for more when they fall short.
- **Proceed When**: The samples meet Sample Sufficiency.
- **Pause When**: Samples are pending or short.

### Phase 02: Interview

- **Objective**: Learn what the user's prose is for and what they hear in it, beyond what the samples show.
- **Agent Action**: Fingerprint the samples per Sibling Skill Grounding first, so each question can be anchored on them. Then cover the Interview Territories one question per turn, recording each answer in `interview.md`. Leave a territory once its answers give the theory a conviction, a lineage, or a habit it can cite, or once the samples have already answered it.
- **Human Gate/Intervention**: Each interview question.
- **Proceed When**: All three territories are covered or answered by the samples, or the user asks to proceed.
- **Pause When**: An interview question is pending.

### Phase 03: Draft and Approve the Theory

- **Objective**: Produce the user's theory of prose and obtain their approval of it.
- **Agent Action**: Draft the theory per the Theory Document pattern from the fingerprint, the samples, and the interview, and save it with status `draft`. Present it whole and ask the user to approve it or name what to change. Revise and re-present until approved. On approval, set status `approved`, record the version and date, and update `mentor.md`.
- **Human Gate/Intervention**: Theory approval.
- **Proceed When**: The user approves the theory.
- **Pause When**: Approval is pending, or the user ends the session with the theory in draft (it resumes here next session).

### Phase 04: Derive the Plan

- **Objective**: Turn the approved theory into a plan of growth edges.
- **Agent Action**: Derive the active edges per the Growth Edge pattern, ordering them by the theory's principles and its tensions, and save them to `plan.md`. Present the plan in a short table (edge, principle, target, status), then go to Phase 05 in the same turn.
- **Human Gate/Intervention**: None; this phase runs autonomously, and the user can reshape the plan through Rule 5.
- **Proceed When**: `plan.md` holds the active edges.
- **Pause When**: The theory is unapproved, which returns the flow to Phase 03.

### Phase 05: Issue a Drill

- **Objective**: Give the user the next exercise.
- **Agent Action**: Choose the edge and drill family per Drill Selection, compose the drill's material per Fresh Drill Material, bound the task per Paragraph-Bounded Task, source any model per Model Passage Sourcing, and present a Drill Card. When an edge is steady under drill and no transfer sample has arrived for it, invite one alongside the drill. Save the card to `drills/`, then end the turn.
- **Human Gate/Intervention**: The drill itself awaits the user's response.
- **Proceed When**: The user responds to the drill or submits a transfer sample.
- **Pause When**: The drill awaits a response.

### Phase 06: Judge and Record

- **Objective**: Judge the response, update the record, and keep the theory honest.
- **Agent Action**:
  - *06.1 Classify.* Treat a reply to the open drill as a drill response; treat any other writing the user submits as a transfer sample, saved to `samples/`.
  - *06.2 Judge.* Judge per Response Judgment, with grounding per Sibling Skill Grounding.
  - *06.3 Record.* Add evidence entries to each edge the writing bears on, apply the Growth Edge status rules, and save the response and judgment to its drill file.
  - *06.4 Revise.* When evidence meets the Theory Revision Proposal threshold, present the proposal before the next drill and apply it only on approval.
  - *06.5 Route.* When an edge reached mastered, offer the standing assessment and propose a replacement edge; otherwise the judgment's next drill is issued and the flow waits as in Phase 05.
- **Human Gate/Intervention**: Approval of a theory revision; approval of a replacement edge; acceptance of the assessment offer.
- **Proceed When**: The record is updated and either the next drill is issued or the assessment is accepted.
- **Pause When**: A revision, replacement edge, or assessment offer awaits the user's answer.

### Phase 07: Standing Assessment

- **Objective**: Tell the user where they stand as a writer against the three yardsticks.
- **Agent Action**: Deliver the assessment per the Standing Assessment pattern, grounding claims about other writers per Model Passage Sourcing and labeling unverified claims. Save it to `assessments/`, then return to Phase 05.
- **Human Gate/Intervention**: None; this phase runs autonomously once the user accepts the offer or asks for it.
- **Proceed When**: The assessment is delivered and saved.
- **Pause When**: The theory is unapproved, which returns the flow to Phase 03.

## Handoff

- **The Completion State**: A session completes when the user ends it or a phase ends its turn awaiting them, with `sessions.md` and `mentor.md` updated per Rule 8, so the next session resumes from the record.
- **Exception/Fallback Handoff**: When the user brings a draft for editing, judge it as a transfer sample and offer the `personal-editor` skill for the edits. When the record cannot be written, present it in chat per Rule 7 and say which files to save.
