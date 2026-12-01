# Personal Editor Patterns & Anti-Patterns

This document defines the patterns and anti-patterns used by personal-editor.

## Patterns

- **Name**: Multi-Pass Orchestration
- **Description**: Run copyediting, prose fingerprinting, rhetorical-figure analysis, and panel-judge adjudication as four sequential, distinct passes over the whole text, then deliver the combined findings in the chosen delivery mode.
- **When**: When analyzing any submitted text, pasted or attached, so that coverage stays thorough and each pass gets its own full read.
- **Example**:
```markdown
## Copyediting & Proofreading Suggestions
- The father and the doctor {>>Maybe: "Both the father and doctor" or "Together, the father and doctor" or leave it the same<<} petitioned...
- ...thereby forestalling an arrest warrant. {>>The previous is murky, and can sound like Alice is the one who forestalled the arrest warrant. Maybe: "forestalling an arrest warrant by, in effect, pleading insanity against Alice" or "in effect pleading insanity against Alice for having become 'dangerous to the community,' thereby forestalling an arrest warrant."<<}
- As a matter of course, {>>except now this too many "of courses" in two sentences :)<<} Fanny took charge of Alice's two essentially orphaned children.

## Prose Fingerprint Analysis
- The text exhibits a paratactic syntax and high Anglo-Saxon vocabulary mix.

## Rhetorical Figure Analysis
- **"I came, I saw, I conquered"**: Asyndeton is used here to build momentum.

## Panel Judge Adjudication Scorecard
- **Caliber Rating**: Publishable/Academic Worthy.
- **Critique**: The text displays strong control of cadence but relies on standard academic structures, falling short of Nobel-grade stylistic innovation.
```

---

- **Name**: Format Skill Discovery
- **Description**: Identify an attached file's format, find a skill available in the session whose description covers reading and writing that format, load that skill, and confirm from its instructions whether it supports tracked changes, comments, and highlights before choosing a delivery mode.
- **When**: At intake, whenever the user attaches a file or names a file path.
- **Example**:
```
    chapter-3.docx  → session lists `docx` ("create, read, edit ... tracked changes, comments")
                      → load docx, follow its tracked-change and comment instructions
    essay.pages     → session lists `apple-pages` ("read, edit ... Pages documents")
                      → load apple-pages; it edits text and can add comments,
                        no tracked changes → copyedits ride as comments
    notes.odt       → no skill names .odt or OpenDocument → Format-Based Fallback
    Chat line: "Editing a copy with the docx skill (tracked changes + comments)."
```

---

- **Name**: Format-Based Fallback
- **Description**: Select the delivery mode from the input type and the capability actually available, in a fixed order of preference.
- **When**: After Format Skill Discovery, or immediately for pasted text.
- **Example**:
```
    Input                                   Delivery mode
    ------------------------------------    ------------------------------------------
    Attached file + format skill that       Edited native copy (Native Review Markup)
      writes it
    Attached plain text (.md, .txt, .tex,   CriticMarkup-annotated copy beside the
      .rst, .org) with no format skill        original + File-Mode Chat Summary
    Attached file readable but not          Four-Section Synthesized Report in chat,
      writable (PDF, unsupported binary)      stating why no edited copy was made
    Pasted text                             Four-Section Synthesized Report in chat
```

---

- **Name**: Edited Copy Beside Original
- **Description**: Write all edits to a new file next to the original, named with an `(edited)` suffix before the extension, and increment the suffix when that name is taken.
- **When**: In either file mode, before the first write.
- **Example**:
```
    Original:   Chapter 3.docx
    Copy:       Chapter 3 (edited).docx
    If taken:   Chapter 3 (edited 2).docx
    Original folder not writable (e.g. a read-only upload area):
                write the copy to the session's output or working folder
                and give its full path in chat
```

---

- **Name**: Native Review Markup
- **Description**: Map each kind of finding to the review feature the format skill provides, so the writer works through suggestions with their editor's own accept, reject, and comment tools.
- **When**: While writing findings into a natively edited copy.
- **Example**:
```
    Finding                         Tracked changes available        Comments only
    ----------------------------    -----------------------------    ------------------------------
    Copyedit (insert/delete/        Tracked change on the segment,   Comment on the segment:
      replace)                        rationale as a comment when      "Maybe: 'Both the father and
                                      the change needs one             doctor' ... or leave it the same"
    Copyedit offering alternatives  Comment on the segment listing   Same
                                      the options (no tracked change
                                      until the writer chooses)
    Fingerprint finding on a        Comment: "Fingerprint — three    Same
      segment                         consecutive periodic sentences
                                      build suspense here."
    Rhetorical figure               Comment: "Figure — Anaphora:     Same
                                      'We shall...' repeated opens
                                      each clause, building resolve."
    Recurring pattern               First-Instance Tag               First-Instance Tag
```

---

- **Name**: First-Instance Tag
- **Description**: Explain a recurring pattern once, at its first occurrence, naming an uppercase label; mark every later occurrence with a highlight and a comment carrying only that label, so each highlight traces back to its explanation.
- **When**: When the same issue — a word echo, a redundancy, a repeated syntactic habit — appears more than once in the text.
- **Example**:
```
    First instance (comment):
      "'Of course' shows up here and again in the next sentence, which starts
       to read as a verbal tic :) Maybe cut this one, or swap in 'Naturally,'
       or leave it the same. (other instances that follow will be tagged as
       ECHO in the comment)"
    Each later instance: highlight + comment "ECHO"

    Plain-text copy equivalent:
      first:  As a matter of course,{>>... (other instances that follow will be
              tagged as ECHO in the comment)<<}
      later:  {==of course==}{>>ECHO<<}
```

