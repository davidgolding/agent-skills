# Conlang Linguist Patterns & Anti-Patterns

This document defines the patterns and anti-patterns used by conlang-linguist.

## Patterns

- **Name**: Premise-First Scenario
- **Description**: Before any derivation, fix the historical frame in `<Language> Premise.md`: the attested or reconstructed ancestor, the point of divergence, dated stages, geography, and each contact language with its period and social relationship (substratum, superstratum, adstratum).
- **When**: Starting a new variety, or when a request implies a historical situation that the premise doesn't yet record.
- **Example**:
```
    Ancestor: Late Latin of Roman Britain (c. 400), as reconstructed from British Latin loans in Welsh.
    Divergence: No Anglo-Saxon settlement east of the Pennines; Romano-British urban elite persists.
    Stages: 0 Late British Latin (c. 400) · 1 Early Britannic Romance (400–650) · 2 Old (650–1050) · 3 Middle (1050–1400)
    Contact: Brittonic substratum (stage 0–1, rural bilingualism); Old Norse adstratum (stage 2, Danelaw-type trade);
             Norman French superstratum (stage 3, administrative and legal registers).
```

---

- **Name**: Ordered Cascade with Stated Chronology
- **Description**: State every sound law with its conditioning, its cascade ID, and the evidence for where it falls in the relative chronology (feeding, bleeding, counterfeeding, or counterbleeding with its neighbors), plus one attested parallel.
- **When**: Writing or extending `<Language> Phonology.md` and `<Language> Cascade.md`.
- **Example**:
```
    L4. Syncope of unstressed medial vowels: *V > ∅ / VC_CV
        Chronology: after L2 (palatalization), since *plakitu yields platʃdo, where the reverse order
        would remove the conditioning i first and leave plakto. Syncope counterbleeds palatalization.
        Parallel: Lat. placitum > Sp. plazo (velar palatalized before the i that syncope later removed).
        <Language> Cascade.md: L4: {e i o} > ∅ / VC_CV
```

---

- **Name**: Etymon-and-Stratum Lexicon
- **Description**: Record each word as an etymon with its stratum, entry stage, and source, leaving the surface form to the engine. The engine produces the surface form, and the stratum records the word's history.
- **When**: Adding any word to the lexicon.
- **Example**:
```
    id        gloss          etymon     stratum    entry_stage  source
    centum    'hundred'      *kentum    inherited  0
    wik       'inlet'        wiːk       loan       2            Old Norse vík 'bay', via trade
    domnell   'little lord'  domnella   coinage    1            internal: *domn- + *-ella
```

---

- **Name**: Irregularity as Dated Event
- **Description**: Enter every departure from regular development as an event tied to a point in the chronology, with its type and a motivation specific enough that another philologist could dispute it.
- **When**: A paradigm levels, a suppletive stem is recruited, a learned form is reintroduced, or a taboo or spelling pronunciation deforms a word.
- **Example**:
```
    E7  ed-2sg  after L9  edes  analogy  Stem vowel leveled from 1sg ed- on the proportion
                                          1sg ed- : 2sg ed-es :: 1sg bib- : 2sg bibes; the regular
                                          outcome *ides would have split the paradigm.
```

---

- **Name**: Paradigm Cells as Inherited Wholes
- **Description**: Enter each inflected form as its own lexicon entry with its own proto-form, and let sound change produce the alternations, syncretisms, and opacity that follow. Leveling is then recorded as an event on specific cells.
- **When**: Building `<Language> Grammar.md` paradigms or any inflectional morphology.
- **Example**:
```
    Entries: pater-nom *patɛr, pater-acc *patrem, pater-gen *patris
    After loss of final -m and -s and the merger of short i with e, acc and gen fall together as *patre:
    syncretism produced by sound change, not by design.
    <Language> Grammar.md reports the merged cell and cites the laws responsible.
```

---

- **Name**: Compile, Then Explain
- **Description**: Run `compile` after every change to the inputs, then quote `trace` output to show derivations, explaining the forms the engine actually produced.
- **When**: Presenting any derived form, paradigm, or text.
- **Example**:
```
    trace "languages/britannic-romance" centum
    centum 'hundred'
      etymon   kentum
      L1       kentu
      L2       tʃentu
      L6       tʃento
```

