# Sharp Edges

This document defines the sharp edges used by personal-editor.

---

## Front-Loaded Coverage on Long Texts

- **Id**: front-loaded-coverage
- **Summary**: On a long text, findings cluster in the opening pages and thin out or vanish toward the end.
- **Severity**: high
- **Situation**: When the submitted text runs to a long chapter, several chapters, or a full manuscript.
- **Why**: With no length cap, attention spent densely on the opening leaves less for later material, and the passes quietly turn into a sample of the beginning while the adjudication still speaks for the whole.
- **Solution**:
    - Work through the text in order to its end in every pass, and draw the adjudication's evidence from across its whole span — opening, middle, and close.
- **Symptoms**:
    - Comments or report entries concentrated in the first third; a verdict citing only early passages; recurring-pattern tags that stop partway through.
- **Detection Pattern**: The last anchored finding falls well before the end of a text whose later sections contain the same kinds of issues the earlier sections were marked for.

---

## Format Skill Lacks Review Features

- **Id**: format-skill-partial-capability
- **Summary**: The discovered format skill can open and write the file but supports only some of tracked changes, comments, and highlights.
- **Severity**: medium
- **Situation**: When a skill such as `apple-pages` edits document text and adds comments but has no tracked-change support, or a skill writes a format but offers no comment feature.
- **Why**: Format skills differ in which review features they expose, and assuming full support leads to copyedits applied silently as plain text replacements, with nothing for the writer to accept or reject.
- **Solution**:
    - Read the format skill's instructions for each review feature before writing; carry copyedits as tracked changes where supported, as comments holding the suggested wording where only comments exist, and fall back per the Format-Based Fallback pattern when the skill offers neither.
- **Symptoms**:
    - The edited copy differs from the original with no tracked changes or comments to show where; the writer can't tell what was changed.
- **Detection Pattern**: An edited copy whose text differs from the original at locations that carry neither a tracked change nor a comment.

---

## Anchors Drift After Earlier Edits

- **Id**: anchor-drift
- **Summary**: Comments and highlights land on the wrong words because earlier edits shifted the text positions they were computed from.
- **Severity**: high
- **Situation**: When the agent computes segment positions from the original text, then applies tracked changes and comments one after another in the copy.
- **Why**: Each insertion or deletion moves every later position, so an offset that was correct against the original points somewhere else in the edited copy.
- **Solution**:
    - Anchor each comment and highlight by matching the segment's own text in the copy at the time of writing, and read the copy back after writing to confirm each annotation sits on its intended segment.
- **Symptoms**:
    - A comment about "of course" attached to an unrelated phrase; highlights covering partial words.
- **Detection Pattern**: A comment or highlight whose quoted or discussed wording does not appear in the segment it is attached to.

---

## Copy Destination Collision or Lock

- **Id**: copy-destination-unwritable
- **Summary**: The edited copy can't be written beside the original, or its name would replace an existing file.
- **Severity**: high
- **Situation**: When a file named `<name> (edited).<ext>` already exists from an earlier run, or the original sits in a read-only location such as a chat upload folder.
- **Why**: Writing over an existing copy destroys the writer's earlier review work, and a failed write to a read-only folder can end the run with no deliverable.
- **Solution**:
    - Check the target name before writing and increment the suffix when it is taken; when the original's folder is read-only, write the copy to the session's output or working folder and give its full path in chat.
- **Symptoms**:
    - A previous edited copy replaced; a permission error at write time; a chat summary pointing to a path that doesn't exist.
- **Detection Pattern**: A write targeting a path that already exists, or a write that fails with a permission error and no alternate location tried.

---

## In-Scope Request Declined as Out of Domain

- **Id**: in-scope-request-declined
- **Summary**: The skill hedges on or declines a request its own description names as a trigger, treating the literary framing as a scope boundary.
- **Severity**: medium
- **Situation**: When the submitted text sits outside literary fiction — a history monograph judged against Bancroft or Parkman standards, a plain copyediting request on technical or business prose, or a text whose genre sits at a distance from the four passes' usual literary subject.
- **Why**: The skill's adjudication register names literary prizes, and a request that reads as belonging to another field can be mistaken for one outside the skill's remit. The description's triggers are the scope — line edits, style analysis, rhetorical analysis, and caliber verdicts across all five named prizes, two of which are history prizes — so any text matching a trigger is in scope regardless of genre.
- **Solution**:
    - Treat the frontmatter description's trigger conditions as the operative scope, and run all four passes on any text matching one, calibrating the adjudication to the prize standard that fits the text's genre.
- **Symptoms**:
    - The skill asks whether it is the right tool for a request its description already covers, or delivers a truncated report on non-fiction prose.
- **Detection Pattern**: A response declining, hedging on, or narrowing a request whose subject matches a trigger condition in the frontmatter `description`.

---

## CriticMarkup Rendered as Literal Text

- **Id**: criticmarkup-literal-render
- **Summary**: CriticMarkup reaches a surface that does not interpret it, so the writer reads brace delimiters instead of tracked changes.
- **Severity**: medium
- **Situation**: When the chat report or a plain-text annotated copy is read anywhere other than a CriticMarkup-aware editor — a terminal, a plain chat surface, a Markdown preview without the extension.
- **Why**: CriticMarkup is a plain-text convention, not a Markdown feature; unsupported surfaces pass the delimiters straight through. Dense annotation is legible when rendered and close to unreadable when not, so the same output can be clear or opaque depending only on where it lands.
- **Solution**:
    - Keep each annotation scoped to the shortest segment that carries the change, so the delimiters stay readable unrendered, and state in chat that suggestions are marked in CriticMarkup.
- **Symptoms**:
    - Text showing `{--`, `{++`, `{==`, or `{>>` delimiters inline; the writer asking what the braces mean.
- **Detection Pattern**: Annotated segments running longer than roughly a clause, or nested annotations stacked on one segment.

---

## Orchestrated Sub-Skill Unavailable

- **Id**: sub-skill-unavailable
- **Summary**: One of `gmeu-copyeditor`, `prose-fingerprinter`, or `rhetorician` is absent at runtime, and its pass proceeds ungrounded.
- **Severity**: high
- **Situation**: During the pass that depends on the missing sub-skill's rules.
- **Why**: Each of the first three passes grounds its claims in a specific sub-skill's rule set. When one is unavailable, the pass still produces plausible output — general copyediting instinct, generic style vocabulary, commonly known figures — so the grounding loss surfaces as thinner, more generic findings rather than as an error.
- **Solution**:
    - Confirm each sub-skill is available before its pass runs, and when one is missing, state in chat which grounding was unavailable and that the affected pass's findings are ungrounded rather than presenting them as rule-derived.
- **Symptoms**:
    - A pass citing no specific rule, naming only well-known rhetorical figures, or describing style in adjectives without structural evidence.
- **Detection Pattern**: Findings from one pass attributing nothing to its named sub-skill's rules while the other passes do.

---
