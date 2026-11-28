# Sharp Edges

This document defines the sharp edges used by musicologist.

---

## Measure Duration Drift

- **Id**: measure-duration-drift
- **Summary**: Generated or edited measures whose note durations in some voice don't sum to the time signature.
- **Severity**: critical
- **Situation**: Elaborating a skeleton with figuration (triplets, dotted rhythms, a cadential run), or replacing one voice of a multi-voice measure, leaves a measure a sixteenth short or a beat long.
- **Why**: Duration arithmetic is exact and cumulative, and a language model's token-by-token output doesn't track it. Notation apps then pad, truncate, or shift later notes, so the error spreads beyond the measure where it occurred.
- **Solution**:
    - Build rhythms with the music library's duration objects and check every voice of every written measure against the measure's bar duration.
    - Generate figuration from a pattern function per beat or bar, so totals are correct by construction.
    - Re-parse the exported file and repeat the check on the re-parsed score.
- **Symptoms**:
    - MuseScore shows a measure with a "+" or "-" duration marker, or fills gaps with invisible rests.
    - Notes after the faulty measure land on the wrong beats.
- **Detection Pattern**: Any voice in any measure, other than a pickup or its complementary final measure, whose summed note and rest durations differ from the measure's time-signature duration.

---

## Pickup and Irregular Measures

- **Id**: pickup-irregular-measures
- **Summary**: Treating pickups, complementary final measures, and cadenza or free-meter measures as duration errors, or numbering them wrongly in commentary.
- **Severity**: high
- **Situation**: A hymn tune with an anacrusis (such as The First Noel) gets "repaired" by padding its pickup to a full bar, or the commentary calls the first full bar "m. 2."
- **Why**: MusicXML marks pickups as implicit measures, often numbered 0, and the final measure may complete the pickup. Stream indices and displayed measure numbers diverge from the first bar onward.
- **Solution**:
    - Treat measures marked implicit, and a final measure whose length complements the pickup, as legal short measures.
    - Cite measures by their displayed numbers, including number suffixes, as the user sees them in their notation app.
    - Report free-meter or cadenza measures as notes, not errors, unless the user asks for a fix.
- **Symptoms**:
    - A rest-padded pickup appears in the output.
    - Measure citations are off by one from what the user sees in their notation app.
- **Detection Pattern**: Notation checks that flag the first or last measure of a score, or commentary measure numbers that disagree with the score's displayed measure numbers.

---

## Concert and Written Pitch Confusion

- **Id**: concert-written-pitch-confusion
- **Summary**: Analyzing, checking, or writing transposing parts at the wrong pitch level.
- **Severity**: high
- **Situation**: An arrangement adds a B♭ clarinet. The agent analyzes harmony with the clarinet at written pitch, or exports its part at concert pitch with no transposition encoded.
- **Why**: MusicXML stores transposing parts at written pitch along with a transposition, while harmony and voice leading happen at sounding pitch. Mixing the two levels produces false parallels, wrong chord labels, or unplayable parts.
- **Solution**:
    - Convert the working score to sounding pitch for analysis and style checks.
    - Convert back to written pitch, with each instrument's transposition encoded, before export.
    - Check written range for playability and sounding range for ensemble balance.
- **Symptoms**:
    - Chord labels that make no sense in bars where the transposing instrument plays.
    - Playback of the delivered MIDI puts one part in the wrong key.
- **Detection Pattern**: A transposing instrument part whose exported notes equal its concert-pitch notes, or whose encoded transposition is missing; or harmonic labels computed while any part was at written pitch.

---

## Enharmonic Misspelling

- **Id**: enharmonic-misspelling
- **Summary**: Correct pitches spelled with the wrong letter name for their key and function.
- **Severity**: medium
- **Situation**: An applied dominant in D major is written with B♭ instead of A♯, or a chromatic passing tone is spelled against its direction.
- **Why**: Pitch generation by MIDI number or semitone arithmetic discards spelling. The music sounds right but reads wrong, and Roman-numeral analysis of the misspelled chord fails.
- **Solution**:
    - Generate pitches by interval and scale degree from the key or chord root, not by semitone count.
    - Respell each new chord from its root and quality, and spell chromatic passing tones in the direction of motion.
