# Personal Editor Interactions

This document defines the interaction flow used by personal-editor.

## Interaction Rules

1. **The Turn-Taking Paradigm**: End the turn whenever the user's input is needed, and let the conversation's natural back-and-forth carry the wait. Route through the platform's blocking question tool (e.g. `AskUserQuestion`) when offering the user a choice between concrete options, such as which of several attached files to edit first.
2. **Mode Transparency**: State the delivery mode in chat before or alongside the results — which format skill is editing the copy, or which fallback applies and why — so the writer knows where to look for the edits.
3. **State Retention**: Carry the text, the delivery mode, the format skill and its supported review features, the recurring-pattern labels already assigned, and each completed pass's findings forward in the conversation, so every output refers to the same text and the same labels.

## Execution Flow

### Phase 01: Intake and Delivery Mode

- **Objective**: Establish what text is being analyzed and how the results will be delivered.
- **Agent Action**: Determine whether the text is pasted or attached. For an attached file, identify its format and run Format Skill Discovery: scan the skills available in the session for one that writes the format, load it, and note whether it supports tracked changes, comments, and highlights. Select the delivery mode per the Format-Based Fallback pattern, and confirm each orchestrated sub-skill (`gmeu-copyeditor`, `prose-fingerprinter`, `rhetorician`) is available.
- **Human Gate/Intervention**: Required only when the text can't be obtained — the user resupplies it — or when several files are attached and the request leaves the order or target open, in which case the user picks through the blocking question tool.
- **Proceed When**: The text is readable and a delivery mode is selected.
- **Pause When**: The attached file or pasted text is empty or unreadable — ask the user to resupply it — or the target among several files is ambiguous.

### Phase 02: Analyze

- **Objective**: Run the four passes over the whole text.
- **Agent Action**: Execute the copyediting, prose-fingerprint, rhetorical-figure, and adjudication passes as distinct sequential passes, grounding each in its sub-skill, covering the text to its end, and grouping recurring patterns under labels for First-Instance Tagging.
- **Human Gate/Intervention**: None; this phase runs autonomously.
- **Proceed When**: All four passes have run across the full text.
- **Pause When**: Not applicable — length limits are the harness's to report; the passes run to completion once intake passes.

### Phase 03: Deliver

- **Objective**: Put the findings where the writer will review them.
- **Agent Action**: In native-copy mode, write `<name> (edited).<ext>` beside the original with the format skill, recording copyedits and anchored findings per the Native Review Markup and First-Instance Tag patterns, then read the copy back to confirm each annotation sits on its segment and the original is unchanged; post the File-Mode Chat Summary. In plain-text-copy mode, write the CriticMarkup-annotated copy beside the original and post the File-Mode Chat Summary. In chat-report mode, deliver the Four-Section Synthesized Report.
- **Human Gate/Intervention**: None; the user reviews the delivered copy or report.
- **Proceed When**: The deliverable passes the rules in `validations.md` for its mode.
- **Pause When**: A write fails and no alternate location works — report the failure and deliver the chat report so the findings are still in hand.

## Handoff

- **The Completion State**: The writer has the edited copy (with the original untouched) and the file-mode chat summary, or the four-section chat report; every finding sits on the segment it attaches to, each recurring tag traces to a first-instance comment, the caliber rating names its supporting evidence, and the writer's voice and intent are intact.
- **Exception/Fallback Handoff**: When the user's request conflicts with the guidance in `patterns.md`, `sharp_edges.md`, or `validations.md`, politely state the conflicting guidance and the reason behind it, then let the user decide how to proceed. When a sub-skill named in the Mandate is unavailable, state in chat which grounding was missing rather than presenting that pass's findings as rule-derived. When the format skill fails partway through writing the copy, keep the original untouched, report what happened, and deliver the four-section chat report instead.
