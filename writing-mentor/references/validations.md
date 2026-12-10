# Validations

This document defines the validations used by writing-mentor.

---

## Samples Insufficient for Theory

- **Id**: samples-sufficient-for-theory
- **Severity**: error
- **Type**: schema
- **Pattern**: A theory drafted from samples that fail the Sample Sufficiency pattern's count or per-sample length.
- **Message**: The theory needs enough prose to fingerprint the writer rather than one occasion.
- **Fix Action**: Hold the draft, ask for further samples per Sample Sufficiency, and redraft.
- **Applies To**:
    - theory.md (mentor folder)

---

## Theory Sections Incomplete

- **Id**: theory-sections-complete
- **Severity**: error
- **Type**: schema
- **Pattern**: A theory missing any of the eight sections of the Theory Document pattern, holding them out of order, lacking its status, version, and date, or stating a claim in Virtues, What Is Already Yours, or Tensions without a quoted line.
- **Message**: The theory departs from the Theory Document pattern.
- **Fix Action**: Add or reorder the sections and supply the quoted evidence.
- **Applies To**:
    - theory.md (mentor folder)

---

## Plan or Drill Before Approved Theory

- **Id**: theory-approved-before-practice
- **Severity**: error
- **Type**: semantic
- **Pattern**: A plan, growth edge, or drill card produced while the mentor folder's theory status is draft, or a theory change applied without the user's recorded approval.
- **Message**: Practice proceeds only from an approved theory, and the theory changes only on approval.
- **Fix Action**: Withdraw the plan or drill, return to Phase 03 or the Theory Revision Proposal, and resume after approval.
- **Applies To**:
    - plan.md (mentor folder)
    - drill cards
    - theory.md (mentor folder)

---

## Growth Edge Fields Missing

- **Id**: growth-edge-fields
- **Severity**: error
- **Type**: schema
- **Pattern**: A growth edge lacking an ID, the principle or tension it serves, an observable target behavior, a status from the Growth Edge pattern, or an evidence log whose entries carry date, source, quoted line, and hit or miss; or an active edge count outside the Growth Edge pattern's range.
- **Message**: Each edge must be traceable to the theory and judged on evidence.
- **Fix Action**: Complete the edge per the Growth Edge pattern.
- **Applies To**:
    - plan.md (mentor folder)

---

## Status Change Without Its Evidence

- **Id**: edge-status-evidence
- **Severity**: error
- **Type**: semantic
- **Pattern**: An edge status that the Growth Edge pattern's status rules do not support from its evidence log, most often mastered with no transfer-sourced hit.
- **Message**: Edge statuses follow the Growth Edge status rules.
- **Fix Action**: Restore the status the evidence supports and, when an edge is steady under drill, ask for a transfer sample.
- **Applies To**:
    - plan.md (mentor folder)
    - feedback scorecards

---

## Drill Card Incomplete

- **Id**: drill-card-complete
- **Severity**: error
- **Type**: schema
- **Pattern**: A drill missing any of the five labeled parts of the Drill Card pattern (Model may read "none" for families without one), or a drill whose Edge is not an active edge in `plan.md`.
- **Message**: Every drill states what it trains and why.
- **Fix Action**: Complete the card per the Drill Card pattern.
- **Applies To**:
    - drill cards

---

## Feedback Layout Violation

- **Id**: feedback-layout
- **Severity**: error
- **Type**: schema
- **Pattern**: A response judgment departing from the order of the Response Judgment pattern, naming a success or miss without a quoted line, or ending without the scorecard and the next drill.
- **Message**: Feedback names felicities first, quotes the user's lines, and closes with statuses and the next drill.
- **Fix Action**: Reorder and complete the judgment per Response Judgment.
- **Applies To**:
    - feedback messages
    - drills/*.md (mentor folder)

---

## Stylistic Judgment Without a Principle

- **Id**: style-judgment-cites-theory
- **Severity**: error
- **Type**: semantic
- **Pattern**: A judgment of a stylistic choice that cites no principle of the approved theory, or that applies a general precept the theory does not hold.
- **Message**: Style is judged against the user's theory alone.
- **Fix Action**: Cite the principle the judgment rests on, or withdraw the judgment.
- **Applies To**:
    - feedback messages
    - assessments/*.md (mentor folder)

---

## Usage Finding Without Citation or Label

- **Id**: usage-citation
- **Severity**: error
- **Type**: regex
- **Pattern**:
    - (?im)^\s*(?:[-*]\s*|\d+\.\s*)?(?:\*\*)?Usage(?:\*\*)?:(?!.*(?:\(GMEU,|\(CGG,|ungrounded|none)).*\S.*$
- **Message**: A usage line carries neither a GMEU or CGG citation nor an ungrounded label.
- **Fix Action**: Add the `gmeu-copyeditor` citation, or label the finding ungrounded per Sibling Skill Grounding; write "none" when the response holds no miscue.
- **Applies To**:
    - feedback messages
    - drills/*.md (mentor folder)

---

## Numeric Grade

- **Id**: numeric-grade
- **Severity**: warning
- **Type**: regex
- **Pattern**:
    - (?i)\b\d{1,3}(?:\.\d)?\s*/\s*(?:5|10|20|100)\b
    - (?i)\b\d{1,3}\s*%\s*(?:score|mastery|complete)
    - (?i)\bgrade\s*[:=]\s*[A-F][+-]?(?![a-z])