- **Symptoms**:
    - Diminished-third or augmented-second intervals where a step was intended.
    - Roman numerals that come back as unusual or unanalyzable figures.
- **Detection Pattern**: Notes whose spelling yields a diminished or augmented interval to the chord root or to the adjacent note in the same voice where the enharmonic equivalent would yield a diatonic or functional interval.

---

## MSCZ Round-Trip Layout Loss

- **Id**: mscz-round-trip-loss
- **Summary**: Converting `.mscz` to MusicXML and back loses MuseScore-specific layout, styles, and settings.
- **Severity**: high
- **Situation**: The user's arrangement has custom staff spacing, manual breaks, palette styles, or playback settings, and the delivered `.mscz` comes back with default layout everywhere.
- **Why**: MusicXML carries notation but only part of MuseScore's engraving and style data, so a round trip through it can't reproduce the original's layout.
- **Solution**:
    - Tell the user, when delivering an `.mscz` rebuilt from MusicXML, that layout and style settings may differ from their original. Their original stays intact beside it.
    - Compare the rendered first page with a render of the original, and list visible layout differences in the delivery summary.
- **Symptoms**:
    - Page count or system breaks differ in unchanged sections.
    - Custom text styles or fonts revert to defaults.
- **Detection Pattern**: Delivered `.mscz` files whose rendered pages differ from the original's in measures the plan did not touch.

---

## Collateral Edits Outside the Splice

- **Id**: collateral-edits-outside-splice
- **Summary**: Measures or parts outside the approved plan change during a write.
- **Severity**: critical
- **Situation**: Rewriting the piano part re-voices one violin note, shifts a dynamic, drops a slur, or renumbers measures as a side effect of rebuilding the score.
- **Why**: Rebuilding whole parts or scores from a summary loses detail that the summary never held: articulations, slurs, text, ties, and voice assignments.
- **Solution**:
    - Edit the parsed source score in place in memory, replacing only the measures and parts in the plan.
    - Run the preservation diff on pitches, durations, offsets, ties, and markings for everything outside the plan before writing the output.
- **Symptoms**:
    - The user finds changes in the violin part of a piano-only rewrite.
    - Markings or lyrics disappear from unchanged measures.
- **Detection Pattern**: Any note, rest, tie, dynamic, articulation, slur, lyric, or text element outside the approved measures and parts that differs between the source and the output.

---

## Context Flood

- **Id**: context-flood
- **Summary**: Loading raw MusicXML or full-score dumps into the conversation.
- **Severity**: high
- **Situation**: The agent reads an entire `.musicxml` file, or prints every note of a 200-measure score, to understand it.
- **Why**: MusicXML is extremely verbose, so attention goes to tags instead of music, and instructions from the skill get dropped.
- **Solution**:
    - Work from the Compact Score Summary.
    - Summarize long scores by section, and expand only the measures in question.
- **Symptoms**:
    - The agent loses track of the approved plan or the latitude level.
    - Responses slow down and analysis turns generic.
- **Detection Pattern**: Reading a MusicXML file's full text into the conversation, or printing per-note listings for more than about 16 measures at once.

---

## Key and Chord Misreads

- **Id**: key-chord-misreads
- **Summary**: Automatic key-finding and chordify-based labeling produce confident but wrong analyses.
- **Severity**: medium
- **Situation**: A key-finding algorithm labels a passage in the relative minor, a modal tune comes back as "major" or "minor," or a chord containing passing and suspended tones gets labeled as an unusual chord.
- **Why**: Key-profile algorithms work on pitch distributions over a window and can't hear cadences. Chordify combines every simultaneous pitch, including nonchord tones.
- **Solution**:
    - Use automatic labels only as a first draft, and confirm the key at each cadence from the bass and melody.
    - Label harmony on metrically strong beats and at chord changes, filtering passing, neighbor, and suspension tones before labeling.
    - For modal music, judge the mode from final, ambitus, and cadence points.
