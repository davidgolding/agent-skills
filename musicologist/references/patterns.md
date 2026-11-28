# Musicologist Patterns & Anti-Patterns

This document defines the patterns and anti-patterns used by musicologist.

## Patterns

- **Name**: Toolchain Probe and Capability Tier
- **Description**: At the start of the first job in a session, check for Python with music21 and for the MuseScore command-line executable, then set one of three capability tiers. **Full** (music21 and MuseScore present): every job family, `.mscz` input and output, and PDF/PNG/MIDI rendering. **No renderer** (music21 present, MuseScore absent): every job family on `.musicxml`/`.mxl`; no `.mscz` handling, rendering, or MIDI. **Reader** (music21 absent): only reading, measure summaries, and notation checks, using Python's standard-library XML parser on uncompressed MusicXML (or after unzipping `.mxl`). In the Reader tier, analysis, composition, and arrangement are unavailable. Report the tier to the user in one sentence before the job begins.
- **When**: Before the first file operation in a session, and again whenever an install the user approved finishes.
- **Example**:
```
    Detect music21:   python3 -c "import music21; print(music21.__version__)"
    Detect MuseScore: look on PATH for mscore, mscore4, musescore, MuseScore4, or
                      mscore4portable; on macOS also check the app bundle at
                      "MuseScore 4.app/Contents/MacOS/mscore" in the Applications folder.

    Install commands to show (run only after the user says yes):
      music21 (project-local):  python3 -m venv .venv && .venv/bin/python -m pip install music21
      MuseScore on macOS:        brew install --cask musescore
      MuseScore on Linux:        the distribution's musescore package, or the AppImage from musescore.org
      MuseScore on Windows:      the installer from musescore.org

    Tier report: "music21 9.x is ready; MuseScore isn't installed, so I can read and
    write MusicXML but can't open .mscz files or render pages and MIDI."
```

---

- **Name**: Working-Copy Intake
- **Description**: Convert every input into an in-memory music21 score loaded from MusicXML. Parse `.musicxml` and `.mxl` directly. Convert `.mscz` to a temporary MusicXML file with MuseScore first and parse that. Leave the source file itself untouched for the whole job. When the input is `.mscz` and MuseScore is unavailable, ask the user to export MusicXML from MuseScore (File → Export → MusicXML) and end the turn.
- **When**: Every job, at intake.
- **Example**:
```
    mscore -o "/tmp-workdir/First Noel.musicxml" "First Noel.mscz"
    score = music21.converter.parse("/tmp-workdir/First Noel.musicxml")
    # Keep intermediate files in a session scratch or temp directory, apart from the user's files.
```

---

- **Name**: Compact Score Summary
- **Description**: Build one text line per measure per part: displayed measure number, time and key signature changes, a chord or pitch summary per beat, voice count, and any marks the job cares about. Summarize long scores in sections and expand only the measures under discussion. Reason from this summary rather than from raw MusicXML.
- **When**: After intake in every job, before analysis, planning, or locating repair targets.
- **Example**:
```
    Score: The First Noel | parts: Violin, Piano (RH, LH) | 3/4 | D major | 32 mm. + pickup
    m0 (pickup, 1 beat)  Vn: F#5 E5 | Pno: —
    m1  Vn: D5. E5 F#5 G5      | RH: [D4 F#4 A4] ×3 | LH: D3 (dotted half)    harm: D
    m2  Vn: A5 (half) B5 A5    | RH: [D4 F#4 A4] ×3 | LH: D3                    harm: D
    m3  Vn: A5 B5 C#6 D6 C#6 B5| RH: [D4 G4 B4] [E4 A4 C#5] | LH: G2 A2          harm: G | A
    ...
```

---

- **Name**: Repertoire Skeleton Vocabulary
- **Description**: Choose the analytical vocabulary from the repertoire, not from habit, and use it for the skeleton, the annotations, and the commentary.
  - **Common-practice tonal:** key areas and modulations, Roman numerals with inversion figures, cadence types (PAC, IAC, HC, DC, PC), phrase and period structure, and form (binary, ternary, sonata, rondo, fugue).
  - **Early music:** mode with final and ambitus, cadences named by their voice-pair clausulae (cantizans/tenorizans) and goal sonority, imitative points and their entries, cantus firmus where present, and text-underlay units.
  - **Jazz and popular:** chord symbols with extensions, functional harmony with substitutions (tritone, backdoor, secondary ii–V), guide-tone lines, and song form (AABA, verse–chorus, 12-bar blues).
