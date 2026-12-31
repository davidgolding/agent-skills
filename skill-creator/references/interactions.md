# Skill Creator Interactions

This document defines the interaction flow used by skill-creator.

## Interaction Rules

1. **One Question Per Turn**: Ask exactly one question per turn, choosing the single most useful one, since stacked questions get diluted answers.
2. **Single-Select by Default**: Use single-select to choose one direction, priority, or next step. Word a yes/no or batch confirmation so that agreeing accepts the recommended option.
3. **Multi-Select for Compatible Sets**: Use multi-select only for items that can all coexist — goals, constraints, non-goals, success criteria — since a forced single pick would drop real requirements; follow up on which is primary when priority matters.
4. **Blocking Question Tool**: Ask through the blocking question tool in the current tool list, matched by capability; load its schema through the host's tool-discovery mechanism when it is listed but unloaded. Fall back to numbered options in chat when the list holds no such tool or a real call returns an error. Ask an open-ended question (Rule 5) through the tool's free-text form, or as a plain chat question when no tool exists. The tool keeps a free-text answer, so this default covers opening and elicitation questions too.
5. **Open-Ended When Genuinely Open**: Use the open-ended form in exactly three cases: (a) the answer is narrative; (b) the question is diagnostic or introspective and options would steer the answer; (c) 3–4 distinct, plausible options cannot be written without padding. Anchor it on something concrete ("Walk me through the last time the agent got this wrong.") and state the question itself, inviting a full answer.
6. **Ask Only for User Decisions**: Check whether the workspace, the skill's files, or another reachable source answers a question before asking it; when one does, use the answer and cite it. Ask the user for intent, audience, preference, and scope, and take structure and naming from workspace conventions. Keep asking unrelated questions while a lookup runs.
7. **Recommend What the Goal Needs**: Recommend an addition the user did not name only when the user's goal fails without it or its absence lets a defect reach users undetected. Present an addition that is costly to retrofit — a persisted format, a shared interface, a security boundary — as an explicit choice without a recommendation. Offer every other addition as a non-default option or list it with the deferrals. Keep each recommendation at or above the scope the user asked for; this rule governs recommendations, and questions stay free to explore.
8. **Settled Decisions Stand**: Classify each decision the conversation carries as **settled** (the user chose with a trade-off or alternative in view), **directive** (the user asserted a choice nobody examined), or **unlabeled** (only the agent proposed it). Label a settled decision `user-directed` when the user chose among shown options and `user-approved` when the user assented to a proposal whose trade-off was shown, basing each label only on what the user did. Reuse settled decisions as given. Challenge each directive exactly once — as a probe in Phase 03.3, or as a call-out in the synthesis on the fast path — and record the outcome as a Key Decision. Reopen a settled decision only on evidence: continue when nothing contradicts it, add a call-out when it is workable but suboptimal, and pause as blocked when it is infeasible. Report defect evidence at full severity whatever the label.
9. **Adjacent-Workflow Offer**: When the request, at intake or as dialogue clarifies it, is a whether-to-commit choice between containers for this workspace — a skill, an `AGENTS.md`/`CLAUDE.md` instruction, a hook, a slash command, an MCP server, or an existing third-party skill — offer once to settle that choice first, putting the reason in the question. On accept, compare the containers against the workspace, recommend one, and continue here when a skill wins; on decline, continue unchanged. Either outcome settles the Attachment gap in Phase 03.2.
10. **Escalate to a Spike**: When a decision would be costly to reverse after drafting and dialogue cannot settle it — trigger wording against near-miss prompts, an instruction the agent may or may not follow, script versus prose — offer once to settle it with a small Phase 09-style trial before the synthesis. On decline, record the chosen option as an assumption.
11. **Offers Fire at the Decision**: Evaluate each conditional offer (Rules 9 and 10, the vocabulary lens, the blindspot pass) immediately before raising the decision it affects, per the State-Anchored Conditional Offer pattern, and make it once per decision or territory. In a run with no user present, apply the Design for the Thousandth Invocation fallback.

## Execution Flow

### Phase 00: Route the Request