- **Symptoms**:
    - Roman numerals that change on every eighth note.
    - Key labels that disagree with the cadences.
- **Detection Pattern**: Analyses whose key assignment disagrees with the goal chord of the nearest cadence, or whose harmonic rhythm is faster than the music's prevailing chord changes.

---

## Annotation Display Loss

- **Id**: annotation-display-loss
- **Summary**: Analysis labels written into MusicXML don't appear, or appear in the wrong place, when opened in MuseScore.
- **Severity**: medium
- **Situation**: Roman numerals encoded as harmony elements are hidden or reinterpreted as chord symbols, or text directions attach to the wrong staff.
- **Why**: Notation apps support MusicXML elements unevenly, and the same label can be encoded several ways.
- **Solution**:
    - Use the encodings in the Annotated Analysis Copy pattern: lyrics under the lowest staff, text directions, and rehearsal marks.
    - Render the annotated copy and look at every page before delivery.
- **Symptoms**:
    - The PDF shows no labels, or shows chord symbols like "IV6" placed as if they were pitches.
- **Detection Pattern**: Rendered pages of an annotated copy with fewer visible labels than the analysis wrote.

---

## Latitude Creep

- **Id**: latitude-creep
- **Summary**: A rewrite drifts beyond the approved latitude level phrase by phrase.
- **Severity**: high
- **Situation**: Under "texture only," later phrases pick up new harmonies to make the figuration flow, or a "texture + idiom" rewrite gains an introduction.
- **Why**: Elaboration invites local improvement, and each small change seems justified on its own.
- **Solution**:
    - Keep the approved plan and the idiom sheet in view while elaborating each phrase.
    - Compare the output's harmony per beat against the skeleton, and list every harmonic change in the delivery summary.
    - Propose any further change as a new plan before writing it.
- **Symptoms**:
    - The delivery summary lists harmonic changes the plan didn't name.
    - The user recognizes fewer of their own choices than expected.
- **Detection Pattern**: Harmonic, phrase-length, or melodic differences between the output and the source skeleton that the approved plan does not name.

---

## Multi-Voice Measure Handling

- **Id**: multi-voice-measures
- **Summary**: Mishandling multiple voices on one staff or grand-staff parts during summary, splice, or check.
- **Severity**: high
- **Situation**: A piano part has two voices in the right hand and cross-staff notes, and the agent's edit merges voices, drops a voice, or checks durations on the combined staff.
- **Why**: MusicXML represents voices with backup/forward offsets, and the music library models them as separate streams inside each measure. Treating a staff as one line of notes breaks both.
- **Solution**:
    - Summarize, splice, and check per voice.
    - Keep voice numbers stable across a splice.
    - Treat each staff of a grand-staff part as its own target in plans and diffs.
- **Symptoms**:
    - Stems flip unexpectedly, notes stack as chords that were separate voices, or a voice vanishes in the output.
- **Detection Pattern**: Output measures whose voice count or voice numbering differs from the source in measures the plan did not target, or duration checks computed on combined voices.

---

## Silent Degradation

- **Id**: silent-degradation
- **Summary**: Skipping rendering, `.mscz` handling, or analysis because a tool is missing, without telling the user.
- **Severity**: medium
- **Situation**: MuseScore isn't installed, so the agent delivers a MusicXML file with no PDF or MIDI and no explanation, or attempts an analysis in the Reader tier.
- **Why**: The user expects the full delivery set and can't tell a missing tool from a failed job.
- **Solution**:
    - State the capability tier at the start of the job.
    - In the delivery summary, name each output that was skipped and the tool that would enable it.
- **Symptoms**:
    - The user asks where the PDF or MIDI is.
    - Analysis in the Reader tier reads like guesswork.
- **Detection Pattern**: A delivery that omits renders, MIDI, or `.mscz` output with no stated reason, or analysis or composition output produced while music21 was unavailable.
