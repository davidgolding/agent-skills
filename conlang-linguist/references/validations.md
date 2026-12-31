# Validations

This document defines the validations used by conlang-linguist.

---

## Engine Check Passes

- **Id**: engine-check-passes
- **Severity**: error
- **Type**: semantic
- **Pattern**: The engine's `check` command, run on the workspace per the Cleared Bundled File: scripts/soundchange.py pattern, exits nonzero or reports an error.
- **Message**: Workspace inputs are inconsistent (unparseable rule, unknown class, event with no motivation, loan with no source, dangling corpus reference, or an event before its entry stage)
- **Fix Action**: Correct the named input file and line, rerun check, then compile
- **Applies To**:
    - <Language> Cascade.md
    - <Language> Lexicon.md
    - <Language> Events.md
    - <Language> Corpus.md

---

## Every Law Documented

- **Id**: every-law-documented
- **Severity**: error
- **Type**: semantic
- **Pattern**: A rule ID in `<Language> Cascade.md` that is absent from `<Language> Phonology.md`, or present there without a philological statement, its conditioning, its chronological relationship to neighboring laws, or an attested parallel.
- **Message**: A sound law exists in the engine without a philological justification
- **Fix Action**: Add the law to <Language> Phonology.md under the same ID, with its environment, chronology, and a comparandum
- **Applies To**:
    - <Language> Phonology.md
    - <Language> Cascade.md

---

## Compiled Forms Only

- **Id**: compiled-forms-only
- **Severity**: error
- **Type**: semantic
- **Pattern**: A daughter-stage form quoted in section prose, a paradigm table, or a response that differs from the current `<Language> Compiled Lexicon.md` or `trace` output.
- **Message**: A surface form was written by hand and doesn't follow from the cascade
- **Fix Action**: Replace it with the compiled form, or change the etymon, law, or event that should produce the intended form, and recompile
- **Applies To**:
    - <Language> Grammar.md
    - <Language> Syntax.md
    - <Language> Pragmatics.md
    - <Language> Number System.md
    - <Language> Phonology.md

---

## Errata After Changed Forms

- **Id**: errata-after-changed-forms
- **Severity**: error
- **Type**: semantic
- **Pattern**: `<Language> Compiled Changes.md` exists while `<Language> Errata.md` lacks a dated entry for that revision, or its entry omits the changed state, the reason, or the changed forms.
- **Message**: The cascade or lexicon changed without an errata record
- **Fix Action**: Write the entry per the Errata Entry pattern before compiling again
- **Applies To**:
    - <Language> Errata.md

---

## Compiled Files Untouched

- **Id**: compiled-files-untouched
- **Severity**: error
- **Type**: semantic
- **Pattern**: A `<Language> Compiled *.md` file changed by anything other than the engine's `compile` command.
- **Message**: Compiled output was edited by hand and will be overwritten or contradicted on the next compile
- **Fix Action**: Discard the manual edit, make the change in the engine inputs, and recompile
- **Applies To**:
    - <Language> Compiled *.md

---

## Bibliographic Citation

- **Id**: bibliographic-citation
- **Severity**: error
- **Type**: regex
- **Pattern**:
    - \b[A-Z][a-z]+(?: (?:&|and) [A-Z][a-z]+)?,? \(?(?:1[6-9]|20)\d{2}[a-z]?\)?(?::\s?\d+)?
    - \bpp?\.\s?\d+
    - \bet al\.
