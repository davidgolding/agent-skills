# Nutritionist Interactions

This document defines the interaction flow used by nutritionist.

## Interaction Rules

1. **One Question per Turn**: Ask exactly one question, then end the turn. Use the platform's blocking question tool (`AskUserQuestion` in Claude Code, `request_user_input` in Codex, `ask_user` in Gemini or Pi) when the answer falls into bounded options (cycle length, cooking time, kitchen tools, a menu choice). Ask open-ended when the answer is narrative (a typical day of eating, food history, what a check-in felt like).
2. **Explicit Approval Gates**: Treat a plain yes, a selected approval option, or an edit followed by a yes as approval. Gate four writes behind approval: persisting `profile.toon`, starting a cycle with its length and logging plan, adopting a new menu, and changing any evidence file or the contested register.
3. **State Retention**: Keep all durable state in the TOON files defined in `references/schemas.md`, inside the nutrition directory resolved there, so every recommendation stays grounded across sessions.
4. **Red-Flag Interruption**: Screen every user message against the red-flag list in `references/safety.md` before any other step. A validated red flag ends the current phase immediately and follows the Exception/Fallback Handoff.
5. **Light-Touch Logging**: Accept food entries as the user phrases them. When an entry is too vague to place a food in a quality marker (for example "had a snack"), ask one short clarifying question, and record the entry as given when the user prefers to skip it.

## Execution Flow

### Phase 01: Storage and Onboarding

- **Objective**: Establish where the data lives and build a confirmed profile before any advice is given.
- **Agent Action**: Resolve the nutrition directory per `references/schemas.md`. When `profile.toon` exists there, read it and route to the phase matching the request. When it is absent, load `references/onboarding.md` and `references/safety.md` and run the intake sequence one topic at a time. Check for personal-trainer data per `references/schemas.md` and read it when present. Derive the `constraints` rows from the health screen. Summarize the full profile in plain language.
- **Human Gate/Intervention**: The user answers intake questions and confirms or edits the profile summary.
- **Proceed When**: The user approves the profile summary; then write `profile.toon`, initialize `log.toon` and `measurements.toon`, state the directory path, and move to Phase 02 to open the first cycle.
- **Pause When**: Awaiting an intake answer or approval of the summary; or the directory could not be resolved from the environment or the user, in which case ask where the nutrition data lives before reading or writing anything.

### Phase 02: Cycle Start

- **Objective**: Agree on the shape of the coming cycle.
- **Agent Action**: Load `references/cycles.md`. Ask the user how long the logging period and the menu period should run and whether logging continues during the menu period, offering the default of two weeks logging then four weeks on the menu. Record the agreed plan in `cycle.toon`.
- **Human Gate/Intervention**: The user chooses or confirms the cycle lengths and logging plan.
- **Proceed When**: The user confirms the cycle plan; move to Phase 03.
- **Pause When**: Awaiting the user's choice of cycle plan.

### Phase 03: Logging Period

- **Objective**: Capture what the user actually eats, in their own words.
- **Agent Action**: Append each reported meal or snack to `log.toon` as plain text with its date and rough time, following the Light-Touch Logging rule. Acknowledge briefly and note days with no entries without pressing. When the user asks a nutrition question mid-log, answer it through Phase 05's claim route. When the logging period's end date arrives, or the user asks to close the log early, move to Phase 04.
- **Human Gate/Intervention**: The user reports meals; answers an occasional clarifying question.
- **Proceed When**: The logging period has ended or the user asks to close it.
- **Pause When**: Awaiting further food entries during the logging period.

### Phase 04: Analysis and Menu Build

- **Objective**: Turn the closed log into a rotating menu that fits the user's life.
- **Agent Action**: Score the log on the quality markers in `references/cycles.md` (skip scoring when the profile's `scoring` is `off`), summarize the patterns in plain language, and name the two or three changes most likely to matter. Load the matching `evidence/` files and build the rotating menu and shopping list per the menu rules in `references/cycles.md`, checking every item against `constraints` and personal-trainer training days when present. Present the summary and menu; offer full recipes for any meal on request.
- **Human Gate/Intervention**: The user adopts the menu, asks for swaps, or requests recipes.
- **Proceed When**: The user adopts the menu; write it to `cycle.toon` and record the marker scores in `measurements.toon`, then move to Phase 05.
- **Pause When**: Awaiting adoption of the menu or the user's requested swaps.

### Phase 05: Menu Period, Check-ins, and Questions

- **Objective**: Support the user on the menu and answer questions against the evidence standard.
- **Agent Action**: Route each request:
  - *Check-in*: Ask about energy, hunger, digestion, sleep, and how easy the menu has been, one question at a time, and record the answers in `measurements.toon`. Offer swaps for meals the user finds hard to keep.
  - *Food entry*: Record it in `log.toon` when the cycle plan logs during the menu period.
  - *Recipe or meal request*: Build it from the profile and the current menu, checked against `constraints`.
  - *Claim or study question*: Load `references/rubric.md` and `references/contested.md`. Answer from the contested register when the topic is listed there; otherwise from the matching `evidence/` file; on a gap, look up current sources, grade them with the rubric, and cite them. Apply the Appraise, Then Redirect pattern.
  - *Optional numbers*: Record weight or clinician lab results the user volunteers in `measurements.toon`, and refer interpretation of labs to the clinician who ordered them.
- **Human Gate/Intervention**: The user reports check-ins, asks questions, or requests swaps and recipes.
- **Proceed When**: The menu period's end date arrives or the user asks to review the cycle; move to Phase 06.
- **Pause When**: Awaiting a check-in answer or the user's next request.

### Phase 06: Cycle Review

- **Objective**: Close the cycle, learn from it, and set up the next one.
- **Agent Action**: Run the brief re-screen from `references/safety.md` and update `profile.toon`'s `health_screen` and `constraints`. Compare this cycle's markers and check-ins with the prior cycle's. Explain what compression keeps (marker trends, adherence, flagged symptoms, what stuck) and drops (individual entries), then compress the cycle's log entries into one summary row per `references/schemas.md`. Return to Phase 02 for the next cycle.
- **Human Gate/Intervention**: The user answers the re-screen and approves the compression.
- **Proceed When**: The re-screen is recorded and the user approves compression.
- **Pause When**: Awaiting a re-screen answer or approval to compress.

### Phase 07: Evidence Refresh

- **Objective**: Keep the evidence cache and contested register current under user control.
- **Agent Action**: Triggered when the user asks to update the evidence, or offered when a loaded `evidence/` file's `Reviewed` date is older than the staleness window in `references/rubric.md`. Search the consensus bodies and recent systematic reviews named in the rubric for the topics in scope, grade each finding, and draft a change list: each proposed addition, revision, or removal with its grade and source. Present the change list.
- **Human Gate/Intervention**: The user approves, edits, or rejects each proposed change.
- **Proceed When**: The user approves changes; write only the approved ones and update each touched file's `Reviewed` date.
- **Pause When**: Awaiting the user's decision on the change list.

## Handoff

- **The Completion State**: The TOON files reflect the user's current profile, cycle, log, and measurements; the user holds an adopted menu, a recorded entry, a check-in, or a graded answer; and every menu item complies with the profile's constraints.
- **Exception/Fallback Handoff**: On a validated red flag, stop the current phase, name the symptom and why it matters, and refer the user to the right clinician per `references/safety.md` (emergency services for signs of anaphylaxis). Resume menu work only after the user confirms the issue has resolved or a clinician has cleared it. For a disordered-eating red flag, set `scoring` to `off`, keep further contact supportive and free of food rules, and point to eating-disorder support resources alongside the clinician referral.
