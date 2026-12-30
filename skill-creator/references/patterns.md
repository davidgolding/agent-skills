# Skill Creator Patterns & Anti-Patterns

This document defines the patterns and anti-patterns used by skill-creator.

## Patterns

- **Name**: Three-Layer Loading Pattern
- **Description**: Split a skill into three layers that load in sequence: frontmatter metadata (always indexed), the `SKILL.md` body (loaded on trigger), and the reference files (loaded when the agent reaches the state each governs). `references/learnings.md` loads first among the reference files, and the memory bank it locates stays outside the skill, read header-first so its cost stays bounded.
- **When**: Designing any skill, so each invocation carries only the context its current layer needs.
- **Example**:
```
    Metadata:  description in frontmatter
    Core:      SKILL.md with Mandate, Principles, Reference System Usage
    Resources: references/learnings.md (first), patterns.md, sharp-edges.md, validations.md, interactions.md (conditional)
    Memory:    <storage root>/<skill-name>/memory-bank.md on a coding harness, or the Doc `Agent Skills Learnings - <skill-name>` on a web host; outside the skill and the project
```

---

- **Name**: Assertive Trigger Description
- **Description**: Write the frontmatter description as one clause naming what the skill does and one naming when to use it ("Use when..."), with specific trigger terms, totaling 200–500 characters. Treat 1024 characters as the hard cap past which the skill fails to register. This entry owns the length band; other files cite it.
- **When**: Writing or revising any skill's frontmatter.
- **Example**:
```
    description: Draft one changelog entry per release from PRs merged since the last tag, grouped by change type. Use when the user asks for release notes, a changelog entry, or a summary of what shipped since a tag.
```

---

