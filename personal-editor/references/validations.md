# Validations

This document defines the validations used by personal-editor.

---

## Original File Unmodified

- **Id**: source-file-unmodified
- **Severity**: error
- **Type**: semantic
- **Pattern**:
    - Any write, tracked change, comment, or annotation applied to the file the user attached rather than to a new copy.
- **Message**: Edits belong in a copy beside the original; the attached file stays exactly as the writer supplied it.
- **Fix Action**: Write the edits to `<name> (edited).<ext>` (incrementing the suffix if taken) per the Edited Copy Beside Original pattern, and report the copy's path in chat.
- **Applies To**:
    - Attached files in either file mode

---

## Native Copy Free of CriticMarkup

- **Id**: native-copy-no-criticmarkup
- **Severity**: error
- **Type**: regex
- **Pattern**:
    - `\{(--|\+\+|==|~~|>>)` appearing in the body text of a natively edited copy
- **Message**: A native document carries suggestions as tracked changes and comments; CriticMarkup braces in its text show up as literal characters.
- **Fix Action**: Remove the braces and re-record each suggestion with the format skill's tracked-change or comment feature, per the Native Review Markup pattern.
- **Applies To**:
    - Natively edited copies (e.g. `*.docx`, `*.pages`)

---

## CriticMarkup Syntax Well-Formed

- **Id**: criticmarkup-syntax-well-formed
- **Severity**: warning
- **Type**: syntax
- **Pattern**:
    - An annotation with an unmatched or malformed delimiter — an opening `{--`, `{++`, `{==`, or `{>>` with no matching `--}`, `++}`, `==}`, or `<<}`.
- **Message**: This CriticMarkup annotation has an unbalanced delimiter, so the text renders with literal markup showing.
- **Fix Action**: Close the annotation with its matching delimiter, keeping the annotated segment inside the braces.
- **Applies To**:
    - Copyediting & Proofreading Suggestions section of the chat report
    - Plain-text annotated copies

---

## Recurring Tags Traceable

- **Id**: recurring-tag-traceable
- **Severity**: warning
- **Type**: semantic
- **Pattern**:
    - A label-only highlight or comment (e.g. `ECHO`) with no earlier first-instance comment that explains the pattern and names that label.
    - One label used for two different recurring patterns.
- **Message**: Each tagged instance needs a first-instance comment the writer can trace it back to.
- **Fix Action**: Add the explanation and the line "(other instances that follow will be tagged as LABEL in the comment)" to the first instance, and give each distinct pattern its own label, per the First-Instance Tag pattern.
- **Applies To**:
    - Natively edited copies
    - Plain-text annotated copies

---

## Chat Report Carries All Four Sections

- **Id**: report-four-sections-present
- **Severity**: error
- **Type**: schema
- **Pattern**:
    - A chat report missing any of the Copyediting & Proofreading Suggestions, Prose Fingerprint Analysis, Rhetorical Figure Analysis, or Panel Judge Adjudication Scorecard sections, or presenting them out of that order.
- **Message**: The chat report must carry all four pass sections, in order — a missing section means a pass was skipped rather than reported.
- **Fix Action**: Run the missing pass and add its section in position, per the Four-Section Synthesized Report pattern.
- **Applies To**:
    - Chat reports for pasted text and read-only formats

---

## File-Mode Chat Summary Complete

- **Id**: file-mode-summary-complete
- **Severity**: error
- **Type**: schema
- **Pattern**:
    - A file-mode chat response missing the edited copy's path, the format skill used (or the fallback taken), the Prose Fingerprint Overview, or the Panel Judge Adjudication Scorecard.
- **Message**: In file mode the chat carries the whole-text judgments and the way to find the copy; without them the writer has edits but no verdict or location.
- **Fix Action**: Add the missing element per the File-Mode Chat Summary pattern.
- **Applies To**:
    - Chat responses in either file mode

---

## Adjudication Cites Its Evidence

- **Id**: adjudication-cites-evidence
- **Severity**: warning
- **Type**: semantic
- **Pattern**:
    - A caliber rating stated with no reference to a specific stylistic feature or segment supporting it.
- **Message**: A caliber rating needs the stylistic evidence that produced it, so the writer can check the judgment against the text.
- **Fix Action**: Name the specific stylistic features — cadence, syntax, diction, structural choices — and the segments exhibiting them that place the text at that rating, drawing on its whole span.
- **Applies To**:
    - Panel Judge Adjudication Scorecard, in the chat report or the file-mode chat summary

---
