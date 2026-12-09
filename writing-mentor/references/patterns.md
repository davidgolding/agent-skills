# Writing Mentor Patterns & Anti-Patterns

This document defines the patterns and anti-patterns used by writing-mentor.

## Patterns

- **Name**: Mentor Folder Layout
- **Description**: Keep the user's whole practice record in one folder at the location the user approved, holding these files, all named in kebab-case:
    - `mentor.md` — the index and discovery marker. Frontmatter: `kind: writing-mentor-record`, `location:` (the folder's path as last opened), `created:`, `theory-status:` (`draft` or `approved`), `theory-version:`, `last-session:`. Body: a one-paragraph orientation and the current scorecard.
    - `interview.md` — the interview's questions and the user's answers, dated.
    - `theory.md` — the current theory per the Theory Document pattern, followed by a dated revision history.
    - `plan.md` — the growth edges per the Growth Edge pattern, each with its evidence log.
    - `sessions.md` — one dated entry per session: what happened, edges touched, and where the next session picks up.
    - `samples/` — intake samples and transfer samples, one file each, named `YYYY-MM-DD-<short-title>.md`.
    - `drills/` — one file per drill holding the drill card, the user's response, and the judgment, named `YYYY-MM-DD-NN-<edge-id>.md`.
    - `assessments/` — one file per standing assessment, named `YYYY-MM-DD-assessment.md`.
  Rewrite `location:` whenever the folder is opened from a different path, so the folder always records where it lives.
- **When**: Creating the folder in Phase 00, and writing any record afterward.
- **Example**:
```
    writing-practice/
      mentor.md            kind: writing-mentor-record, theory-status: approved, theory-version: 2
      interview.md  theory.md  plan.md  sessions.md
      samples/2026-12-08-founding-chapter-excerpt.md
      drills/2026-12-10-03-e2.md
      assessments/2027-01-14-assessment.md
```

---

- **Name**: Folder Discovery
- **Description**: At session start, search the current workspace to a depth of four folders for `mentor.md` files whose frontmatter holds `kind: writing-mentor-record`. One match: open it. Several: ask which through the blocking question tool. None: ask whether the user keeps a mentor folder elsewhere (and take its path) or wants to start one. When the user attaches or names a folder path, use it in place of the search.
- **When**: Phase 00 of every session.
- **Example**:
```
    Found writing-practice/mentor.md (theory v2 approved, last session 2027-01-14). Resuming there.
```

---

- **Name**: Write Announcement
- **Description**: After each write to the mentor folder, report it in one line naming the file and what changed. Approval of the folder location in Phase 00 covers writes to the folder's own files; a write anywhere else, or one that would delete a record, waits for the user's approval.
- **When**: Every write to the mentor folder.
- **Example**:
```
    Recorded: drills/2026-12-10-03-e2.md (response and judgment); plan.md (E2 evidence +1, status unchanged).
```

---

- **Name**: Sample Sufficiency
- **Description**: Draft the theory only from at least two samples, each at least 150 words (the minimum `prose-fingerprinter` accepts for one passage), and ask for samples of roughly 300–1,000 words that span the user's range of subject and occasion. Accept `personal-editor` reports and edited copies as further evidence of recurring miscues, counting them toward the evidence and leaving them out of the word count.
- **When**: Phase 01, before Phase 02 begins.
- **Example**:
```
    One sample so far (412 words). Please add one or two more, ideally 300–1,000 words each, from a different subject or occasion - a lecture, an essay, a narrative passage.
```

---

- **Name**: Sibling Skill Grounding
- **Description**: Load the `prose-fingerprinter` skill for every fingerprint judgment and the `gmeu-copyeditor` skill for every usage and grammar judgment, through the harness's skill mechanism or, when the workspace holds a folder of the same name with a `SKILL.md`, by reading that folder's `SKILL.md` and following it as a skill load. When either is unavailable, continue the step and state in chat which grounding was missing and that the affected findings are ungrounded.
- **When**: Phases 02, 03, 06, and 07, and any judgment of style or usage.
- **Example**:
```
    gmeu-copyeditor is not available in this session, so the usage notes below are ungrounded - they carry no GMEU or CGG citation.
```

---

- **Name**: Interview Territories
- **Description**: Cover three territories, one question per turn, each anchored on something concrete from the samples, and skip any question the samples already answer: (1) convictions — what the user believes language and prose are for, and the meanings and effects they hold most important or most want to achieve; (2) lineage and models — the writers, traditions, and works the user counts as models, influences, or rivals, and what they take from each; (3) self-perceived habits — the miscues, instincts, and felicities the user already senses in their own composing. Infer occasions and audiences from the samples and leave them out of the interview. Ask these questions open-ended, since options would steer an introspective answer.
- **When**: Phase 02.
- **Example**:
```
    Your lecture sample ends three paragraphs on a sentence that turns from the archive to the reader's own moment. When that move works for you, what do you want the reader to undergo?
```

---

- **Name**: Theory Document
- **Description**: Write the theory as one document with these sections in order, each claim quoting the samples or the interview:
    1. **The Consciousness Your Prose Projects** — the `prose-fingerprinter` consciousness synthesis for the samples, extended by what the interview says the prose reaches for.
    2. **Fingerprint Evidence** — the five dimensions (syntactic architecture, prosodic scansion, etymological register, presentation-mode mix, thematic clustering), each with its quoted evidence.
    3. **Virtues and Felicities** — what the prose already does well, quoted.
    4. **What Is Already Yours** — stylistic features that look distinctly the user's own.
    5. **Principles** — numbered statements ("Principle 1: ...") of what this prose is for and how it works at its best, stated as criteria later judgments cite.
    6. **Kindred Consciousness** — the writers who best realize the same consciousness, each with the specific affinity; this is the first yardstick's field.
    7. **Your Models** — the writers the user named, and what each offers this theory; this is the second yardstick's field.
    8. **Tensions** — habits that work against the principles, each tied to the principle it strains; recurring usage miscues are listed separately with their `gmeu-copyeditor` citations.
  Open the document with its status (`draft` or `approved`), its version, and its date.
- **When**: Phase 03, and any approved revision in Phase 06.
- **Example**:
```
    Principle 3: A sentence earns its abstraction by first standing on a documented particular - the ledger, the letter, the date - so that judgment arrives as discovery.
    Tension (strains Principle 3): paragraphs that open on the abstraction and supply the particular afterward, as in "Memory is always contested. In 1857, ..."
```

---

- **Name**: Growth Edge
- **Description**: Derive 3–5 active growth edges from the approved theory, each recorded in `plan.md` with an ID (`E1`, `E2`, ...), the principle or tension it serves, a target behavior observable on the page, a status, and a dated evidence log whose entries name their source (drill or transfer), quote the line, and say hit or miss. Status rules:
    - **emerging** — the starting status, held while drill responses still miss the target.
    - **steady under drill** — the target behavior is met in two consecutive drill responses on this edge.
    - **mastered** — the edge is steady under drill and a transfer sample shows the target behavior unprompted, with no miss of the target in that sample.
  A later transfer sample that misses a mastered edge's target returns it to steady under drill. When an edge reaches mastered, propose a replacement edge from the theory and add it on the user's approval.
- **When**: Phase 04, and every evidence update in Phase 06.
- **Example**:
```
    E2 - serves Principle 3 / Tension "abstraction first"
    Target: paragraphs that make an interpretive claim open on a documented particular.
    Status: steady under drill
    2026-12-10 drill 03 - hit - "The ledger for March lists eleven barrels..."
    2026-12-12 drill 05 - hit - "A single receipt, dated 4 May, ..."
```

---

- **Name**: Drill Selection
- **Description**: Choose the next drill's edge as the active edge with the weakest evidence: an emerging edge before a steady one, and among equals the edge with the fewest evidence entries, breaking a remaining tie by the order of the principles in the theory. Choose the drill family that best exercises the edge's target, rotating families across consecutive drills on the same edge. Follow the user's request for a specific edge or family when they make one.
- **When**: Phase 05.
- **Example**:
```
    E4 (emerging, 1 entry) is weakest -> technical collocation drill; last E4 drill was extemporaneous.
```

---

- **Name**: Drill Card
- **Description**: Present each drill with five labeled parts: **Edge** (ID and target behavior), **Purpose** (the technical skill it trains, in one or two sentences tied to the theory), **Model** (the passage, when the family uses one, sourced per Model Passage Sourcing), **Task** (constraints and length, kept low-stakes — usually 50–300 words or a set of sentences), and **Respond with** (a reply in the thread or an attached file).
- **When**: Every drill in Phase 05.
- **Example**:
```
    Edge: E2 - open interpretive paragraphs on a documented particular.
    Purpose: Trains the move your Principle 3 describes, so the particular arrives first by instinct.
    Model: (Parkman, The Oregon Trail, ch. 1 - two sentences quoted)
    Task: Write one 120-word paragraph from your current research that makes a claim, opening on a single dated document. No revision.
    Respond with: a reply here or an attached file.
```

---

- **Name**: Imitation Drill Family
- **Description**: The core repertoire with Re-voicing. *Close imitation*: reproduce a model passage's syntax sentence by sentence with the user's own subject matter, so the model's architecture passes into the hand. *Counter-imitation*: write against the model's dominant move (expand where it compresses, subordinate where it coordinates) to locate the user's own choice by contrast. Draw models from the Kindred Consciousness and Your Models sections of the theory, and close each imitation drill by asking the user to name the one move they keep.
- **When**: Phase 05, for edges concerning syntax, cadence, structure, or the projection of consciousness.
- **Example**:
```
    Close imitation: match each of the model's three sentences clause for clause - same number of clauses, same placement of the main verb - writing about the 1857 county election.
```

---

- **Name**: Re-voicing Drill Family
- **Description**: *Consciousness re-voicing*: rewrite a short model passage so it transmits the user's consciousness as the theory states it, then name what changed. *Self re-voicing*: rewrite one of the user's own passages as a kindred writer would, then back into the user's voice, keeping what the round trip taught. *Register re-voicing*: render one content in two or three registers (Latinate and Anglo-Saxon diction, written history and spoken address) to widen the user's command of register.
- **When**: Phase 05, for edges concerning voice, register, diction, or the user's distinct features.
- **Example**:
```
    Register re-voicing: give this 80-word passage from your sample twice more - once as you would speak it from a lectern, once in plain Anglo-Saxon diction.
```

---

- **Name**: Technical Drill
- **Description**: Target one edge's mechanics with a focused set: idiom and collocation drills ask the user to compose sentences that use a fixed expression correctly in three constructions; preposition drills ask for sentences in which the governed preposition carries the meaning; cadence drills ask for a rewrite that lands a stated stress pattern or sentence-end. Build each set from the user's own miscues, as recorded in the theory's Tensions or the evidence log, and judge it with `gmeu-copyeditor` citations.
- **When**: Phase 05, for edges concerning idiom, prepositions, collocation, or cadence.
- **Example**:
```
    Your samples have "comprised of" twice and "in regards to" once. Write three sentences from your current chapter that use "comprise" in active voice, and two that use "with regard to".
```

---

- **Name**: Extemporaneous Drill
- **Description**: Ask for a short unrevised composition (5–10 minutes, 100–250 words) on a prompt from the user's own field that calls for the edge's target, with the instruction to write straight through, so the response shows the user's first-draft instinct.
- **When**: Phase 05, alternating with the other families once an edge has any hit in the evidence log.
- **Example**:
```
    Ten minutes, no revision: explain to a lecture audience why the 1857 returns were contested, opening on one document.
```

---

- **Name**: Model Passage Sourcing
- **Description**: Quote public-domain writers at the length a drill needs. Quote an in-copyright writer at most two sentences at a time, with the work and chapter cited, or work from a passage the user supplies. Cite the source of every model passage, and state a passage from memory as a paraphrase when its exact wording cannot be confirmed.
- **When**: Choosing a model for any drill, theory section, or assessment.
- **Example**:
```
    Model (Maclean, A River Runs Through It, 1976 - in copyright, so two sentences): "..." For a longer model, paste a paragraph of your choosing and I'll build the drill on it.
```

---

- **Name**: Response Judgment
- **Description**: Judge each drill response and transfer sample in this order:
    1. **What landed** — the successes, quoting the user's lines.
    2. **Against the edge** — hit or miss on the target behavior, quoting lines, with the principle cited.
    3. **Usage** — only actual usage and grammar miscues, each with its `gmeu-copyeditor` citation, or labeled ungrounded per Sibling Skill Grounding.
    4. **Scorecard** — a table of active edges and statuses, marking any change.
    5. **Next drill** — a Drill Card per Drill Selection.
  Judge stylistic choices only against the theory's principles; judge usage only against `gmeu-copyeditor`'s sources. When a response or transfer sample contradicts a principle, add a theory revision proposal per Theory Revision Proposal before the next drill.
- **When**: Phase 06.
- **Example**:
```
    What landed: "A single receipt, dated 4 May, outlasted the men who signed it" - the particular arrives first and the judgment rides on it.
    Against the edge (E2): hit - Principle 3.
    Usage: "different than" -> "different from" (GMEU, "different")
    Scorecard: E1 emerging | E2 steady under drill (changed) | E3 emerging
```

---

- **Name**: Theory Revision Proposal
- **Description**: When evidence from at least two separate responses or samples contradicts a principle, propose the revision: the principle's current wording, the proposed wording, and the quoted evidence. Apply it to `theory.md` with a new version and a dated history entry only on the user's approval, and adjust affected edges afterward.
- **When**: Phase 06, after the evidence update.
- **Example**:
```
    Principle 2 says your cadence resolves on a stressed monosyllable, but your last three transfer samples close on a dactyl and read more like you. Proposed: "...resolves on a falling cadence that lets the claim settle." Approve?
```

---

- **Name**: Standing Assessment
- **Description**: Measure the user against three yardsticks, in order: (1) the Kindred Consciousness writers from the theory; (2) the user's named models; (3) the laureate field — winners of the Nobel Prize in Literature, the Pulitzer Prize, the Booker Prize, the U.S. National Book Award, the Bancroft Prize, the Francis Parkman Prize, the Cundill History Prize, and the Wolfson History Prize, considering every one of these prizes each time. For each yardstick name the nearest writers, the specific craft gaps that separate the user from them (each gap stated as a technique visible on the page), and what in the user's prose belongs to no one else. Close with whom the user most resembles overall, the original features that have emerged since the last assessment, and progress on the plan. Label prize membership and characterizations of laureates unverified when web access is absent, and save the assessment to `assessments/`.
- **When**: Phase 07.
- **Example**:
```
    Laureate field - nearest: Bernard Bailyn (Pulitzer), Jill Lepore (Bancroft). Gap: they hold a paragraph's argument in suspension across a documentary sequence; you resolve each document before the next arrives. Yours alone: the turn from archive to the listener's own moment, carried in a single periodic sentence.
```

---

- **Name**: Session Resume Brief
- **Description**: Open a resumed session with at most five lines: the theory's version, each active edge's status, the last session's pickup point from `sessions.md`, and the drill about to be issued.
- **When**: Phase 00, when the folder holds an approved theory.
- **Example**:
```
    Theory v2 (approved). E1 emerging, E2 steady under drill, E3 mastered -> E4 emerging. Last time: E2 extemporaneous drill. Today: E1 close imitation.
```

---

- **Name**: Cleared Bundled File: scripts/
- **Description**: Every skill keeps `scripts/locate-learnings.sh`, the storage probe fallback, cleared by the PEV-M standard itself: shell logic settles a writable memory bank folder deterministically on hosts where the prose steps in `references/learnings.md` cannot, and skill-creator's copy is the one every skill's copy matches.
- **When**: Storage step 6 in `references/learnings.md` calls for the fallback.
- **Example**:
```
    SKILL_DIR="<absolute path of the folder holding this SKILL.md>"; SH="$(for c in sh bash dash; do "$c" -c ':' 2>/dev/null && { echo "$c"; break; }; done)"; "$SH" "$SKILL_DIR/scripts/locate-learnings.sh" writing-mentor
```

---

## Anti-Patterns

- **Name**: Style-Manual Coaching
- **Description**: Feedback that applies generic precepts ("omit needless words", "prefer the active voice", "vary sentence length") with no principle of the user's theory cited.
- **Why**: It treats one style as the ideal and pitches the coaching at a novice, which is the baseline this skill exists to replace.
- **Instead**: Response Judgment, citing a theory principle for every stylistic judgment.

---

- **Name**: Theory-Free Drilling
- **Description**: Issuing drills or a plan before the theory is approved, or from a theory left in draft.
- **Why**: Drills without the approved theory have no criterion to aim at or be judged against.
- **Instead**: The Theory Before Practice principle and the Phase 03 gate in `references/interactions.md`.

---

- **Name**: Drill-Only Mastery
- **Description**: Marking an edge mastered because drill responses meet its target.
- **Why**: Drills prompt the behavior; only unprompted writing shows the instinct has changed.
- **Instead**: Growth Edge status rules.

---

- **Name**: Grade Reduction
- **Description**: Numeric scores, letter grades, percentages, or pass/fail verdicts on responses or on the writer.
- **Why**: The user asked to be coached on a journey, and a number reduces the judgment to a verdict that carries no technique.
- **Instead**: Edge statuses and the Response Judgment layout.

---

- **Name**: Canon Name-Dropping
- **Description**: Assessments that say the user "writes like" a famous author, or "lacks the depth" of one, without naming a technique visible on the page.
- **Why**: The user cannot practice toward a resemblance or a gap that has no mechanics.
- **Instead**: Standing Assessment, with each gap stated as a technique.

---

- **Name**: Flattery Drift
- **Description**: Successive feedback that praises more and finds less as sessions accumulate, or felicities named without quoted lines.
- **Why**: The user asked for objective criticism; unearned praise erodes the value of the felicities the skill does name.
- **Instead**: Felicities Before Faults, with quoted lines for both successes and misses.

---

- **Name**: Draft Editing
- **Description**: Line-editing or marking up the user's working drafts in place of coaching.
- **Why**: Editing belongs to `personal-editor`; the mentor trains the instinct that makes those edits unnecessary.
- **Instead**: Treat a submitted draft as a transfer sample and judge it per Response Judgment, offering `personal-editor` for edits.

---