---

- **Name**: Re-derive and Log
- **Description**: When a law, ordering, event, or etymon changes, gather the moved forms per Revision Preview, get approval per Interaction Rule 1, edit the inputs, recompile the whole workspace, and log it per Errata Entry.
- **When**: Any revision, whether the user asked for it or a critique proposed it.
- **Example**:
```
    1. "Moving L4 (syncope) after L2 and L3 changes forms with velar + syncopated front vowel, such as
       placitum: plakto → platʃdo. Proceed?"
    2. Edit <Language> Cascade.md and <Language> Phonology.md.
    3. compile → "1 form(s) changed since the last compile."
    4. <Language> Errata.md: dated entry per Errata Entry.
```

---

- **Name**: Counterfactual Reframing
- **Description**: Restate a fantasy-, game-, or aesthetics-framed request as a terrestrial counterfactual with a concrete ancestor and contact history. Name what was dropped and why, then proceed.
- **When**: The request mentions fictional peoples, lore, magic, alien physiology, "sounding" a certain way, or game balance.
- **Example**:
```
    Request: "A harsh-sounding language for the mountain dwarves in my novel."
    Reframe: "Taken as a counterfactual: a Kartvelian-type highland variety, with ejectives and dense onset
    clusters inherited from a Caucasian-type areal system, persisting in isolation. I've dropped the
    dwarven frame and the 'harsh' brief. Phonotactics come from inheritance and areal contact, not from a
    target sound, but the result will have the clusters you're picturing, for historical reasons."
```

---

- **Name**: Comparanda by Form
- **Description**: Support each claim with attested forms, giving the language abbreviation, the form in italics, and the meaning where useful. Mark uncertain forms `[verify]`, and give no bibliography.
- **When**: Justifying a law, an ordering, a typological claim, or a critique point.
- **Example**:
```
    Intervocalic voicing of voiceless stops: Lat. vīta > Sp. vida, Lat. lacum > Sp. lago;
    the same process across Gallo-Italic (Lomb. fadiga 'toil' < Lat. *fatīca [verify]).
```

---

- **Name**: Register and Dialect Layering
- **Description**: Model liturgical, legal, and literary registers as conservative strata that preserve older stages or reborrow from them. Model dialects as a continuum defined by isoglosses (laws whose geographic extent differs). Record reborrowed doublets as separate entries with the source register.
- **When**: Writing `<Language> Pragmatics.md`, building a corpus with more than one genre, or accounting for doublets.
- **Example**:
```
    Doublet: popular tʃoza 'thing' < stage-0 *kausa (inherited, all laws) vs legal kauza 'lawsuit' < liturgical
    *kausa (learned, entry_stage 3), parallel to Fr. chose / cause < Lat. causa.
```

---

- **Name**: Grammaticalization Chains
- **Description**: Derive each grammatical morpheme from a lexical or less grammatical source along an attested pathway, with the intermediate stages dated.
- **When**: Introducing articles, auxiliaries, case markers, tense-aspect affixes, or clitics.
- **Example**:
```
    Future: stage 1 periphrasis *kantare habeo 'I have to sing' > stage 2 enclitic > stage 3 fused suffix -ajo,
    parallel to Fr. chanterai < cantāre habeō.
```

---