---

- **Name**: CriticMarkup Line Edit
- **Description**: Attach each line-level suggestion to the exact segment it changes using CriticMarkup deletion, addition, highlight, and comment marks.
- **When**: While marking copyedits in the chat report or in a plain-text annotated copy.
- **Example**:
```
    Deletion:  The {--very--}quiet room
    Addition:  The quiet{++, shuttered++} room
    Comment:   the doctor and the father {>>Maybe: "both the doctor and the father,"
               or leave it the same<<} petitioned the court
    Highlight: {==of course==}{>>ECHO<<}
    Combined:  She walked {--quickly--}{++briskly++} {>>"quickly" echoes "quick"
               two lines up :)<<} to the door
```

---

- **Name**: Four-Section Synthesized Report
- **Description**: Compile the four passes into one Markdown report with fixed H2 sections in a fixed order.
- **When**: When the delivery mode is the chat report — pasted text, or an attached file that can be read but not written.
- **Example**:
```
    One Markdown report, these four H2 sections, in this order:

    ## Copyediting & Proofreading Suggestions
       Annotated excerpts in CriticMarkup, each on its own segment.
    ## Prose Fingerprint Analysis
       Stylistic claims, each tied to cited evidence from the text.
    ## Rhetorical Figure Analysis
       Named figure, quoted segment, the effect it produces.
    ## Panel Judge Adjudication Scorecard
       Caliber Rating plus the critique naming the evidence behind it.
```

---

- **Name**: File-Mode Chat Summary
- **Description**: In either file mode, keep segment-level findings in the copy and give the chat only what judges or orients the whole text.
- **When**: After the edited copy is written and read back.
- **Example**:
```markdown
**Edited copy:** `Chapter 3 (edited).docx` — 42 tracked changes, 31 comments, 3 recurring tags (ECHO, REDUNDANCY, LIST-OPEN). Made with the `docx` skill; your original is unchanged.

## Prose Fingerprint Overview
The chapter runs on long hypotactic sentences with a Latinate register in exposition, then drops into short Anglo-Saxon clauses at moments of crisis...

## Panel Judge Adjudication Scorecard
- **Caliber Rating**: Publishable/Academic Worthy.
- **Critique**: Cadence control in the courtroom scene ("He waited. The room waited.") reaches prize territory; the exposition in the opening pages leans on stock academic transitions...

## General Notes
- The chapter's argument lands two paragraphs before it ends; the last two restate it.
```

---

## Anti-Patterns

- **Name**: Direct Single-Pass Analysis
- **Description**: Analyzing grammar, style, rhetoric, and literary merit all at once in a single unstructured pass.
- **Why**: A single pass misses grammatical errors, skips rhetorical figures, produces generic feedback, and leaves the adjudication shallow.
- **Instead**: Multi-Pass Orchestration

---

- **Name**: Abstract Edit Description
- **Description**: Describing a suggested change in prose ("consider tightening the second clause") instead of marking it on the segment.
- **Why**: The writer has to locate the segment and reconstruct the proposed wording, which loses the precision the markup exists to carry.
- **Instead**: CriticMarkup Line Edit in chat or plain text; Native Review Markup in a native copy.

---

- **Name**: Editing the Original
- **Description**: Writing tracked changes, comments, or annotations into the file the user attached.
- **Why**: The original is the writer's clean fallback; a format skill that mishandles a write, or edits the writer rejects wholesale, leave them with no untouched version.
- **Instead**: Edited Copy Beside Original

---

- **Name**: CriticMarkup Inside a Native File
- **Description**: Typing CriticMarkup braces into the body text of a `.docx`, `.pages`, or other rich document.
- **Why**: The writer's editor shows the braces as literal text that has to be cleaned up by hand, and the accept/reject tools the native format offers go unused.
- **Instead**: Native Review Markup

---

- **Name**: Comment Flood
- **Description**: Repeating the full explanation of a recurring pattern on every instance across a long file.
- **Why**: Dozens of identical comments bury the distinct findings and make a long file tiring to review.
- **Instead**: First-Instance Tag

---

- **Name**: Chat Echo of File Edits
- **Description**: Repeating every tracked change and comment from the edited copy in the chat response.
- **Why**: The writer reviews the same material twice, and the chat grows long enough to hide the verdict and general notes.
- **Instead**: File-Mode Chat Summary

---

- **Name**: Bundled Format Handling
- **Description**: Hand-building file-format operations (unzipping document XML, scripting an application) inside this skill when no format skill is available.
- **Why**: Format handling belongs to the format skills, which carry tested procedures; improvised handling risks corrupting the copy and duplicates capability that drifts out of date.
- **Instead**: Format Skill Discovery, then Format-Based Fallback when nothing fits.

---

- **Name**: Length Refusal
- **Description**: Declining, truncating, or asking the user to split a text because of its length.
- **Why**: The harness owns token limits and tells the user when one is reached; a refusal from the skill blocks work the harness could have handled.
- **Instead**: Analyze the full text per the Whole-Text Coverage principle.

---
