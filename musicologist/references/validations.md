# Validations

This document defines the validations used by musicologist.

---

## Measure Durations Total Correctly

- **Id**: score-measure-durations
- **Severity**: error
- **Type**: schema
- **Pattern**: In an output score, any voice of any measure whose summed note and rest durations differ from the measure's time-signature duration, excluding measures marked implicit (pickups) and a final measure whose duration complements the pickup.
- **Message**: A measure's durations don't match its time signature; notation apps will pad, truncate, or shift notes.
- **Fix Action**: Rebuild the measure's rhythm with duration objects so each voice totals the bar duration, re-export, and re-check the re-parsed file.
- **Applies To**:
    - *.musicxml
    - *.mxl
    - *.mscz

---

## Output Re-Parses Cleanly

- **Id**: score-reparse-clean
- **Severity**: error
- **Type**: syntax
- **Pattern**: An output score that raises an error, or drops parts or measures, when parsed again by the music library or converted by MuseScore.
- **Message**: The output file is malformed or loses content on reload.
- **Fix Action**: Rebuild the output from the in-memory score with the library's writer, then re-parse it and compare part and measure counts against the working score.
- **Applies To**:
    - *.musicxml
    - *.mxl
    - *.mscz

---

## Ties Connect Equal Pitches

- **Id**: score-tie-integrity
- **Severity**: error
- **Type**: schema
- **Pattern**: A tie start with no matching tie stop on the next note of the same pitch in the same voice, or a tie between notes of different pitches.
- **Message**: Broken or mismatched tie.
- **Fix Action**: Remove the tie, or extend it to the next same-pitch note in the voice, according to the intended rhythm.
- **Applies To**:
    - *.musicxml
    - *.mxl
    - *.mscz

---

## Original File Untouched

- **Id**: original-file-untouched
- **Severity**: error
- **Type**: semantic
- **Pattern**: The source score's bytes or modification time differ after the job, or the output path equals the source path, without an explicit overwrite request from the user in this conversation.
- **Message**: The original file was modified; every result must be written as a new version.
- **Fix Action**: Restore the original from the in-memory or scratch copy if possible, tell the user what happened, and write the result under a Descriptive New Version name.
- **Applies To**:
    - *.musicxml
    - *.mxl
    - *.mscz

---

## Untouched Measures and Parts Preserved

- **Id**: splice-preservation
- **Severity**: error
- **Type**: semantic
- **Pattern**: Any note, rest, tie, dynamic, articulation, slur, lyric, text element, or voice assignment outside the approved plan's measures and parts that differs between source and output.
- **Message**: The output changes music the plan did not cover.
- **Fix Action**: Restore the affected measures from the source and redo the splice, limited to the measures and parts the plan names.
- **Applies To**:
    - *.musicxml
    - *.mxl
    - *.mscz

---

## No Hand-Authored MusicXML