- **Objective**: Send the request down the one route that fits before any other phase runs.
- **Agent Action**: First load learnings per `references/learnings.md` (Storage, then Reading). Take the request from the invoking message; when it carries none, ask: "What skill would you like to build together? Describe the feature, ability, or agentic workflow you have in mind." Then classify it:
  - *Brainstorm* — create a skill, or materially change one, whose contents are not yet fully specified → Phase 01.
  - *Measure* — evals, benchmarks, trigger testing, or description tuning on an existing skill → Phase 09.
  - *Direct* — a factual question, or one change whose exact edit the user stated → answer it; for an edit, show the change, end the turn for approval, apply it, run the Validation Pass on the edited file, and go to Phase 10.
  - *Learning retrofit* (Direct) — adding the Learning apparatus to an existing skill → show the planned additions: `references/learnings.md` from `templates/learnings-template.md`, `scripts/locate-learnings.sh` copied from this skill's `scripts/`, the For Learning bullet and Learnings First principle from the Standardized Skill Structure pattern, the `Cleared Bundled File: scripts/` pattern, and the replacement of a Reference System Usage block that departs from the verbatim block in the Standardized Skill Structure pattern; end the turn for approval, apply them, run the Validation Pass on each changed file, and go to Phase 10.
  Classify a request that fits both Measure and Brainstorm as Brainstorm; the closing summary then recommends Phase 09.
- **Human Gate/Intervention**: The description question when the request is empty; the Direct edit or retrofit approval; Rule 9 when the request questions the container itself.
- **Proceed When**: A route is chosen.
- **Pause When**: The description question or the Direct edit or retrofit approval is pending.

### Phase 01: Resume and Carry Forward

- **Objective**: Build on existing work and decisions in place of re-deriving them.
- **Agent Action**: When the user references an existing skill, document, or earlier brainstorm, or a `temp-requirements*.md` remains in the workspace root, read it and summarize its state in a few lines. Classify every decision the conversation already carries per Rule 8.
- **Human Gate/Intervention**: When something exists to resume, ask: "Found an existing [skill | requirements document] for [topic]. Revise it in place, refactor it into the standard structure with its behavior intact, use it as input to a new skill, or start fresh?"
- **Proceed When**: The resume choice is made, or nothing exists to resume.
- **Pause When**: The resume question is pending.

### Phase 02: Assess Scope

- **Objective**: Size the work, confirm it is one skill, and set the run's shape.
- **Agent Action**:
  - *Tier.* Classify from the request and a light look at the named files: **Lightweight** — one well-bounded behavior with low ambiguity (a description fix, one added rule); **Standard** — a new skill or a bounded change with several decisions; **Deep-feature** — cross-cutting or ambiguous work within an established invoker, trigger domain, output, and phase structure; **Deep-product** — any of those four unresolved, including in a half-formed existing skill. When scope is unclear, ask one targeted question; when it stays uncertain, take the heavier tier, since an under-tiered run skips confirmation. Lightweight takes the light 03.1 scan and states one direction in Phase 04.
  - *Fast path.* When the request already states acceptance criteria, patterns to follow, exact behavior, and a bounded scope, go from the tier straight to Phase 05.
  - *Coherent-work gate.* When the request holds more than one independently deliverable skill — each with its own trigger domain and definition of a correct result, each useful without the others — propose the breakdown, ask which skill this session builds, and keep the rest as context for How This Work Fits Together. Keep the request whole when its parts only work together, when a split would force one part to invent another's behavior, or per the Coverage Within One Skill principle.
  - *Tripwires.* Flag unfamiliar territory when the user signals missing knowledge of skill design or of the skill's subject ("I don't know what's possible here"). Flag a vocabulary gap when the request describes in everyday words something its field has established names for.
  - *Progress list.* At Standard and Deep, create the host's task list per the Outcome-Named Progress List pattern: Check what already exists; Ask scoping questions; Weigh approaches and recommend; Confirm scope before writing; Write the requirements; Draft the skill files.
- **Human Gate/Intervention**: The tier question when scope is unclear; the coherent-work choice when the gate splits the request.
- **Proceed When**: The tier is set and the work is one skill — to Phase 03, or to Phase 05 on the fast path.
- **Pause When**: Either question is pending.

### Phase 03: Understand the Skill