- **Name**: Standardized Skill Structure
- **Description**: Generate every skill as exactly `SKILL.md`, `references/learnings.md`, `references/patterns.md`, `references/sharp-edges.md`, `references/validations.md`, `scripts/locate-learnings.sh` (copied unchanged from skill-creator's own `scripts/`), and — when the skill has human-in-the-loop behavior — `references/interactions.md`, each reference file built from its file in `templates/`, named per `skill-kebab-case-file-names`, and passing the structure rules in `references/validations.md`. Route every pattern, failure mode, rule, and phase into its reference file so it loads only when the agent reaches that state.
- **When**: Drafting or editing any skill's files in Phase 08.
- **Example**:
```
    SKILL.md
      Frontmatter: name, description (Assertive Trigger Description; YAML-safe per skill-frontmatter-valid-yaml)
      # <Skill Name in Title Case>
      ## Mandate               one task-framed paragraph (Task-Criteria Mandate)
      ## Principles            "- **Bold Name**: principle", ordered core objective -> efficiency -> gatekeeping -> downstream-governing, ending with, verbatim:
        - **Learnings First**: Before acting on a request, read this skill's memory bank per `references/learnings.md` as advisory context, with the reference files governing any conflict, and record each qualifying departure there before the run ends.
      ## Reference System Usage, verbatim:
        You must ground your responses in the provided reference files, treating them as the source of truth for this domain:

        - **For Learning:** Always consult **`references/learnings.md`** first. This file locates the skill's memory bank outside the skill and the project, and governs reading, recording, and promoting learnings.
        - **For Creation:** Always consult **`references/patterns.md`**. This file dictates *how* things should be built. Ignore generic approaches if a specific pattern exists here.
        - **For Diagnosis:** Always consult **`references/sharp-edges.md`**. This file lists the critical failures and "why" they happen. Use it to explain risks to the user.
        - **For Review:** Always consult **`references/validations.md`**. This contains the strict rules and constraints. Use it to validate user inputs objectively.
        - **For Interacting:** Always consult **`references/interactions.md`**. This file governs human-in-the-loop checkpoints, approval gates, and handoffs.   <- only with interactions.md

        **Note:** If a user's request conflicts with the guidance in these files, politely correct them using the information provided in the references.

    Template fields beyond the obvious (fill from the requirements; separate entries with ---):
      [NAME]           Title Case in patterns.md and interactions.md; kebab-case in sharp-edges.md and validations.md; [SHORT_NAME] kebab-case
      sharp-edges.md   [SEVERITY] critical|high|medium|low; [DETECTION] natural-language description of what to detect
      validations.md   [SEVERITY] error|warning; [TYPE] regex (pattern on file text) | schema (structure, fields, enums, lengths) |
                       semantic (judgment) | syntax (well-formedness); several [PATTERN] or [APPLIES] values as nested bullets
      interactions.md  [PHASE_NUMBER] two digits, sub-steps labeled NN.N; [HUMAN_GATE] "None; this phase runs autonomously." when ungated
      learnings.md     fill only [NAME] and [SHORT_NAME]; every other line stays as the template has it (skill-learnings-template-match)
      patterns.md      include the Cleared Bundled File: scripts/ entry from the template unchanged
```

---

- **Name**: Validation Pass
- **Description**: Check a file against every rule in `references/validations.md` whose Applies To matches it. Apply `regex` rules as Python-compatible regular expressions in multiline mode, matching a pattern that opens with `(?s)^` against the whole file from its start; judge `semantic`, `schema`, and `syntax` rules by reading. Fix every `error`, and fix each `warning` whose fix keeps the requirements' intent. Recheck after each round, and list a rule that still fails after two fix attempts as unresolved. On a file edited at the user's request, report the violations it already held and fix them when asked.
- **When**: After writing or editing any skill file — Phase 08.2, a Direct edit, or a Phase 09 change.
- **Example**:
```
    Unresolved validations: skill-description-out-of-band (warning) — 512 characters; trimming drops a trigger term the user required.
```

---

- **Name**: Task-Criteria Mandate
- **Description**: Frame the Mandate as one paragraph naming the unit of work per invocation, the decisions it judges, the reference files those judgments ground in, and what a correct output contains, converting any implied role or expertise into those criteria.
- **When**: Drafting a Mandate, or rewriting a passage that assigns the agent an identity.
- **Example**:
```
    Before: "You are a seasoned release engineer who has shipped hundreds of changelogs."
    After:  "Draft one changelog entry per invocation from the PRs merged since the last tag. Judge each PR's user-facing impact against references/patterns.md. A correct entry groups changes by type and links every PR."
```

---

- **Name**: Affirmative, Grounded Instructions
- **Description**: Write each instruction as the action to take and its trigger; restate a prohibition as the correct action with the same scope. Express waits as ending the turn, choices as the blocking question tool, and gates as Proceed When / Pause When conditions. Write each paragraph as one line, since fixed-column wrapping only adds diff noise.
- **When**: Writing any line of a skill's files; checked by `skill-negative-polarity-instruction`, `skill-persona-identity-language`, and `skill-fictional-runtime-tokens`.
- **Example**:
```
    Before: "Never write files without asking."
    After:  "Before writing a file, show the planned change and end the turn for approval."
```

---

- **Name**: Conditional Interactions File
- **Description**: Generate `references/interactions.md` only when the requirements show human-in-the-loop behavior — mid-task prompts, multi-turn confirmation, approval gates, or gated state transitions — and add its "For Interacting" bullet to Reference System Usage. The promotion gate in `references/learnings.md` belongs to that file and counts toward neither side of this test.
- **When**: Choosing the generated skill's file set in Phase 08.
- **Example**:
```
    Plan-then-apply skill -> interactions.md with Plan and Apply phases
    One-pass formatter    -> the three core reference files
```

---

- **Name**: Gated Bundled Files
- **Description**: Keep a skill to `SKILL.md`, its reference files, and the storage probe script from Standardized Skill Structure. Propose any further reference file or `scripts/` entry only with a technical justification — logic that prose cannot express reliably, or content that measurably bloats a core file — and create it only after the user explicitly clears it. Record each cleared file in the skill's own `patterns.md` as a pattern named `Cleared Bundled File: <path>`, whose Description gives the justification and whose When says when to load or run it, so the clearance outlives the requirements document. Invoke a cleared script with the skill directory set inline in the same command, since the shell starts in the user's project and variables reset between calls, and choose the interpreter by test execution, since a name on PATH can be a stub.
- **When**: Behavior converges across eval runs into a repeated command sequence, or a reference file outgrows its role.
- **Example**:
```
    Proposal: "Trigger evals average three runs per prompt; a 40-line script replaces ~25 lines of arithmetic instructions. Add scripts/average_runs.py?"
    Cleared:  SKILL_DIR="<absolute path of the folder holding this SKILL.md>"; PY="$(for c in python3 python py; do "$c" -c '' 2>/dev/null && { echo "$c"; break; }; done)"; "$PY" "$SKILL_DIR/scripts/average_runs.py"
```

---

- **Name**: Cleared Bundled File: templates/
- **Description**: skill-creator keeps `templates/learnings-template.md`, `templates/patterns-template.md`, `templates/sharp-edges-template.md`, `templates/validations-template.md`, and `templates/interactions-template.md`, since each is the single owner of a generated file's layout and loads only while drafting.
- **When**: Writing the matching generated file in Phase 08.2.
- **Example**:
```
    Writing references/sharp-edges.md -> read templates/sharp-edges-template.md and fill it from the requirements.
```

---

- **Name**: Cleared Bundled File: scripts/
- **Description**: skill-creator keeps `scripts/locate-learnings.sh`, the storage probe fallback, since shell logic settles a writable memory bank folder deterministically on hosts where the prose steps in `references/learnings.md` cannot. Its copy is the source every generated skill's copy matches (`skill-learnings-template-match`), and each generated skill records its own clearance from `templates/patterns-template.md`.
- **When**: Storage step 6 in `references/learnings.md` calls for the fallback on a coding harness; a web host never runs it, per the Host Check in `references/learnings.md`.
- **Example**:
```
    SKILL_DIR="<absolute path of the folder holding this SKILL.md>"; SH="$(for c in sh bash dash; do "$c" -c ':' 2>/dev/null && { echo "$c"; break; }; done)"; "$SH" "$SKILL_DIR/scripts/locate-learnings.sh" skill-creator
```

---

- **Name**: Self-Contained Skill
- **Description**: Write every generated or edited skill as an independent unit whose files cite only its own folder, by relative path, so it installs and runs alone. Name another skill, or skill-creator's templates, scripts, or rules, only when the requirements record a user-stated dependency on it. Fill a template fully, carrying none of the template's provenance into the result.
- **When**: Drafting in Phase 08.2, a Learning retrofit, or any Direct edit to another skill.
- **Example**:
```
    Before: "It matches skill-creator's templates/learnings-template.md with only the skill name filled in."
    After:  "It governs how the skill finds its memory bank, reads it, records lessons in it, and promotes confirmed lessons into the reference files."
```

---

- **Name**: Single Owner Per Rule
- **Description**: State each normative rule — a check, cap, threshold, or output contract — in full at exactly one place (one R-ID in requirements, one entry across a skill's files) and cite it by ID or name everywhere else, adding only what is local. When adopting an external spec, state the commitment, cite it, and record only this work's deltas.
- **When**: A rule is needed in more than one section or file.
- **Example**:
```
    Owner: R4. Descriptions run 200–500 characters.
    Citer: - **Two-clause description** — keeps triggers specific. Governs R4.
```

---

- **Name**: Index-Layer Invariants
- **Description**: Place the few rules whose silent violation is costly — handoff gates, output-set limits — as Principles in `SKILL.md`, so they hold even when the agent acts before loading a reference file.
- **When**: A gate or limit would cause hard-to-detect damage if its reference file went unread.
- **Example**:
```
    - **Gate Before Handoff**: Offer the Draft option only after the requirements pass their readiness checks.
```

---

- **Name**: Design for the Thousandth Invocation
- **Description**: Build for every future user's environment: parameterize paths, check before reading, surface readable errors, and give each optional capability a declared fallback that keeps the same outputs — no subagents: run inline with the same budget; no blocking question tool: numbered options; no web access: label claims unverified; no user present: take recommended defaults as recorded assumptions.
- **When**: Writing any instruction that depends on a path, tool, or capability the host may lack.
- **Example**:
```
    Workspace-relative paths in place of /Users/<name>/repo.
    "Dispatch a subagent for the scan; when subagents are unavailable, run the same scan inline within the same read budget."
```

---

- **Name**: Behavioral Legibility ("No Surprise")
- **Description**: Show planned commands and file changes before running them, and obtain confirmation before any mutating command or side effect. Writes to the skill's own memory bank per `references/learnings.md` are the one exemption, since they stay outside the workspace and change no reviewed file: the memory bank folder on a coding harness, and on a web host the learnings Doc once its one-time notice is given, since that Doc sits in the user's Drive; promotion edits stay gated.
- **When**: Acting on the user's workspace.
- **Example**:
```
    "I will create deploy.sh in the project root and run it. Approve?"
```

---

- **Name**: Outcome-Named Progress List
- **Description**: In multi-phase runs, keep the host's task list as the user's view: name each task verb-first in five words or fewer for the outcome the user can hold the agent to; add a conditional task once its condition holds and the user is waiting on it; record a skipped task as skipped (a skipped status, or a `Skipped: <reason>` rename) and say why in chat. Each phase's own exit condition stays in charge.
- **When**: A run spans several phases and the host offers task tracking; without a task tool, carry on with the phases alone.
- **Example**:
```
    Verify claims against the files      (in place of: Phase 06 claim verification)
```

---

- **Name**: State-Anchored Conditional Offer
- **Description**: Detect an offer's condition early, then evaluate the offer immediately before raising each decision it affects; offer once per decision or territory and treat a decline as closing it.
- **When**: A skill makes an optional offer (a teaching pass, a spike, a handoff) whose trigger appears early but whose moment comes later.
- **Example**:
```
    Phase 02 flags unfamiliar territory -> the blindspot offer fires just before the first question into it.
```

---

- **Name**: Opt-In External Context
- **Description**: Query an external context source (chat history, tickets, wikis) only on the user's request. When its tools are present but unrequested, state once that the user can ask; when requested but unavailable, state once how to enable it. Cap the searches and return a digest.
- **When**: Organizational sources could inform the work but the user has not invoked them.
- **Example**:
```
    "Slack tools are connected — ask me to search them for earlier decisions on this topic."
```

---

- **Name**: Delegated Work Briefs
- **Description**: Brief a subagent with file paths and verbatim quotes in place of a re-narrated summary. Choose its model tier by task shape — extraction: cheapest capable; mechanical verification: mid-tier; dialogue and synthesis: the session model — unless the user names one. Pass settled decisions as bare scope — each with its rejected alternative and none of the arguments for it — plus "report any evidence that a settled decision cannot work". Validate what returns as data before using it.
- **When**: Dispatching any step to a subagent.
- **Example**:
```
    "Verify each claim against the files within ~15 reads; return per claim: confirmed (file:line), refuted (evidence), or unverifiable."
```

---

- **Name**: Two-Stage Scoping Synthesis
- **Description**: Compose the Phase 05 synthesis in two stages.
    - **Stage 1, internal:** sort scope into Stated (the user said it; settled decisions sit here with their provenance), Inferred (agent bets), and Out of scope.
    - **Stage 2, shown:** written in your own words, starting with the synthesis itself:
        - **The problem** — 1–2 sentences: who has it, what it costs now, what is true once solved; mark an inferred motivation as inferred.
        - **What we're building** — 1–3 forward-looking sentences of shape.
        - **Carrying forward** — one line per decision settled before this skill started: `Carrying forward: <decision> over <alternative> — <reason>.`
        - **Key trade-offs**, **What's not in scope**, **Call outs** — each rendered only when an item passes its keep test.
    - **Keep tests:** a trade-off stays when the user would be surprised not to see it; a deferral stays when a downstream reader would ask "why isn't X here?"; a call-out stays when the user can judge it without reading code and it is a real scope fork, a non-obvious inclusion or exclusion, a cheap-now-expensive-later bet, or a consequence of combining the user's answers.
    - **Size:** one spoken sentence per bullet. Combined bullets across the three conditional sections: Lightweight 0–1 (ceiling 2), Standard 2–4 (5), Deep-feature 3–5 (7), Deep-product 4–7 (9); above the ceiling, merge into higher-level decisions. Before emitting, re-cut any bullet that reads like a spec paragraph; give a Deep synthesis with zero call-outs a second look for filtered consequences.
    - **Routing after confirmation:** The problem → Problem Frame (expanded); What we're building → Summary; Stated → Requirements; Inferred items, trade-offs, and confirmed bets → Key Decisions; Out of scope and deferrals → Scope Boundaries; success signals → Success Criteria in place of the rows above; settled decisions → Key Decisions with their annotation.
- **When**: Phase 05, before `temp-requirements.md` is written.
- **Example**:
```
    **The problem:** Release notes are compiled by hand from merged PRs each release, take an hour, and miss user-facing changes inside refactor PRs.
    **What we're building:** A skill that drafts one changelog entry per release from PRs merged since the last tag, grouped by change type, for the user to edit before publishing.
    Carrying forward: Markdown output over HTML — the docs site renders CHANGELOG.md.
    **Key trade-offs:**
    - Draft for review over direct commit — the team edits tone before release
    **What's not in scope:**
    - Publishing to the release page — deferred
    **Call outs:**
    - Unlabeled PRs land under "Other"; I'm assuming that's acceptable
```

---

- **Name**: Requirements Document
- **Description**: Write `temp-requirements.md` as a lightweight PRD of what the skill does, leaving file layouts, scripts, and code to drafting unless they are the decision itself.
    - **Always:** Summary — an `Objective:` line (the outcome, phrased to stay the goal under a different design), a `Means:` line when the user supplied an approach, then 1–3 forward-looking lines on what is proposed; Requirements; Scope Boundaries (Deep-product splits into "Deferred for later" and "Outside this skill's identity").
    - **When material:** Problem Frame (the motivation the Summary leaves open; backward-looking; it ends before the remedy); Actors (A-IDs, when several humans or agents act); Key Flows (F-IDs with Trigger / Actors / Steps / Outcome / Covered by; expected at Deep-product unless the skill is not flow-shaped, with the reason stated); Acceptance Examples (AE-IDs with `Covers R…`, required for every "When X, Y" requirement); Success Criteria (human outcome and drafting-handoff quality, when the requirements are not themselves the criteria); Key Decisions (`**Decision** — one-line rationale. Governs R2, R5.`, plus `(session-settled: user-directed — chosen over <alternative>: <reason>)` for settled decisions); How This Work Fits Together (required after a coherent-work split: the one skill covered, then tentative relationships phrased Depends on / Enables / Shares / Can proceed independently of); Dependencies / Assumptions; Outstanding Questions (`Resolve Before Drafting` for blockers, `Deferred to Drafting` tagged `[Technical]` or `[Needs research]`); Sources (breadcrumbs a cold reader would use: `file:line`, specs, prior skills). Add a section when content fits none of these.
    - **Writing:** lead with the decision; write each requirement as one sentence of intent plus at most one qualifier and move either/or forks to Outstanding Questions; keep IDs, thresholds, and terms verbatim and prefer a concrete anchor to an abstraction; rewrite superseded text in place; state each rule once per Single Owner Per Rule; commit only what the user asked for or chose, what that needs to work, and what passes Interaction Rule 7, listing every other addition as deferred or as a question.
    - **Layout:** plain `R1.` / `A1.` / `F1.` / `AE1.` prefixes; R-IDs continuous across bold concern headers, with a single-item group ungrouped and 1–3 Lightweight requirements allowed as plain bullets; bold leader labels inside flows and examples; `---` between sections at Standard and Deep; tables only for comparisons; paragraphs per Affirmative, Grounded Instructions; process commentary kept in chat.
- **When**: Phase 07, whenever dialogue produced decisions the drafting step needs under stable IDs; a brief-alignment run (Phase 07) keeps its brief in place of the file.
- **Example**:
```
    ---
    date: YYYY-MM-DD
    topic: <kebab-case-topic>
    ---
    # <Topic Title>
    ## Summary
    Objective: <outcome>
    Means: <user-supplied approach>
    <1–3 lines on what is proposed>
    ---
    ## Requirements
    **<Concern>**
    - R1. <requirement>
    ---
    ## Acceptance Examples
    - AE1. **Covers R1.** Given <state>, when <action>, <outcome>.
    ---
    ## Key Decisions
    - **<Decision>** — <rationale>. Governs R1.
    ---
    ## Scope Boundaries
    ---
    ## Outstanding Questions
    ### Resolve Before Drafting
    - [Affects R1][User decision] <question>
    ### Deferred to Drafting
    - [Affects R2][Needs research] <question>
```

---

- **Name**: Structure-Triggered Visual
- **Description**: Add a visual when a concept has structure worth showing — a multi-step flow, 3+ modes or states, 3+ interacting participants, a lifecycle, a decision boundary, or competing approaches — judged by whether the structure exists rather than by how clear the prose feels. Use Mermaid `TB` flowcharts for 5–15 nodes, ASCII within 80 columns when steps need in-box annotations, and tables for mode or approach comparisons. Place it beside what it illustrates, keep it conceptual, keep the IDed prose complete without it, and let the prose govern on conflict; check it against the prose for sequence, branches, and merged steps.
- **When**: Writing `temp-requirements.md`, or comparing approaches in Phase 04.
- **Example**:
```
    flowchart TB
      A[Present synthesis] --> B{User confirms?}
      B -->|yes| C[Write requirements]
      B -->|revises| A
```

---

- **Name**: Temporary Intermediate Artifacts
- **Description**: Hold intermediate state in one file in the workspace root, created exclusively as `temp-requirements.md` (or `temp-requirements-2.md`, `-3`, and so on when the name is taken), referenced afterwards by its exact created path, and deleted after drafting or on cancel.
- **When**: Persisting brainstorm output before the skill files exist.
- **Example**:
```
    "Wrote temp-requirements-2.md, since temp-requirements.md already existed; it is deleted once the skill files are written."
```

---

- **Name**: Eval-Driven Iteration Loop
- **Description**: Measure a skill with should-trigger prompts, near-miss negatives, and task prompts with pass criteria, run against a no-skill baseline over repeated runs; change the skill only for failures that recur across prompts, and rerun the full set after each change.
- **When**: Phase 09, or after any substantive edit to a skill.
- **Example**:
```
    Positive:  "Help me write a git commit skill"
    Near-miss: "Write a git commit for my current changes" (belongs to a commit skill)
    Metrics:   trigger precision and recall, task pass rate vs baseline, run-to-run variance
```

---

- **Name**: Progressive Output Disclosure
- **Description**: Put summaries and action items in chat; keep long code, lists, and data in files or collapsible sections linked from the reply.
- **When**: Responding with diffs, logs, or multi-step reports.
- **Example**:
```
    "Updated the plan: [plan.md](file:///abs/path/plan.md). Key change: absolute-path validation added."
```

---

## Anti-Patterns

- **Name**: Fuzzy Trigger Description
- **Description**: Broad, generic, or conversational wording in the frontmatter description.
- **Why**: The router triggers the skill on unrelated requests and misses relevant ones.
- **Instead**: Assertive Trigger Description.

---

- **Name**: Overstuffed Description
- **Description**: A description packed with procedure, keyword lists, or constraints past 500 characters.
- **Why**: The description loads in every session's skill index, so extra length costs everywhere without improving triggering; past 1024 characters the skill stops registering.
- **Instead**: Assertive Trigger Description.

---

- **Name**: Monolithic Context Overload
- **Description**: Schemas, templates, or long reference material inlined into `SKILL.md`.
- **Why**: Every invocation pays for it in tokens and latency, and instruction adherence dilutes.
- **Instead**: Three-Layer Loading Pattern.

---

- **Name**: Reference File Sprawl
- **Description**: Reference files beyond the standard set, or scripts, added to a skill without the user's clearance.
- **Why**: Each file widens the load surface, the review and security-check scope, and splits rule ownership across more places.
- **Instead**: Gated Bundled Files.

---

- **Name**: Persona Framing
- **Description**: A `SKILL.md` that opens with an assigned identity, career history, or claimed expertise in place of a Mandate.
- **Why**: Implied competence gives the model nothing checkable and costs accuracy on judging, classifying, and verifying; flagged by `skill-persona-identity-language` and `skill-mandate-task-framed`.
- **Instead**: Task-Criteria Mandate.

---

- **Name**: Silent Automation (No Consent)
- **Description**: Modifying the workspace, running builds, or deleting files without telling the user or getting approval.
- **Why**: It destroys trust, risks data loss, and hides how the project reached its state.
- **Instead**: Behavioral Legibility.

---

- **Name**: Speculative Feature-Creep
- **Description**: Designing phases, offers, files, or inputs for hypothetical scenarios the user's goal does not need.
- **Why**: Every addition is carried on each invocation and in maintenance, and complicates testing.
- **Instead**: Apply the Carrying-Cost YAGNI principle and Interaction Rule 7.

---

- **Name**: Hardcoded Local Assumptions
- **Description**: Absolute paths, keys, or machine-specific configuration inside skill files.
- **Why**: The skill breaks on any other machine.
- **Instead**: Design for the Thousandth Invocation.

---

- **Name**: Single-Run Overfitting
- **Description**: Changing a skill to fix one failed run without rerunning the rest of the eval set.
- **Why**: Narrow fixes regress cases that previously passed.
- **Instead**: Eval-Driven Iteration Loop.

---

- **Name**: Question Stacking
- **Description**: Several distinct questions or sub-questions in one turn.
- **Why**: Answers dilute, and the user answers the easiest one.
- **Instead**: Interaction Rule 1.

---

- **Name**: Granularity Leakage
- **Description**: Schemas, column names, code paths, or file layouts inside a scoping synthesis or requirements document whose subject is behavior.
- **Why**: The user is pushed into premature design and the requirements grow brittle.
- **Instead**: Describe mechanism and behavior; leave structure to drafting.

---

- **Name**: Transcript Synthesis
- **Description**: A synthesis that replays the dialogue ("you said X"), pastes the Stage 1 buckets, restates the chosen approach as a call-out, pads sections to a count, or sits beside an open question.
- **Why**: The user checks recall rather than understanding and has no single clear way to respond.
- **Instead**: Two-Stage Scoping Synthesis, with every open question resolved before the synthesis is shown.