- **Id**: no-hand-authored-musicxml
- **Severity**: error
- **Type**: regex
- **Pattern**:
    - <(?:note|measure|attributes|backup|forward)\b
    - \.replace\(\s*['"]<
- **Message**: A script writes or edits MusicXML elements as literal text instead of through the music library.
- **Fix Action**: Rewrite the script to build or modify notation through music21 objects and export with the library's writer.
- **Applies To**:
    - *.py

---

## Approval Before Rewrite

- **Id**: approval-before-rewrite
- **Severity**: error
- **Type**: semantic
- **Pattern**: A composition or arrangement output written before the user approved a latitude level and plan (or, for compose-from-brief, the authored skeleton) in this conversation.
- **Message**: Music was rewritten without an approved plan.
- **Fix Action**: Withhold the output, present the latitude ladder and plan, end the turn, and write only after approval.
- **Applies To**:
    - *.musicxml
    - *.mxl
    - *.mscz

---

## Changes Within Approved Latitude

- **Id**: changes-within-latitude
- **Severity**: error
- **Type**: semantic
- **Pattern**: Harmonic, melodic, phrase-length, or structural differences between output and source skeleton that the approved plan does not name, or that exceed the approved latitude level.
- **Message**: The rewrite went beyond what the user approved.
- **Fix Action**: Revert the unplanned changes to the skeleton's version, or propose them as a new plan and end the turn.
- **Applies To**:
    - *.musicxml
    - *.mxl
    - *.mscz

---

## Style Departures Reported, Not Rewritten

- **Id**: style-departures-reported
- **Severity**: warning
- **Type**: semantic
- **Pattern**: A composition or arrangement delivery with no style report, a style report entry without measure, beat, and part, or notes changed after the style check to remove a reported departure without the user asking.
- **Message**: Style checks must produce a located report and leave the music as written.
- **Fix Action**: Run the style checks, list each departure with measure, beat, and part, and restore any notes changed solely to satisfy a style rule.
- **Applies To**:
    - *.md
    - *.musicxml
    - *.mxl
    - *.mscz

---

## Transposing Parts at Written Pitch

- **Id**: transposing-parts-written-pitch
- **Severity**: error
- **Type**: semantic
- **Pattern**: An exported part for a transposing instrument whose notes are at concert pitch, or whose transposition is missing or wrong for the instrument named.
- **Message**: A transposing part is written at the wrong pitch level.
- **Fix Action**: Set the part's instrument and transposition, convert the score to written pitch, and re-export.
- **Applies To**:
    - *.musicxml
    - *.mxl
    - *.mscz

---

## Commentary Cites Measures

- **Id**: commentary-cites-measures
- **Severity**: warning
- **Type**: semantic
- **Pattern**: An analytical or stylistic claim in commentary, a style report, or a change list with no displayed measure number, or citing a measure number that disagrees with the score's displayed numbering.
- **Message**: Every analytical claim needs a checkable measure reference.
- **Fix Action**: Add the displayed measure number (with beat and part where relevant), or cut the claim.
- **Applies To**:
    - *.md

---

## Repertoire Vocabulary Matches the Music

- **Id**: repertoire-vocabulary-match
- **Severity**: warning
- **Type**: semantic
- **Pattern**: Analysis labels drawn from one repertoire's vocabulary applied to another, such as Roman numerals as the primary analysis of modal polyphony, or tonal function labels in place of chord symbols for jazz harmony.
- **Message**: The analytical vocabulary doesn't fit the repertoire.
- **Fix Action**: Reanalyze with the vocabulary the Repertoire Skeleton Vocabulary pattern assigns to this music.
- **Applies To**:
    - *.md
    - *.musicxml
    - *.mxl
    - *.mscz

---

## Install Consent Recorded

- **Id**: install-consent
- **Severity**: error
- **Type**: semantic
- **Pattern**: A package or application install command (pip, brew, apt, winget, or an installer) run before the user approved that specific install in this conversation.
- **Message**: Tools were installed without the user's approval.
- **Fix Action**: Tell the user what was installed and how to remove it, and from then on show install commands and wait for a yes.
- **Applies To**:
    - *.sh
    - *.py
    - *.md

---

## Delivery Set Complete or Explained

- **Id**: delivery-set-complete
- **Severity**: warning
- **Type**: schema
- **Pattern**: A delivery that lacks the output score, a PDF, PNG pages, or a MIDI file while MuseScore is available, or that lacks a stated reason for each missing item when it isn't.
- **Message**: The delivery set is incomplete without explanation.
- **Fix Action**: Render the missing items, or name each skipped output and the tool that would enable it.
- **Applies To**:
    - *.pdf
    - *.png
    - *.mid
    - *.md

---

## Scope Boundary Respected

- **Id**: scope-boundary
- **Severity**: warning
- **Type**: semantic
- **Pattern**: The skill takes on a request outside its scope as if it were in scope: post-tonal analysis, teaching exercises or graded part-writing feedback, multi-score or corpus comparison, standalone transposition or part extraction, OMR or audio transcription, or audio rendering beyond MIDI.
- **Message**: This request falls outside the musicologist skill's scope.
- **Fix Action**: Tell the user which boundary applies and offer the closest in-scope job (for example an arrangement that includes the transposing instrument, or analysis of one score at a time).
- **Applies To**:
    - *.md