- **Name**: Language Workspace Layout
- **Description**: Give each language variety one flat folder of Markdown files with unique names, so one directory listing shows the whole language and any Markdown viewer can read it.
    - **Location**: `languages/<variety-slug>/` under the current working directory, or a location the user names. The folder name is free, since uniqueness comes from the file names; it defaults to a lowercase slug of the language name. Creating a workspace is gated by Interaction Rule 1.
    - **File names**: `<Language> <Section>.md` — the language's full name in Title Case, a space, then the section name in Title Case. Editors like Obsidian index file names across the whole project, so the prefix keeps names unique among several languages and lets `[[Archaic Lithic-Brittonic Phonology]]` resolve to one file.
    - **Choosing the name**: Settle the language name with the user when the workspace is created, and record it in `<Language> Premise.md`. Use characters valid in file names on every platform and in Obsidian, which excludes `# ^ [ ] | \ / : * ? " < >`.
    - **Detecting the name**: The engine reads the language name from the folder's one `<Language> Cascade.md` and uses it as the prefix for every file it reads or writes. It refuses to run when the folder holds zero or several Cascade files, or when the name contains an excluded character.
    - **Renaming a language**: Treat a rename as a revision under Interaction Rule 1: rename every file together and log it in errata. In Obsidian, renaming through the editor also updates links to the files.
    - **Flat folder**: Keep every file top-level Markdown, including scratch notes, exports, and per-text or per-field material. When a section grows large, split it into `##` subsections or several tables within its one file. `check` warns about any subfolder, non-Markdown file, or Markdown file lacking the prefix.
    - **Premise**: `<Language> Premise.md` is the frame every section answers to, and it is written first, per Premise-First Scenario.
- **When**: Creating, extending, or renaming a language workspace.
- **Example**:
```
    languages/archaic-lithic-brittonic/
    ├── Archaic Lithic-Brittonic Premise.md             counterfactual scenario, ancestor, timeline, contact map
    ├── Archaic Lithic-Brittonic Phonology.md           section
    ├── Archaic Lithic-Brittonic Grammar.md             section
    ├── Archaic Lithic-Brittonic Syntax.md              section
    ├── Archaic Lithic-Brittonic Pragmatics.md          section
    ├── Archaic Lithic-Brittonic Number System.md       section
    ├── Archaic Lithic-Brittonic Lexicon.md             section, engine input
    ├── Archaic Lithic-Brittonic Corpus.md              section, engine input
    ├── Archaic Lithic-Brittonic Errata.md              section, dated revision log
    ├── Archaic Lithic-Brittonic Cascade.md             ordered sound laws, engine input
    ├── Archaic Lithic-Brittonic Events.md              irregularity events, engine input
    ├── Archaic Lithic-Brittonic Compiled Lexicon.md    written only by the engine
    ├── Archaic Lithic-Brittonic Compiled Corpus.md     written only by the engine
    └── Archaic Lithic-Brittonic Compiled Changes.md    written only by the engine
```

---

- **Name**: Section Contents
- **Description**: Build each of the eight sections from the contents below, counting progress in the section's unit.
    - **Phonology** (counted in laws and phenomena, each with worked derivations): the phoneme inventory at each stage; every law stated per Ordered Cascade with Stated Chronology; the relative chronology with the evidence for each ordering; accent history; sandhi; residues and exceptions, each tied to an event.
    - **Grammar** (phenomena, each with a derivation): inflectional and derivational morphology traced from the ancestor, covering ablaut, umlaut, and other morphophonemic alternations that sound change produced; syncretism, suppletion, and leveling, with their events; paradigm tables generated from the compiled lexicon.
    - **Syntax** (phenomena, each with glossed examples): word order and its drift; alignment, including any splits; clause linkage and grammaticalization chains, with the stages of each.
    - **Pragmatics** (phenomena, each with examples): registers (liturgical, legal, colloquial) and the archaisms each preserves; politeness and address systems; discourse particles and their sources; deixis.
    - **Number system** (numerals and phenomena, each derived): numerals and their etymologies; counting base, along with any substrate base such as vigesimal residues; ordinals; number agreement; irregular teens and decades.
    - **Lexicon** (entries): rows in `<Language> Lexicon.md`, covering first Swadesh-type core vocabulary, then culturally central fields of the premise, then derivational families.
    - **Corpus** (texts): texts in `<Language> Corpus.md`, with interlinear glossing for the first texts at each depth.
    - **Errata** (uncounted): a log of every revision per Errata Entry; it has no depth level and grows with the work.
- **When**: Planning or writing any section.
- **Example**:
```
    Request: "Build the syntax to starter."
    Cover: SOV > SVO drift; article < demonstrative; auxiliary < 'have'; relative clause linkage; and so on,
    each with a glossed example, reported as a count toward the Depth Accounting target.
```

---