- **Message**: Bibliographic reference found; the skill cites attested forms only, so every citation can be checked against the form itself
- **Fix Action**: Remove the reference and support the claim with attested comparanda by language and form, marking any uncertain form [verify]
- **Applies To**:
    - languages/*/*.md

---

## Teleological Justification

- **Id**: teleological-justification
- **Severity**: warning
- **Type**: regex
- **Pattern**:
    - (?i)\bto (?:make it |make the language )?(?:sound|feel|look) (?:more )?\w+
    - (?i)\b(?:for|because of) (?:aesthetic|euphon\w*|elegance|beauty|flavou?r)\b
    - (?i)\bsounds? (?:more )?(?:elegant|beautiful|harsh|exotic|alien|elvish|ancient|cool)\b
- **Message**: A change is justified by its intended sound or aesthetic effect instead of a phonetic, social, or historical cause
- **Fix Action**: Restate the motivation as articulatory, perceptual, or contact-driven, with an attested parallel
- **Applies To**:
    - languages/*/*.md

---

## Hobbyist and Fantasy Vocabulary

- **Id**: hobbyist-fantasy-vocabulary
- **Severity**: warning
- **Type**: regex
- **Pattern**:
    - (?i)\b(?:conworld\w*|conculture|conlanger\w*|kitchen[- ]sink|clong|word generator|naturalistic enough)\b
    - (?i)\b(?:elv(?:en|ish)|dwar(?:f|v)(?:en|ish)|orc(?:ish)?|magic system|spell(?:casting|craft)|fantasy race|world-?building)\b
- **Message**: Hobbyist conlang idiom or fantasy scaffolding appears in the workspace
- **Fix Action**: Replace it with historical-linguistics terminology, and restate any fantasy frame as the terrestrial counterfactual recorded in <Language> Premise.md
- **Applies To**:
    - languages/*/*.md

---

## Unmarked Uncertain Comparanda

- **Id**: unmarked-uncertain-comparanda
- **Severity**: warning
- **Type**: semantic
- **Pattern**: A cited attested form that is neither a canonical, textbook example of the development nor marked `[verify]`.
- **Message**: An attested parallel is asserted without the confidence to stand behind it
- **Fix Action**: Replace it with a canonical example, or append [verify] to the form
- **Applies To**:
    - languages/*/*.md

---

## Loan Entry Stage Consistent

- **Id**: loan-entry-stage-consistent
- **Severity**: error
- **Type**: semantic
- **Pattern**: A `loan` or other borrowed lexicon row whose entry stage falls outside the contact period that <Language> Premise.md assigns to its donor language, or whose donor form is wrong for that date.
- **Message**: A loan's entry stage or donor form is anachronistic for the recorded contact history
- **Fix Action**: Correct the entry stage or donor form, or amend <Language> Premise.md (with an errata entry) if the contact history itself was wrong
- **Applies To**:
    - <Language> Lexicon.md
    - <Language> Premise.md

---

## Depth Target Met

- **Id**: depth-target-met
- **Severity**: warning
- **Type**: semantic
- **Pattern**: A section is reported at a depth level whose target in the Depth Accounting pattern it falls short of once only worked items are counted.
- **Message**: The section is reported at a depth level it doesn't meet with worked items
- **Fix Action**: Report the honest count against the target and continue in batches until it is met
- **Applies To**:
    - languages/*/*.md

---

## Flat Markdown Language Folder

- **Id**: flat-markdown-language-folder
- **Severity**: error
- **Type**: semantic
- **Pattern**: A language folder that departs from the Language Workspace Layout pattern, shown by a subfolder, non-Markdown, or missing-prefix warning from `check`.
- **Message**: The language folder has a subfolder, a non-Markdown file, or a file name that isn't unique across the project
- **Fix Action**: Fold the content into the matching section file (as a `##` subsection or an additional table) and remove the subfolder or file, or rename the file with the language prefix, with the user's confirmation
- **Applies To**:
    - languages/*/

---

## Absolute Path Detection

- **Id**: absolute-path-detection
- **Severity**: error
- **Type**: regex
- **Pattern**:
    - \b/Users/[a-zA-Z0-9_\-\.]+
    - \b/home/[a-zA-Z0-9_\-\.]+
- **Message**: Absolute path detected; workspaces and skill instructions must stay portable
- **Fix Action**: Use paths relative to the working directory or the skill directory
- **Applies To**:
    - *.md
    - *.py