- **Objective**: Reach a concrete, shared understanding of the skill before approaches are weighed.
- **Agent Action**:
  - *03.1 Context scan.* Read within these bounds, which keep sibling work private: the workspace's agent-instruction files (`AGENTS.md`, `CLAUDE.md`, or equivalents), the skill under edit, and the files and folders the request names. Carry each constraint those files set — where skills live, naming, registration after creation — into the requirements with its source. Lightweight: search those bounds for the topic and existing coverage, then move on. Standard and Deep: dispatch one background extraction subagent per the Delegated Work Briefs pattern to quote the relevant files within ~20 reads, to bound cost, returning a quote sheet of at most 40 lines with `file:line` pointers; keep the dialogue moving and wait for it only when Phase 04 needs it. Query external sources per the Opt-In External Context pattern. Verify each claim about existing files before stating it and label unchecked ones as assumptions; leave file layout and scripts to drafting unless they are the decision itself.
  - *03.2 Pressure test.* Read the opening for rigor gaps, silently. Each gap found becomes one probe in 03.3; a well-framed opening may yield none.

    | Tier | Gap | Probe when present |
    |---|---|---|
    | Lightweight | Real problem; existing coverage; better framing at no cost | Weigh internally |
    | Standard and up | Evidence: need asserted, nothing already done | "What's the most concrete time you've already done this with an agent — a prompt you reuse, a correction you keep making?" |
    | Standard and up | Specificity: invoker or output too abstract | "Give one real prompt that should trigger it and what the output should then contain." |
    | Standard and up | Counterfactual: today's behavior unknown | "What does the agent do today without the skill, and what does fixing that output cost you?" (sets the eval baseline) |
    | Standard and up | Attachment: a container is assumed and Rule 9 has not settled it | "What is the smallest form that delivers this — an AGENTS.md line, a slash command, a hook, a one-file skill?" |
    | Deep | System fit | Whether it fits or fragments the existing skill set, overlapping triggers included |
    | Deep-product | Durability, collision, failure | Which instructions a stronger model would make redundant; which adjacent skill it could become; what would stop it triggering |

    Also weigh internally whether a nearby framing adds value at no added carrying cost, and whether the highest-leverage move is the request as framed, a reframing, one addition, a simplification, or nothing. Count a settled decision as already probed, and add each directive's one challenge to the probes.
  - *03.3 Dialogue.* Ask what the user already thinks before offering ideas; move from problem, audience, and value to constraints, exclusions, and edge cases; bring alternatives and challenges.
    - Put each 03.2 probe to the user as its own open-ended question, all before Phase 04 and Attachment last; record an answer that shows uncertainty as an explicit assumption.
    - When the user's account of an existing skill contradicts its files, show the lines and ask which is intended.
    - *Vocabulary lens.* On a vocabulary gap, open the first reply, before any question, with the field's terms: each term's plain meaning, the request words it names, and the request it now lets the user make, adding an example link only when opened and confirmed in this run. Drop a term the user rejects; raise the tier when the terms reveal larger work.
    - *Blindspot pass.* Offer it per Rule 11 on flagged territory, or once two consecutive answers show the user cannot weigh the options (as distinct from being undecided): "Part of this sits in territory you've flagged as unfamiliar ([territory]). I can map the decisions you'll face there, the realistic options, and my default for each, so you choose rather than guess — or we continue and I record defaults as assumptions." On accept, show 3–7 items of at most four lines, ordered by how much each changes the skill: decisions (in the user's words; why it matters here; 2–4 defensible options; the default) and hazards (what silently bites, stated as a constraint). Ground skill-design items in `references/patterns.md`, `references/sharp-edges.md`, and `references/validations.md`, external items in sources, and label the rest "unverified"; show what the sources already settle as settled, with citations. Follow with one multi-select — "Which do you want to walk through now? Anything unselected takes the default as a recorded assumption." — and walk the selected items one per turn as single-select menus.
    - When the skill serves a team, establish whose needs it serves and where they differ, and scope to the primary one.
    - Before leaving, run an integration check: when two answers plus a default produce a consequence the user is unlikely to have tracked, probe it open-ended now.
- **Human Gate/Intervention**: One question per turn per the Interaction Rules.
- **Proceed When**: The invoker and executing agent are named or marked unknown, the skill's intended result is stated, the scope boundaries that matter are known, success signals are known or recorded as assumptions, every 03.2 probe is asked or recorded as an assumption, and no integration-check question is pending — or the user asks to proceed.
- **Pause When**: Any of those conditions remains open.

### Phase 04: Explore Approaches

- **Objective**: Weigh the plausible directions before committing to one.
- **Agent Action**: When several plausible directions remain, propose 2–3, including one non-obvious angle (inversion, constraint removal, or an analogy from another domain) and, when useful, one higher-upside challenger; otherwise state the recommended direction. Sharpen any approach that would fit any workspace against the 03.1 quote sheet, or replace it. Give each a 2–3 sentence description, pros and cons, key risks, and when it fits, at the level of mechanism and skill shape; at Deep-product, make alternatives differ in who invokes the skill, what it produces, or where it stops. Note whether each reuses an existing pattern, extends a capability, or builds new. Present every approach first, then recommend per Rule 7 the one that meets the goal with the least added scope.
- **Human Gate/Intervention**: The user selects an approach after seeing all of them, so the recommendation follows rather than anchors.
- **Proceed When**: The user selects an approach, or one approach is clearly best and the recommendation is stated.
- **Pause When**: Several directions remain and none is selected.

### Phase 05: Scoping Synthesis

- **Objective**: Give the user a last, whole-picture chance to correct scope before requirements are written.
- **Agent Action**: Resolve any question that cannot be defaulted, then compose per the Two-Stage Scoping Synthesis pattern and choose the path from two signals, blocking questions asked and tier:
  - *Path A* — Lightweight with no blocking question asked (tier, coherent-work, dialogue, or approach): emit `Proposing: [1–3 line shape]. No open decisions — [writing the requirements now | drafting the skill files now]. Interrupt if the shape is wrong.` and continue in the same turn.
  - *Path B* — every other case, a richly pre-loaded Standard or Deep request included: present the synthesis, then ask open-ended per Rule 5(b): "Confirm and I'll [write the requirements | draft the skill files] next, drawing on our dialogue and this synthesis. Or tell me what to change — even something captured correctly earlier." Name the step that actually follows.
  After a revision, integrate it, re-present, and wait again. Track revisions by underlying decision; when the same decision is revised a second time, ask through the blocking tool: `Proceed to [the next step]` / `Hold off — keep discussing`. When the user signals a different workflow, end this one, name the workflow they appear to want, and offer to load it.
- **Human Gate/Intervention**: The Path B confirmation; the soft-cut question.
- **Proceed When**: Path A is announced, or the user confirms or chooses Proceed at the soft-cut.
- **Pause When**: Path B awaits confirmation, or a revision is being re-presented.

### Phase 06: Claim Verification

- **Objective**: Check each factual claim the requirements will make with a reader who did not see the dialogue.
- **Agent Action**: Run on Path B when the requirements will assert checkable facts — that a file, rule, or behavior exists or is absent, a length, a path. Dispatch one verifier per the Delegated Work Briefs pattern as the Path B question goes up, with the one-line claim list and the quote sheet: within ~15 reads, return per claim confirmed (`file:line`), refuted (evidence), or unverifiable. When dispatch fails, verify inline before Phase 07.
- **Human Gate/Intervention**: None; this phase runs autonomously.
- **Proceed When**: Every claim has a verdict, or the run is on Path A or has no checkable claims.
- **Pause When**: Phase 07 holds until the verdicts arrive.

### Phase 07: Capture the Requirements

- **Objective**: Persist the confirmed scope as a temporary document fit for drafting.
- **Agent Action**: Write the document per the Requirements Document and Temporary Intermediate Artifacts patterns whenever the dialogue produced decisions the drafting step needs under stable IDs, correcting refuted claims and labeling unverifiable ones as assumptions. Check the written file against `requirements-ready-for-drafting` in `references/validations.md`, fixing per its Fix Action and rechecking. A *brief-alignment* run — Lightweight on Path A, whose decisions fit in the `Proposing:` line — keeps that line as its brief in place of the document.
- **Human Gate/Intervention**: The targeted question a scope-changing fix requires.
- **Proceed When**: The document passes every readiness check, or the run is brief-alignment.
- **Pause When**: A scope-changing fix awaits the user's answer.

### Phase 08: Handoff and Drafting

- **Objective**: Offer the next step and carry it out.
- **Agent Action**:
  - *08.0 Caller return.* When the invocation's arguments begin with `mode:return-to-caller`, strip that token, run the flow unchanged, and in place of 08.1–08.3 end with a fenced YAML block holding `status` (complete or blocked), `requirements_path` (exact path or null), `brief` (the `Proposing:` line or null), `resolve_before_drafting` (list), and `key_decisions` (list, each with its provenance class).
  - *08.1 Menu.* A brief-alignment run goes straight to 08.2. Otherwise, when `Resolve Before Drafting` holds items, ask them one at a time; when the user wants to proceed anyway, convert each into a decision, assumption, or `Deferred to Drafting` question first. Show the options that apply, numbered from 1:
    - **Draft the skill files (Recommended)** — when `Resolve Before Drafting` is empty.
    - **Review the requirements first** — a fresh-context check of the document against `requirements-ready-for-drafting`, then this menu again.
    - **More clarifying questions** — back to Phase 03.3, then Phases 05 and 07 again to update the synthesis and the document, then this menu.
    - **Cancel and clean up** — delete the document and end.
    Use the blocking question tool when the option count fits its cap; otherwise list the options in chat with "Pick a number or describe what you want." Match a typed number against the list as rendered, and treat free-form text that matches no option as clarification. Open with `Brainstorm complete.` and `Requirements: <absolute path>`; when the user pauses on open questions, open with the paused summary from 08.3, whose override sentence stays because hiding the draft option withholds only the recommendation.
  - *08.2 Draft.* Write the skill's files per the Standardized Skill Structure pattern from the requirements document or the brief, including `references/learnings.md` and `scripts/locate-learnings.sh`, record any file the user cleared per the Gated Bundled Files pattern, run the Validation Pass on every generated file, then delete the document by its exact path.
  - *08.3 Closing summary.* Completed: `Skill creation complete!`, the files created or updated, `Key decisions:` as bullets, any `Unresolved validations:` from the Validation Pass, `Recommended next step: measure the skill (Phase 09).`, and `Temporary requirements cleaned up.` Paused: `Brainstorm paused.`, `Requirements: <absolute path>`, `Drafting is held on:` with the open questions, and `Say the word and I'll proceed anyway, recording each as an assumption or a question deferred to drafting.` Cancelled: `Session cancelled. Temporary requirements cleaned up.`
- **Human Gate/Intervention**: The menu, through the blocking question tool.
- **Proceed When**: Draft — the Validation Pass is done, the summary is shown, and the document is deleted; Cancel — the document is deleted.
- **Pause When**: The user picks More clarifying questions or Review, or pauses on open questions.

### Phase 09: Evaluate

- **Objective**: Measure how a skill triggers and performs, and improve it under human review.
- **Agent Action**: Build an eval set of 8–10 should-trigger prompts, 8–10 near-miss negatives that belong elsewhere, and 2–3 task prompts with pass criteria, and present it for approval. Trigger check: give a fresh subagent the skill's description and each prompt and record whether it would load the skill, including other descriptions only when the user names them. Task check: run each task prompt in fresh subagents with the skill and without it, three runs each, graded against the criteria. Report in chat per the Progressive Output Disclosure pattern: a table of trigger precision and recall, task pass rate with the skill and at baseline, and run-to-run variance, with per-prompt results on request. Propose changes per the Eval-Driven Iteration Loop pattern; apply approved changes, run the Validation Pass on each changed file, and rerun the full set.
- **Human Gate/Intervention**: Approval of the eval set, and review of each round's proposed changes before they are applied.
- **Proceed When**: The user approves the set or a round's changes.
- **Pause When**: Approval is pending. End the phase with the latest report as final when the user says to stop, when a round shows no recurring failure, or when the user's reply to a round gives no feedback on it.

### Phase 10: Capture and Promote Learnings

- **Objective**: Leave this skill's memory bank holding every lesson the run surfaced, and offer to carry confirmed lessons into the reference files.
- **Agent Action**: Run at the end of every route and on a cancel or pause. Review the run for departures per Capture in `references/learnings.md` — corrections, failed validations, overridden gates, failed evals, workarounds, or components worth enhancing in skill-creator itself — and write or update entries as Capture directs. Then, for each entry that became confirmed, run Promotion: show the edit to skill-creator's own file and end the turn for approval. Record only lessons about skill-creator's own components, since a skill under edit keeps its own memory bank for its own runs.
- **Human Gate/Intervention**: The promotion approval, one confirmed entry per turn.
- **Proceed When**: Capture is written and every confirmed entry is promoted, declined, or held for the next attended run.
- **Pause When**: A promotion approval is pending.

## Handoff

- **The Completion State**: Brainstorm route — Phase 08's Proceed When holds. Measure route — the user has the final eval report. Direct route — the answer is given, or the approved edit or retrofit is applied and validated. Every route then ends when Phase 10's Proceed When holds.
- **Exception/Fallback Handoff**: On cancel, delete the requirements document by its exact path, run Phase 10's capture, show the cancelled summary from Phase 08.3, and end the turn. On a pause, keep the document, run Phase 10's capture, show the paused summary, and end the turn. With no writable memory bank folder, list the run's learnings in the closing output per Storage step 8 in `references/learnings.md`.