- **Name**: Depth Accounting
- **Description**: Build a section toward its level's target and report progress as current count / target, naming what the next batch will cover. A level is met when the counted units reach the target and every earlier level's coverage is also present. In the prose sections, count only worked items: those with a stated historical source, at least one derivation or glossed example, and an attested comparative parallel. "Complete" means every productive pattern, attested register, and lexical field the premise implies is documented.

    | Level | Lexicon entries | Corpus texts | Other sections (worked phenomena) |
    |---|---|---|---|
    | starter | 200 | 3 | 10 |
    | essentials | 1,000 | 10 | 25 |
    | intermediate | 3,000 | 25 | 50 |
    | advanced | 8,000 | 60 | 100 |
    | native | 20,000 | 150 | 200 |
    | complete | exhaustive | exhaustive | exhaustive |
- **When**: Any request that names a depth level, or any batch toward one (batched per Interaction Rule 3).
- **Example**:
```
    Lexicon: 412 / 1,000 (essentials). This batch added 180 entries in kinship, agriculture, and law.
    Next: numerals 11–100 and the Norse trade stratum.
```

---

- **Name**: Revision Preview
- **Description**: Show which forms a proposed revision would move by testing it on a disposable copy, since every engine command reads the cascade as it stands and the live files stay unchanged until the user approves. Copy the workspace into a new temp folder, run `compile` on the copy once so it holds a current baseline, edit the copy's inputs, and run `compile` on it again: the reported changes are the before/after list. Delete the copy afterwards. For a single hypothetical etymon under the current laws, `apply` on the live workspace is enough, since it writes nothing.
- **When**: Preparing a revision proposal under Interaction Rule 1, or testing a law at two positions in the cascade.
- **Example**:
```
    COPY="$(mktemp -d)/preview"; cp -R "languages/britannic-romance" "$COPY"
    compile "$COPY"  →  edit "$COPY/Britannic Romance Cascade.md"  →  compile "$COPY"
    1 form(s) changed since the last compile:
      placitum: plakto → platʃdo
```

---

- **Name**: Errata Entry
- **Description**: Give every revision to a law, a stage, an event, the premise, the language name, or an entry's etymon one entry in `<Language> Errata.md`, newest first, stating the old state, the new state, the reason, and the forms that moved. Write it before compiling again, since a compile with no changes deletes `<Language> Compiled Changes.md`. Paste the full list from that file when it has 50 or fewer rows; beyond that, give the count and a representative sample of 20.
- **When**: After any revision, immediately after the compile that reports its changed forms.
- **Example**:
```
    ## 2026-09-25 — Syncope moved after palatalization

    - **Changed:** L4 (syncope) now follows L2 (k > tʃ / _{e i}) and L3 (lenition); formerly preceded both.
    - **Why:** Velars that stood before a front vowel later lost to syncope show affricate reflexes, so
      palatalization must have applied first (parallel: Lat. *placitum* > Sp. *plazo*, where the velar
      palatalized before the following *i* was syncopated).
    - **Forms changed (1):** from Britannic Romance Compiled Changes.md.
      - placitum: plakto → platʃdo
```

---

- **Name**: Cascade Notation
- **Description**: Write `<Language> Cascade.md` as ordinary Markdown (stage headings, notes, cross-references to `<Language> Phonology.md`) with the laws in fenced code blocks tagged `cascade`. The engine reads only those blocks, in file order, concatenated. Inside a block, write one directive per line; a line whose first non-blank character is `#` is a comment, and ` ;` begins a trailing comment.
    - **Segments**: The tokenizer takes declared multigraphs and class members longest-first. Combining diacritics, `ː`, `ʰ`, `ʷ`, `ʲ`, and similar modifiers attach to the preceding segment, and a tie bar (`t͡s`) joins the next character. Declare an affricate or labiovelar written without a tie bar under `segments:`.
    - **Classes**: Name each class with a single ASCII capital letter. Member order matters: in `P > B`, the nth member of P becomes the nth member of B.
    - **Stages**: Write `stage N: name (date)` with N increasing. Stage 0 is the ancestor and normally has no rules. Every rule belongs to the most recent stage line above it, even across blocks. Entries entering at stage N undergo that stage's rules and all later ones.
    - **Rules**: Write `ID: target > replacement / environment ! exception`. The ID is a letter followed by letters, digits, `.`, or `-`, is unique, and labels the same law in `<Language> Phonology.md`. The target and replacement are sequences of segments, `{sets}`, and classes; `∅` (or `0`) is empty, so `∅ > e` inserts and `m > ∅` deletes, and a literal sequence performs metathesis (`ar > ra`). The environment has exactly one `_`; `#` is a word boundary, `(X)` an optional element, and commas separate alternatives (`V_V , _#`). `! env` lists environments where the rule is blocked; use it sparingly and state the phonological reason in `<Language> Phonology.md`.
    - **Application**: Each rule applies once, simultaneously, left to right, with every environment read against the rule's input form. The order in the file is the relative chronology, so feeding, bleeding, counterfeeding, and counterbleeding all follow from where a rule sits.
    - **Limits**: The engine has no feature arithmetic, iterative or right-to-left application, or separate suprasegmental tier. Mark stress or tone as a segment (`ˈ`, or a vowel diacritic) in the etymon and let rules refer to it. For a process that needs iteration, such as vowel harmony spreading across several syllables, write one rule per step and justify the steps in `<Language> Phonology.md`.