- **When**: Choosing how to analyze a score or how to describe a skeleton, and whenever a score crosses repertoires (for example a modal hymn tune in a Classical arrangement).
- **Example**:
```
    Tonal:  mm. 1–8 D: I – IV – I6 – V | I – ii6 – V7 – I  (PAC m. 8)
    Early:  Dorian on D, ambitus D–d; m. 14 cadence on D, cantizans in superius, tenorizans in tenor
    Jazz:   A section (mm. 1–8): Dmaj7 | Bm7 | Em7 A7 | Dmaj7 ... ii–V into D at m. 7
```

---

- **Name**: Annotated Analysis Copy
- **Description**: Write the analysis into a new copy of the score with encodings that survive a MuseScore round trip. Put Roman numerals or chord labels as a lyric line under the lowest staff, aligned to the chord onset. Put cadence labels and phrase labels as text directions above the top staff at the cadence or phrase start. Put form sections as rehearsal marks. Mark motive entries with a text direction naming the motive (a, a', b) on the entering part. Render the copy and check that every label is visible before delivery.
- **When**: Every analysis job, and whenever the user asks to see the skeleton of a composition or arrangement on the page.
- **Example**:
```
    Lowest staff, m. 8 beats 1–3 lyrics: "ii6" "V7" "I"
    Top staff, m. 8 beat 3 text: "PAC"
    Rehearsal mark at m. 17: "B (contrasting phrase)"
    Output: "The First Noel (analysis).musicxml" + PDF pages
```

---

- **Name**: Measure-Cited Commentary
- **Description**: Write the prose analysis as claims tied to displayed measure numbers, plus beat and part where they matter. Order the commentary from large to small: form and key plan first, then phrases and cadences, harmonic events of note, motivic work, and voice leading. Quote displayed measure numbers (including pickups as "m. 0" or "pickup"), not internal stream indices.
- **When**: Writing any analysis, style report, or change list.
- **Example**:
```
    "The refrain (mm. 17–24) restates the verse's opening motive a in augmentation (Vn, mm. 17–18)
    over a tonic pedal; its cadence in m. 24 is the first PAC in the piece, since the verse's
    cadences (mm. 4, 8) are both half cadences."
```

---

- **Name**: Reduce Then Elaborate
- **Description**: For transform, arrange, and complete jobs, extract the skeleton (harmony per beat or half bar, cadence points, phrase lengths, melody) from the source. For a brief, author it (key plan, phrase map, cadence plan, harmonic rhythm). Then elaborate the skeleton with figuration and voicing drawn from the target idiom, one phrase at a time. Keep a written idiom sheet for the job naming the figures being used, so later phrases stay consistent with earlier ones.
- **When**: Every composition and arrangement job, after the skeleton exists and the plan is approved.
- **Example**:
```
    Idiom sheet: Classical piano accompaniment (Mozart-era)
      - Left hand: Alberti bass in eighths (low–high–middle–high) for stable tonic and dominant spans;
        repeated eighth-note chords for rising tension; broken octaves only at climaxes.
      - Right hand: when the violin carries the tune, double it a sixth or third below at cadences, or rest.
      - Harmony (texture + idiom latitude only): approach cadences with ii6 or IV – I6/4 – V(7) – I;
        add an applied V7/V before half cadences; keep harmonic rhythm at one chord per bar except
        at cadences, where it doubles.
      - Cadential ornament: a scalar run or turn in the right hand across the bar before a PAC.
    Other idiom sheets follow the same shape (for example Bach chorale four-part, Renaissance
    four-voice imitation, swing-era piano comping).
```

---

- **Name**: Latitude Ladder With Plan
- **Description**: Present the rewrite as one of three latitude levels, recommend one, and attach a plan of at most eight lines drawn from the skeleton: which parts change, which measures, which idiom figures, and which harmonies (if any) change and why. The levels are **Texture only** (harmony and harmonic rhythm kept exactly; figuration recast), **Texture + idiom** (also idiomatic harmonic adjustments such as cadential 6/4s, applied dominants, and cadence formulas, keeping the tune and phrase plan), and **Full license** (also introductions, interludes, codas, rebalancing melody between parts, and reshaping phrases). For compose-from-brief, the authored skeleton itself is the plan.
- **When**: Every composition and arrangement job, after the skeleton and before writing any music.
- **Example**:
```
    Recommended: Texture + idiom.
    Changes: piano only (violin untouched), mm. 1–32.
      - Verse (mm. 1–16): Alberti LH, RH rests under the tune; ii6 – I6/4 – V7 – I at m. 8.
      - Refrain (mm. 17–32): repeated-chord eighths in RH, octave bass; V7/V before HC at m. 20.
      - Harmony changes: 3 (mm. 7, 15, 31 cadential approaches); all others kept.
    Output: "The First Noel (Mozartian).mscz" beside your original, plus PDF and MIDI.
```

---

- **Name**: Measure Splice With Preservation Diff
- **Description**: Write new material only into the measures and parts the approved plan names, replacing those measures' contents in the working copy. Before writing the output, compare every part and measure outside the plan against the source: same pitches, durations, offsets, ties, and markings. Any difference outside the plan is a defect to fix before delivery.
- **When**: Every job that writes music: composition, arrangement, repair, markings, and layout.
- **Example**:
```
    Plan scope: Piano RH+LH, mm. 1–32.
    Preservation diff: Violin mm. 0–32 identical (pitch, duration, offset, ties, dynamics, slurs) ✓
                       Piano m. 0 identical ✓
```

---

- **Name**: Two-Tier Checks
- **Description**: After every write, run notation checks and then, for composition and arrangement, style checks. **Notation checks (hard gate):**
  - each voice in each measure totals the time signature (pickups and complementary final measures excepted);
  - ties connect equal pitches;
  - accidentals and enharmonic spelling match the key and harmonic function;
  - no part has overlapping notes within a voice;
  - the file re-parses cleanly.

  Fix each failure and re-check until all pass. **Style checks (soft, reported):**
  - instrument ranges (written and sounding);
  - parallel and hidden perfect fifths and octaves in outer or exposed voices;
  - voice crossing and overlap;
  - unresolved leading tones and chordal sevenths;
  - spacing between upper voices;
  - repertoire-specific rules from the idiom sheet.

  List each style departure with measure, beat, and part, and leave the notes as written.
- **When**: After every write, before rendering.
- **Example**:
```
    Notation: 33 measures × 3 voices, all durations correct ✓; ties ✓; re-parse ✓
    Style report:
      - m. 7, beat 3 → m. 8, beat 1, Pno RH top voice / LH bass: parallel octaves (D–E)
      - m. 19, Pno LH: G1 below the comfortable Alberti register (still within the piano's range)
```

---

- **Name**: Transposing Instruments Inside Arrangements
- **Description**: Compose and check arrangements at concert pitch, then write each transposing instrument's part at written pitch with its transposition encoded, so notation apps display and play it correctly. Check ranges against the instrument's written range for playability and its sounding range for the ensemble balance.
- **When**: Any arrangement that includes clarinets, horns, trumpets, saxophones, English horn, guitar, double bass, piccolo, or other transposing instruments.
- **Example**:
```
    Clarinet in B♭: concert D major → written E major, sounding a major second below written.
    Horn in F: concert D major → written A major, sounding a perfect fifth below written.
    In music21: set the part's instrument (e.g. instrument.Clarinet()), build at concert pitch,
    then call toWrittenPitch() before export.
```

---

- **Name**: Descriptive New Version
- **Description**: Name each output after the source with a parenthetical naming the job, in the source's folder and format: `.mscz` when the source was `.mscz` and MuseScore is present, otherwise the source's MusicXML flavor. When the name already exists, append a counter instead of replacing the existing file.
- **When**: Writing any output score.
- **Example**:
```
    The First Noel.mscz → The First Noel (Mozartian).mscz
                          The First Noel (analysis).mscz
                          The First Noel (repaired).mscz
                          The First Noel (Mozartian) 2.mscz   ← name already taken
```

---

- **Name**: Render and Deliver
- **Description**: Render the output score to PDF, one PNG per page, and MIDI with MuseScore, then view the PNG pages to confirm the engraving and annotations look right before presenting them. Deliver a short chat summary with links to the score, PDF, MIDI, and PNGs, followed by the commentary, style report, or change list. Keep long reports in a Markdown file beside the outputs and link it.
- **When**: The final step of every job that writes a score, when a renderer is available.
- **Example**:
```
    mscore -o "The First Noel (Mozartian).pdf" "The First Noel (Mozartian).mscz"
    mscore -o "The First Noel (Mozartian).png" "The First Noel (Mozartian).mscz"   # writes -1.png, -2.png, ...
    mscore -o "The First Noel (Mozartian).mid" "The First Noel (Mozartian).mscz"
    mscore -o "The First Noel (Mozartian).mscz" "/tmp-workdir/out.musicxml"        # MusicXML → .mscz
```

---

## Anti-Patterns

- **Name**: Hand-Written MusicXML
- **Description**: Composing or editing by emitting `<note>`, `<measure>`, or `<attributes>` elements as literal text, or editing MusicXML with string replacement.
- **Why**: Duration, voice, backup/forward, and beam bookkeeping are exact. Hand-written XML drifts out of sync silently and yields files that open with wrong rhythms or don't open at all.
- **Instead**: Code Owns the Notation: build and edit music through music21 objects and export with the library's writer.

---

- **Name**: Raw XML in Context
- **Description**: Reading whole MusicXML files into the conversation to understand a score.
- **Why**: A short piano piece runs to thousands of lines of tags. The music gets lost and instructions are forgotten (see `context-flood` in `references/sharp_edges.md`).
- **Instead**: Compact Score Summary, expanding only the measures under discussion.

---

- **Name**: Silent Rewrite
- **Description**: Changing harmony, phrase structure, the melody, or untouched parts beyond the approved latitude, including "improvements" made in passing.
- **Why**: The user approved a specific plan for their own music. Unplanned changes make the result unpredictable and often unusable even when the notation is valid.
- **Instead**: Latitude Ladder With Plan, and propose any further change as a new plan.

---

- **Name**: Style Rule Autocorrect
- **Description**: Rewriting notes to remove parallels, crossings, or range issues without telling the user.
- **Why**: Style rules are conventions of a repertoire, and composers break them on purpose. Silent correction also changes music outside what the user approved.
- **Instead**: Two-Tier Checks: report style departures with locations and leave the music as written.

---

- **Name**: In-Place Overwrite
- **Description**: Saving results over the source file, or writing intermediate conversions beside it.
- **Why**: The primary inputs are the user's own arrangements, and a `.mscz` round trip through MusicXML loses MuseScore-specific layout and settings that can't be recovered.
- **Instead**: Descriptive New Version, with intermediates kept in a scratch or temp directory.

---

- **Name**: Analysis for a Tie Fix
- **Description**: Running harmonic or formal analysis before repair, markings, or layout jobs.
- **Why**: It spends time and context on judgments the job doesn't use.
- **Instead**: Locate the targets from the Compact Score Summary and fix them.

---

- **Name**: Uncited Analysis
- **Description**: Analytical prose that describes the music in general terms ("the harmony is mostly diatonic with some chromatic color") without measure references.
- **Why**: The user can't check it, and unverifiable claims hide misreadings of the score.
- **Instead**: Measure-Cited Commentary.

---

- **Name**: One Vocabulary for Every Repertoire
- **Description**: Applying Roman numerals to modal polyphony, or functional tonal labels to jazz chord-scale harmony, by default.
- **Why**: The labels misdescribe the music. A Renaissance cadence is a voice-pair event, not a V–I, and a jazz ii–V substitution isn't a "chromatic chord."
- **Instead**: Repertoire Skeleton Vocabulary.

---

- **Name**: Concert-Pitch Parts
- **Description**: Writing a transposing instrument's part at concert pitch with no transposition encoded, or transposing the notes without encoding the transposition.
- **Why**: Players read the wrong pitches, or notation apps play the part in the wrong key.
- **Instead**: Transposing Instruments Inside Arrangements.

---

- **Name**: Undelivered Renders
- **Description**: Presenting a score file without having rendered and looked at it when a renderer is available.
- **Why**: Valid MusicXML can still engrave badly: collisions, missing labels, absurd beaming. MusicXML can't be checked by eye.
- **Instead**: Render and Deliver.