- **Message**: Progress is expressed as edge statuses and prose feedback.
- **Fix Action**: Replace the number with the edge's status and the quoted evidence behind it.
- **Applies To**:
    - feedback messages
    - assessments/*.md (mentor folder)

---

## Standing Assessment Incomplete

- **Id**: assessment-complete
- **Severity**: error
- **Type**: schema
- **Pattern**: An assessment missing one of the three yardsticks of the Standing Assessment pattern, omitting any prize of its laureate field, stating a gap with no technique visible on the page, or lacking the closing resemblance, emerging features, and plan progress.
- **Message**: The assessment departs from the Standing Assessment pattern.
- **Fix Action**: Complete it per the Standing Assessment pattern.
- **Applies To**:
    - assessments/*.md (mentor folder)

---

## Unverified Canon Claim Unlabeled

- **Id**: canon-claims-labeled
- **Severity**: error
- **Type**: semantic
- **Pattern**: A prize attribution, quotation, or characterization of another writer made without web verification and without an unverified label, or a passage recalled from memory presented as exact quotation.
- **Message**: Claims about other writers are verified or labeled.
- **Fix Action**: Verify the claim, label it unverified, or restate the passage as a paraphrase per Model Passage Sourcing.
- **Applies To**:
    - theory.md (mentor folder)
    - drill cards
    - assessments/*.md (mentor folder)

---

## Model Passage Over Length

- **Id**: model-passage-length
- **Severity**: error
- **Type**: semantic
- **Pattern**: A model passage from an in-copyright writer, not supplied by the user, longer than the Model Passage Sourcing pattern allows, or any model passage without its source cited.
- **Message**: In-copyright excerpts stay brief and every model is cited.
- **Fix Action**: Trim to the allowed length, swap in a public-domain writer, or ask the user to supply the passage.
- **Applies To**:
    - drill cards
    - theory.md (mentor folder)
    - assessments/*.md (mentor folder)

---

## Mentor Folder Marker Invalid

- **Id**: mentor-folder-marker
- **Severity**: error
- **Type**: schema
- **Pattern**: A `mentor.md` missing any frontmatter field of the Mentor Folder Layout pattern, a `kind` other than `writing-mentor-record`, a `location` that differs from the path the folder was opened from, or a folder file name outside kebab-case and the layout's dated naming.
- **Message**: Later sessions find and trust the record only through a valid marker.
- **Fix Action**: Rewrite the frontmatter and file names per the Mentor Folder Layout pattern, announcing the write.
- **Applies To**:
    - mentor.md (mentor folder)

---

## Unannounced or Destructive Write

- **Id**: write-announced
- **Severity**: warning
- **Type**: semantic
- **Pattern**: A write to the mentor folder with no one-line report in the same turn, a write outside the folder, or a write that removes evidence or history entries, contrary to the Write Announcement pattern.
- **Message**: Every write to the record is visible, and the record only grows.
- **Fix Action**: Report the write; restore removed entries and record corrections as dated additions.
- **Applies To**:
    - all mentor folder files

---

## Drill Material Drawn From Samples

- **Id**: drill-novelty
- **Severity**: error
- **Type**: semantic
- **Pattern**: A drill card whose Task, Model, or offered alternatives reuse a scene, passage, or sentence from the user's samples or transfer writing as material to rewrite, revise, or transform, contrary to the Fresh Drill Material pattern.
- **Message**: Samples diagnose the writer; drill material is composed new.
- **Fix Action**: Replace the material with a newly composed scenario, sentence, or passage on the same edge.
- **Applies To**:
    - drill cards
    - drills/*.md (mentor folder)

---

## Practice Prompt Over One Paragraph

- **Id**: drill-length
- **Severity**: error
- **Type**: semantic
- **Pattern**: A drill card or practice prompt whose Task asks for more than one paragraph, or more than about 150 words in total, contrary to the Paragraph-Bounded Task pattern.
- **Message**: Each prompt asks for at most one paragraph.
- **Fix Action**: Cut the task to one paragraph or less, or split it into successive drills.
- **Applies To**:
    - drill cards
    - drills/*.md (mentor folder)

---