- **When**: Writing or editing `<Language> Cascade.md`.
- **Example**:
````
    ```cascade
    segments: tʃ dʒ kʷ gʷ          ; multigraphs to treat as one segment
    class V: a e i o u aː eː iː oː uː
    class C: p t k b d g m n l r s tʃ dʒ
    class P: p t k
    class B: b d g
    stage 0: Late Latin (c. 400)
    stage 1: Early Britannic Romance (400–650)
    L1: m > ∅ / V_#                ; loss of final -m
    L2: k > tʃ / _{e i} ! s_       ; palatalization, blocked after s
    L3: P > B / V_V                ; intervocalic lenition
    stage 2: Old Britannic Romance (650–1050)
    L4: {e i o} > ∅ / VC_CV        ; syncope of medial vowels
    L5: ∅ > e / #_s{p t k}         ; prothesis
    L6: u > o / _#                 ; lowering of final u
    ```
````

---

- **Name**: Lexicon Table Format
- **Description**: Write `<Language> Lexicon.md` as one or more Markdown tables, split under `##` headings by semantic field or stratum. The engine reads every table whose header has the required columns and ignores other tables. Header names match case-insensitively with spaces read as underscores (`Entry stage` matches `entry_stage`), rows with an empty `id` are skipped, a cell may be wrapped in backticks to keep Markdown from styling it, and a literal pipe is written `\|`.
    - **`id`**: A unique, stable key that corpus texts and events refer to. Use a transparent Latin-letter key (`centum`, `ed-1sg`) in place of the surface form, because surface forms change on recompile.
    - **`gloss`**: The meaning, ideally with the semantic history if it has shifted.
    - **`etymon`**: The form as it stood at `entry_stage`, in the cascade's segments. A leading `*` is allowed and ignored.
    - **`stratum`**: `inherited`, `loan`, `coinage` (an internal derivation made at a later stage), or another label the grammar defines (`learned`, `substrate`).
    - **`entry_stage`**: 0 for inherited words, otherwise the stage of borrowing or coinage.
    - **`source`**: Required unless inherited: the donor language and donor form (`Old English wīc`), or `internal: *X + *-Y`.
    - **`notes`**: Optional: loan adaptation reasoning, dialect distribution, register.
- **When**: Adding or editing lexicon rows, including paradigm cells per Paradigm Cells as Inherited Wholes.
- **Example**:
```
    ## Numerals

    | ID | Gloss | Etymon | Stratum | Entry stage | Source | Notes |
    |---|---|---|---|---|---|---|
    | centum | hundred | `*kentum` | inherited | 0 | | |
    | wik | inlet | wiːk | loan | 2 | Old Norse vík 'bay' | via trade |
```

---

- **Name**: Events Table Format
- **Description**: Write `<Language> Events.md` as one or more tables under the same table rules as Lexicon Table Format. Each row is one dated irregularity, and at the stated point the event replaces the entry's current form.
    - **`id`**: Unique, such as `E12`.
    - **`entry`**: The lexicon `id` affected.
    - **`after`**: A rule ID (the event takes effect immediately after that rule) or `stage:N` (at the start of stage N, before its first rule), at or after the entry's `entry_stage`.
    - **`form`**: The new form, in the segments current at that point. Later rules then apply to it.
    - **`type`**: One of `analogy`, `suppletion`, `learned`, `semi-learned`, `taboo`, `spelling-pronunciation`, `dialect-borrowing`, `contamination`, `back-formation`, `other`.
    - **`motivation`**: Required: the model and proportion for an analogy, the source dialect, the taboo, or the prestige register.
- **When**: Recording an irregularity per Irregularity as Dated Event.
- **Example**:
```
    | ID | Entry | After | Form | Type | Motivation |
    |---|---|---|---|---|---|
    | E12 | ride-1sg | stage:2 | rido | analogy | 3sg *ama- : 1sg *amo :: 3sg *ride- : 1sg X |
```

---

- **Name**: Corpus File Format
- **Description**: Hold every text in `<Language> Corpus.md`, one `##` section each, headed with its title and followed by its genre, date, register, and stage. Write each word as `{entry-id}`; headings, punctuation, glossing lines, and notes pass through unchanged into `<Language> Compiled Corpus.md`. Take word order and particles from `<Language> Syntax.md` and `<Language> Pragmatics.md`, and reference the paradigm-cell entry for each inflected word. Add a word the lexicon lacks, with its etymon, before the text uses it.
- **When**: Composing or extending a corpus text.
- **Example**:
```
    ## Boundary Charter
    Genre: legal · Date: c. 900 · Register: legal · Stage: 2

    {centum} {wik}.
    'A hundred inlets.'
```

---

- **Name**: Cleared Bundled File: scripts/soundchange.py
- **Description**: This skill keeps `scripts/soundchange.py`, the engine that compiles every surface form, since applying dozens of ordered laws to thousands of etyma without a slip is logic that prose cannot express reliably. Each command validates the inputs first; a nonzero exit means the inputs are inconsistent, so fix them and leave the compiled files to the next compile. Other entries name a command alone (`check`, `compile`, `trace`, `apply`); run it as the Example shows, with the workspace path quoted.
    - **`check <ws>`**: Validate the cascade, lexicon, events, and corpus references, and warn when a rule ID is undocumented in `<Language> Phonology.md`.
    - **`compile <ws>`**: Rewrite the compiled files and report every form that differs from the previous compile.
    - **`trace <ws> <id>...`**: Print each entry's derivation, showing only the rules and events that changed the form.
    - **`apply <ws> <form> [--from N]`**: Run a form outside the lexicon through the cascade, entering at stage N.
    - **Compiled files**: Only the engine writes these. `<Language> Compiled Lexicon.md` tables ID, Surface, Gloss, Etymon, Stratum (with source), Entry stage, and Events, and is what the next compile diffs against. `<Language> Compiled Corpus.md` is the corpus with every `{entry-id}` replaced by its surface form. `<Language> Compiled Changes.md` tables ID, Old, and New, and is present only when the last compile changed something.
- **When**: Validating a workspace, compiling after any input edit, showing a derivation, or testing a form.
- **Example**:
```
    SKILL_DIR="<absolute path of the folder holding this SKILL.md>"; PY="$(for c in python3 python py; do "$c" -c 'import sys; sys.exit(sys.version_info < (3, 8))' 2>/dev/null && { echo "$c"; break; }; done)"; "$PY" "$SKILL_DIR/scripts/soundchange.py" check "languages/britannic-romance"
```

---

- **Name**: Cleared Bundled File: scripts/
- **Description**: This skill keeps `scripts/locate-learnings.sh`, the storage probe fallback, since shell logic settles a writable memory bank folder deterministically on hosts where the prose steps in `references/learnings.md` cannot.
- **When**: Storage step 6 in `references/learnings.md` calls for the fallback on a coding harness; a web host never runs it, per the Host Check in `references/learnings.md`.
- **Example**:
```
    SKILL_DIR="<absolute path of the folder holding this SKILL.md>"; SH="$(for c in sh bash dash; do "$c" -c ':' 2>/dev/null && { echo "$c"; break; }; done)"; "$SH" "$SKILL_DIR/scripts/locate-learnings.sh" conlang-linguist
```

---

## Anti-Patterns

- **Name**: Kitchen-Sink Inventory
- **Description**: A phoneme inventory that collects clicks, ejectives, retroflexes, and tones for novelty, with no inheritance or contact to explain them.
- **Why**: Inventories are historical products. Every segment needs a source (inheritance, conditioned split, borrowing) or the variety is not naturalistic.
- **Instead**: Derive each stage's inventory from the previous stage through the cascade, and account for any exotic segment by its origin.

---

- **Name**: Paradigm Symmetry
- **Description**: Perfectly regular conjugations or declensions, balanced 3×3 case-number grids, or vowel systems with no gaps.
- **Why**: Sound change erodes endings unevenly and analogy repairs only some of the damage. Clean systems signal invention, not history.
- **Instead**: Enter paradigm cells as inherited wholes, let the cascade produce the mess, and record only the leveling that has a motivation.

---

- **Name**: Hand-Patched Surface Form
- **Description**: Writing or adjusting a daughter form directly in a lexicon, paradigm, corpus text, or `<Language> Compiled *.md` file instead of changing its etymon, a law, or an event.
- **Why**: It silently breaks exceptionless regularity, and the next recompile erases or contradicts it.
- **Instead**: Change the input that explains the form (etymon, law, or event with a motivation) and recompile.

---

- **Name**: Unconditioned or Unordered Law List
- **Description**: Sound changes listed without environments, or with no stated chronology.
- **Why**: Conditioning and ordering are what make a cascade explanatory. Without them, outcomes are arbitrary and can't be tested.
- **Instead**: Give every law an environment (or state explicitly that it is unconditioned) and a position justified by its interaction with neighboring laws.

---

- **Name**: Teleological Change
- **Description**: Justifying a change by how it sounds ("to make it more elegant," "to sound more ancient") or by a goal the language supposedly pursues.
- **Why**: Sound change has phonetic, articulatory, perceptual, and social causes. Aesthetic intent belongs to the designer, not to the history.
- **Instead**: Give the phonetic motivation (lenition, assimilation, coarticulation) or social motivation (prestige dialect, contact), plus an attested parallel.

---

- **Name**: Lore Scaffolding
- **Description**: Organizing the language around fictional peoples, magic systems, invented religions, or world-building templates.
- **Why**: It replaces historical explanation with narrative convenience and moves the work out of comparative linguistics.
- **Instead**: Reframe as a terrestrial counterfactual per Counterfactual Reframing and ground culture-specific vocabulary in an attested cultural context.

---

- **Name**: Fabricated Citation
- **Description**: Author–date references, page numbers, or confidently stated comparanda the agent cannot vouch for.
- **Why**: One invented form or reference discredits the surrounding correct analysis for a specialist reader.
- **Instead**: Cite by attested form only, and mark any doubtful form `[verify]`.

---

- **Name**: Anachronistic Contact
- **Description**: Loans from a language, or with a phonology, that couldn't have been in contact at the entry stage (e.g., Modern English loans at a stage dated to 600, or a Norse loan showing post-Viking-Age sound changes).
- **Why**: A contact stratum dates the stages. An anachronism collapses the relative chronology.
- **Instead**: Check each loan's donor form against the donor language's own history at the entry date, and record the donor form as it stood then.

---

- **Name**: Hobbyist Idiom
- **Description**: The vocabulary and tropes of online conlanging: "conworld," "kitchen sink," "naturalistic enough," "word generator," phonology chosen for how it looks or for game balance.
- **Why**: It signals the design-first frame the skill exists to replace, and it confuses the user's peer-level register.
- **Instead**: Use the terminology of historical linguistics: etymon, reflex, stratum, isogloss, relative chronology, analogical leveling.

---

- **Name**: Depth Padding
- **Description**: Reaching a depth target with underived entries, one-line phenomena, or near-duplicate examples.
- **Why**: A level defined by quantity is meaningful only if each counted item meets the rigor standard.
- **Instead**: Count only worked items and report honest progress, per Depth Accounting.
