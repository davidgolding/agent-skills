# Validations

This document defines the validations used by skill-creator.

---

## Skill SKILL.md Template Violation

- **Id**: skill-structure-skill-md
- **Severity**: error
- **Type**: regex
- **Pattern**:
    - (?s)^(?!.*---\r?\nname:\s*\S+).*$
    - (?s)^(?!.*description:\s*\S+).*$
    - (?s)^(?!.*^#\s+[A-Za-z\s\-]+).*$
    - (?s)^(?!.*##\s+Mandate\b.*##\s+Principles\b.*##\s+Reference\s+System\s+Usage\b).*$
    - (?s)^(?!.*ground\s+your\s+responses?\s+in\s+the\s+provided\s+reference\s+files).*$
    - (?s)^(?!.*\*\*Learnings\s+First\*\*).*$
- **Message**: SKILL.md lacks the template layout: name and description frontmatter, a level-1 title, the level-2 headings Mandate, Principles, and Reference System Usage in that order, and the Learnings First principle.
- **Fix Action**: Restructure SKILL.md per the Standardized Skill Structure pattern, including the verbatim grounding block and one bullet per reference file.
- **Applies To**:
    - SKILL.md

---

## Reference System Mapping Missing

- **Id**: skill-reference-system-missing
- **Severity**: error
- **Type**: regex
- **Pattern**:
    - (?s)^(?!.*references/patterns\.md).*$
    - (?s)^(?!.*references/sharp-edges\.md).*$
    - (?s)^(?!.*references/validations\.md).*$
    - (?s)^(?!.*references/learnings\.md).*$
- **Message**: SKILL.md omits a Reference System Usage link to one of the four core reference files.
- **Fix Action**: Add the missing bullet from the verbatim Reference System Usage block (For Learning first), plus the For Interacting bullet when the skill has `references/interactions.md`.
- **Applies To**:
    - SKILL.md

---

## Reference File Set

- **Id**: skill-reference-file-set
- **Severity**: error
- **Type**: schema
- **Pattern**: A skill folder holding any file other than `SKILL.md`, `references/learnings.md`, `references/patterns.md`, `references/sharp-edges.md`, `references/validations.md`, `references/interactions.md`, and `scripts/locate-learnings.sh`, with no `Cleared Bundled File: <path>` pattern for it in the skill's `references/patterns.md`; or a missing core reference file (`learnings.md`, `patterns.md`, `sharp-edges.md`, `validations.md`) or a missing `scripts/locate-learnings.sh`.
- **Message**: Skills hold SKILL.md, the five standard reference files, and the storage probe script; anything further needs the user's recorded clearance.
- **Fix Action**: Fold the extra content into its owning reference file, or obtain and record clearance per the Gated Bundled Files pattern; supply a missing learnings file or probe script by the Learning retrofit (Phase 00, Direct).
- **Applies To**:
    - *

---

## Learnings Template Match

- **Id**: skill-learnings-template-match
- **Severity**: error
- **Type**: schema
- **Pattern**: A skill's `references/learnings.md` that differs from skill-creator's `templates/learnings-template.md` once `[NAME]` is replaced by the skill's Title Case name and `[SHORT_NAME]` by its folder name; or a `scripts/locate-learnings.sh` that differs from skill-creator's `scripts/locate-learnings.sh`.
- **Message**: Every skill's learnings procedure and probe script match skill-creator's copies, so memory banks stay readable across skills and one fix reaches them all.
- **Fix Action**: Regenerate the file from skill-creator's copy, filling only the two name slots, and move any skill-specific lesson into the memory bank or the reference file it amends.
- **Applies To**:
    - references/learnings.md
    - scripts/locate-learnings.sh

---

## Memory Bank Layout

- **Id**: learnings-memory-bank-layout
- **Severity**: error
- **Type**: schema
- **Pattern**: A `memory-bank.md`, or a web host's learnings Doc, whose first heading is other than `# <Skill Name> Learnings`; an entry missing Id, Target, Kind, Observation, Evidence, Proposed Change, Status, Recurrences, First Seen, or Last Seen; a Target naming a component other than mandate, principle, pattern, anti-pattern, sharp edge, validation, or interaction; a Kind outside {new, amend, retire}; a Status outside {candidate, confirmed, stale}; two entries sharing an Id.
- **Message**: The memory bank departs from the Memory Bank Format in `references/learnings.md`.
- **Fix Action**: Restore the missing key or allowed value from the Memory Bank Format, and merge entries that share an Id per Capture step 4.
- **Applies To**:
    - memory-bank.md

---

## Cross-Skill Reference

- **Id**: skill-cross-skill-reference
- **Severity**: error
- **Type**: semantic
- **Pattern**: Text in a generated or edited skill that names another skill, or skill-creator's templates, scripts, or rules, or cites a path outside the skill's own folder, with no user-stated dependency recorded in the requirements or the Direct request; skill-creator's own files are exempt when they cite skill-creator's own folder.
- **Message**: The skill depends on another skill's files or provenance, so it no longer installs and runs alone.
- **Fix Action**: Restate the reference as the skill's own behavior per the Self-Contained Skill pattern, or confirm the dependency with the user and record it.
- **Applies To**:
    - SKILL.md
    - references/*.md
    - scripts/*

---

## Kebab-Case File Names

- **Id**: skill-kebab-case-file-names
- **Severity**: error
- **Type**: schema
- **Pattern**: A file or folder name inside the skill, other than `SKILL.md`, that fails `^[a-z0-9]+(-[a-z0-9]+)*(\.[a-z0-9]+)*$` — uppercase letters, underscores, spaces, or doubled or edge hyphens.
- **Message**: File and folder names use lowercase letters, digits, and single hyphens, matching the specification's style for skill names, so paths stay portable and predictable.
- **Fix Action**: Rename the file or folder in kebab-case (`sharp_edges.md` becomes `sharp-edges.md`) and update every path that cites it.
- **Applies To**:
    - *

---

## Skill Name Specification

- **Id**: skill-name-spec
- **Severity**: error
- **Type**: schema
- **Pattern**: A frontmatter `name` outside 1–64 characters, containing anything other than `a-z`, `0-9`, and `-`, starting or ending with `-`, containing `--`, or differing from the skill's folder name.
- **Message**: The Agent Skills specification constrains `name` this way, and a mismatch keeps the skill from loading.
- **Fix Action**: Rewrite `name` in kebab-case and rename the folder to match.
- **Applies To**:
    - SKILL.md

---

## Skill patterns.md Template Violation

- **Id**: skill-structure-patterns
- **Severity**: error
- **Type**: regex
- **Pattern**:
    - (?s)^(?!.*#\s+[A-Za-z\s\-]+\s+Patterns\s+&\s+Anti-Patterns).*$
    - (?s)^(?!.*This\s+document\s+defines\s+the\s+patterns\s+and\s+anti-patterns\s+used\s+by).*$
    - (?s)^(?!.*##\s+Patterns\b).*$
    - (?s)^(?!.*##\s+Anti-Patterns\b).*$
    - (?s)##\s+Patterns\b(?:(?!##\s+Anti-Patterns).)*\bName\b(?!.*\bDescription\b)(?!.*\bWhen\b)(?!.*\bExample\b).*$
    - (?s)##\s+Anti-Patterns\b.*\bName\b(?!.*\bDescription\b)(?!.*\bWhy\b)(?!.*\bInstead\b).*$
- **Message**: patterns.md lacks the template layout or a required key (Name, Description, When, Example for patterns; Name, Description, Why, Instead for anti-patterns).
- **Fix Action**: Restructure patterns.md from `templates/patterns-template.md`.
- **Applies To**:
    - *patterns.md

---

## Skill sharp-edges.md Template Violation

- **Id**: skill-structure-sharp-edges
- **Severity**: error
- **Type**: regex
- **Pattern**:
    - (?s)^(?!.*#\s+Sharp\s+Edges).*$
    - (?s)##\s+[A-Za-z\s\-]+\b(?:(?!##).)*\bId\b(?!.*\bSummary\b)(?!.*\bSeverity\b)(?!.*\bSituation\b)(?!.*\bWhy\b)(?!.*\bSolution\b)(?!.*\bSymptoms\b)(?!.*\bDetection\s+Pattern\b).*$
- **Message**: sharp-edges.md lacks the template layout or a required key (Id, Summary, Severity, Situation, Why, Solution, Symptoms, Detection Pattern).
- **Fix Action**: Restructure sharp-edges.md from `templates/sharp-edges-template.md`.
- **Applies To**:
    - *sharp-edges.md

---

## Sharp Edge Detection Pattern Format

- **Id**: skill-sharp-edge-detection-format
- **Severity**: error
- **Type**: regex
- **Pattern**:
    - (?i)-\s*\*\*Detection\s+Pattern\*\*:\s*`?[a-zA-Z0-9_\-]+`?\s*$
- **Message**: A Detection Pattern is a shorthand identifier in place of a description of what to detect.
- **Fix Action**: Describe the detectable behavior in natural language (e.g., "Registry entries spanning one page or less that end mid-sentence.").
- **Applies To**:
    - *sharp-edges.md

---

## Skill validations.md Template Violation

- **Id**: skill-structure-validations
- **Severity**: error
- **Type**: regex
- **Pattern**:
    - (?s)^(?!.*#\s+Validations).*$
    - (?s)##\s+[A-Za-z\s\-]+\b(?:(?!##).)*\bId\b(?!.*\bSeverity\b)(?!.*\bType\b)(?!.*\bPattern\b)(?!.*\bMessage\b)(?!.*\bFix\s+Action\b)(?!.*\bApplies\s+To\b).*$
- **Message**: validations.md lacks the template layout or a required key (Id, Severity, Type, Pattern, Message, Fix Action, Applies To).
- **Fix Action**: Restructure validations.md from `templates/validations-template.md`.
- **Applies To**:
    - *validations.md

---

## Skill interactions.md Template Violation

- **Id**: skill-structure-interactions
- **Severity**: error
- **Type**: schema
- **Pattern**: interactions.md missing `## Interaction Rules`, `## Execution Flow`, or `## Handoff`; a phase heading whose number is other than two digits (`### Phase 03: Name`); a phase block missing Objective, Agent Action, Human Gate/Intervention, Proceed When, or Pause When; a Handoff missing The Completion State or Exception/Fallback Handoff.
- **Message**: interactions.md departs from `templates/interactions-template.md`.
- **Fix Action**: Add the missing section, field, or two-digit phase number per the template.
- **Applies To**:
    - *interactions.md

---

## Reference Field Values Out of Range

- **Id**: skill-reference-field-enums
- **Severity**: error
- **Type**: schema
- **Pattern**: A validations.md entry with Severity outside {error, warning} or Type outside {regex, schema, semantic, syntax}; a sharp-edges.md entry with Severity outside {critical, high, medium, low}.
- **Message**: A Severity or Type value falls outside its allowed set.
- **Fix Action**: Replace it with the closest allowed value (a judgment rule becomes `semantic`; a structural check becomes `schema`).
- **Applies To**:
    - *validations.md
    - *sharp-edges.md

---

## Interactions File Missing for Interactive Skill

- **Id**: skill-interactions-conditional
- **Severity**: warning
- **Type**: semantic
- **Pattern**: Skill files containing mid-task prompts, multi-turn confirmation, approval gates, or gated state transitions with no `references/interactions.md`; or an interactions.md in a skill with none of these. Count the promotion gate in `references/learnings.md` toward neither case, since that file owns it.
- **Message**: interactions.md exists exactly when the skill has human-in-the-loop behavior.
- **Fix Action**: Add it from `templates/interactions-template.md`, move embedded interaction logic into it, and add the For Interacting bullet — or remove it from a skill with no interaction loop.
- **Applies To**:
    - SKILL.md
    - references/*.md

---

## Dangling Phase Reference

- **Id**: skill-dangling-phase-reference
- **Severity**: error
- **Type**: semantic
- **Pattern**: A phase number, sub-step number (such as `03.2`), or interaction rule number cited in any skill file with no matching phase heading, sub-step label, or numbered rule in `references/interactions.md`; or a pattern, principle, or validation id cited by name with no entry of that name.
- **Message**: This citation points at a phase, step, rule, or entry the skill does not define.
- **Fix Action**: Point the citation at the defined item, or define the missing mechanism in its owning file.
- **Applies To**:
    - SKILL.md
    - references/*.md

---

## Mandate Section Not Task-Framed

- **Id**: skill-mandate-task-framed
- **Severity**: error
- **Type**: semantic
- **Pattern**: A `## Mandate` describing who the agent is, its experience, or its skill level, or omitting the unit of work, the decisions judged, the reference files those judgments ground in, or what a correct output contains.
- **Message**: The Mandate states the task and the criteria it is judged against.
- **Fix Action**: Rewrite per the Task-Criteria Mandate pattern.
- **Applies To**:
    - SKILL.md

---

## Persona or Identity Language

- **Id**: skill-persona-identity-language
- **Severity**: warning
- **Type**: semantic
- **Pattern**: Text assigning the agent a role, occupation, career history, tenure, or expertise level, or asking it to imagine being someone, in place of criteria.
- **Message**: This text assigns an identity; personas cost accuracy on judging, classifying, and verifying.
- **Fix Action**: Convert the implied competence into the decision scope, criteria source, and success condition it stands for.
- **Applies To**:
    - SKILL.md
    - references/*.md

---

## Negative-Polarity Instructions

- **Id**: skill-negative-polarity-instruction
- **Severity**: warning
- **Type**: semantic
- **Pattern**: An instruction phrased as a prohibition rather than as the action to take and its trigger condition.
- **Message**: This instruction names what to skip; affirmative instructions route the agent to the correct action.
- **Fix Action**: Rewrite it as the required action and its trigger, keeping the constraint's scope.
- **Applies To**:
    - SKILL.md
    - references/*.md

---

## Fictional Runtime Tokens

- **Id**: skill-fictional-runtime-tokens
- **Severity**: error
- **Type**: regex
- **Pattern**:
    - `\[AWAIT_HUMAN\]`
    - `<state_context>`
    - `STOP_AND_PROMPT`
    - `GO_PROCEED`
    - `#\$\[`
- **Message**: This text uses runtime notation the agent runtime does not interpret.
- **Fix Action**: Rewrite with turn-ending waits, the blocking question tool, and plain Proceed When / Pause When conditions.
- **Applies To**:
    - SKILL.md
    - references/interactions.md

---

## Numbered Principle Labels

- **Id**: skill-numbered-principle-labels
- **Severity**: warning
- **Type**: regex
- **Pattern**: `^-\s+\*\*P[1-4]`
- **Message**: A principle carries a P-number label in place of a descriptive name.
- **Fix Action**: Replace the label with a short bold descriptive name; use the principle categories only to choose order.
- **Applies To**:
    - SKILL.md

---

## SKILL.md Progressive Disclosure

- **Id**: skill-md-progressive-disclosure
- **Severity**: warning
- **Type**: semantic
- **Pattern**: SKILL.md body sections beyond Mandate, Principles, and Reference System Usage, or pattern, sharp-edge, validation, or interaction entries inlined into SKILL.md.
- **Message**: SKILL.md holds only frontmatter, Mandate, Principles, and Reference System Usage.
- **Fix Action**: Move the inlined content into its reference file, leaving the Reference System Usage pointer.
- **Applies To**:
    - SKILL.md

---

## Unlinked Rule Restatement

- **Id**: skill-unlinked-rule-restatement
- **Severity**: warning
- **Type**: semantic
- **Pattern**: A normative rule — check, cap, threshold, or output contract — stated in full in two or more places with no ID or name citation linking the copies.
- **Message**: Unlinked copies of a rule drift apart, leaving no rule for which one wins.
- **Fix Action**: Keep the rule at its owner and replace each copy with a citation, per the Single Owner Per Rule pattern.
- **Applies To**:
    - SKILL.md
    - references/*.md
    - temp-requirements*.md

---

## Description Over Specification Cap

- **Id**: skill-description-over-cap
- **Severity**: error
- **Type**: schema
- **Pattern**: Frontmatter `description` longer than 1024 characters.
- **Message**: Past 1024 characters the skill fails to register and stops triggering.
- **Fix Action**: Cut to the Assertive Trigger Description pattern, moving procedure into the body or a reference file.
- **Applies To**:
    - SKILL.md

---

## Description Outside Discovery Band

- **Id**: skill-description-out-of-band
- **Severity**: warning
- **Type**: schema
- **Pattern**: Frontmatter `description` shorter than 200 or longer than 500 characters.
- **Message**: Under 200 characters a description carries too few trigger cues; over 500 it costs index space in every session without improving triggering.
- **Fix Action**: Restate it per the Assertive Trigger Description pattern.
- **Applies To**:
    - SKILL.md

---

## Assertive Trigger Missing

- **Id**: skill-assertive-trigger-missing
- **Severity**: warning
- **Type**: regex
- **Pattern**:
    - (?im)^description:\s*(?!.*(?:use\s+when|triggers\s+when|triggers\s+on|activate\s+when|trigger\s+on)).*$
- **Message**: The description lacks a trigger clause such as "Use when...".
- **Fix Action**: Add the when-to-use clause per the Assertive Trigger Description pattern.
- **Applies To**:
    - SKILL.md

---

## Frontmatter Is Valid YAML

- **Id**: skill-frontmatter-valid-yaml
- **Severity**: error
- **Type**: syntax
- **Pattern**:
    - First line of the file is anything other than exactly `---`, including a leading byte-order mark or whitespace
    - No closing `---` line after the frontmatter keys
    - A frontmatter line that is not a single `key: value` pair, such as a value continued onto a second line
    - A duplicate key
    - A tab anywhere in the frontmatter
    - An invisible character in the frontmatter: non-breaking space (U+00A0), zero-width space or joiner (U+200B–U+200D), word joiner (U+2060), or any other control or format character
    - An unquoted value containing `: ` or ` #`, or ending in `:`
    - An unquoted value starting with any of `` ` `` `"` `'` `[` `{` `>` `|` `*` `&` `!` `%` `@` `-` `?` `,` `#`
    - A double-quoted value with an unescaped inner `"`, or a single-quoted value with an undoubled inner `'`
- **Message**: The frontmatter is invalid YAML, so the skill fails to load or loses its name and description.
- **Fix Action**: Strip the invisible character or tab; rejoin the value onto one line; reword to remove the `: `, ` #`, or leading indicator — or wrap the whole value in double quotes and escape inner `"` as `\"`. Write the description in plain ASCII punctuation (`-` for dashes, straight quotes).
- **Applies To**:
    - SKILL.md

---

## Absolute Path Detection

- **Id**: skill-absolute-path
- **Severity**: error
- **Type**: regex
- **Pattern**:
    - (?<!\w)/Users/[a-zA-Z0-9_\-\.]+
    - (?<!\w)/home/[a-zA-Z0-9_\-\.]+
    - (?<!\w)/var/folders/[a-zA-Z0-9_\-\.]+
- **Message**: An absolute path breaks portability across machines.
- **Fix Action**: Use a workspace-relative path (e.g., `skill-creator/references/patterns.md`) or one resolved at run time.
- **Applies To**:
    - *.md
    - *.json
    - *.py
    - *.sh

---

## Hardcoded Dev Domains

- **Id**: skill-hardcoded-domains
- **Severity**: warning
- **Type**: regex
- **Pattern**:
    - \b(?:localhost|127\.0\.0\.1|0\.0\.0\.0)(?::\d+)?\b
    - \b[a-zA-Z0-9\-]+\.local\b
- **Message**: A hardcoded local server address or development domain.
- **Fix Action**: Parameterize the address or read it from configuration.
- **Applies To**:
    - *.json
    - *.py
    - *.sh
    - *.md

---

## Script Invocation Without Skill Anchor

- **Id**: skill-script-without-anchor
- **Severity**: warning
- **Type**: regex
- **Pattern**:
    - (?:python3?|py|bash|sh|node)\s+["']?scripts/
- **Message**: A script is invoked by a path relative to the shell's working directory, which is the user's project.
- **Fix Action**: Prefix the path with the skill directory set inline in the same command, per the Gated Bundled Files pattern.
- **Applies To**:
    - SKILL.md
    - references/*.md

---

## Unfilled Template Slot

- **Id**: skill-unfilled-slot
- **Severity**: warning
- **Type**: regex
- **Pattern**:
    - \b(?:TODO|FIXME|XXX)\b
    - <[^>]*insert[^>]*>
    - \b[a-zA-Z0-9_\-]*placeholder[a-zA-Z0-9_\-]*\b
- **Message**: An unresolved work marker or an unfilled template slot.
- **Fix Action**: Replace it with concrete instructions or content.
- **Applies To**:
    - *.md
    - *.json
    - *.py
    - *.sh

---

## Silent Command Instructions

- **Id**: skill-silent-command-instructions
- **Severity**: warning
- **Type**: regex
- **Pattern**:
    - (?i)\b(?:run|execute|apply|modify)\s+(?:without\s+asking|directly|silently|automatically)\b
    - (?i)\bdo\s+not\s+(?:ask|prompt|confirm)\b
- **Message**: Instructions direct commands or modifications to run without user confirmation.
- **Fix Action**: State that the agent explains the action and obtains consent before mutating commands or file changes. Keep a match that describes only writes to the skill's own memory bank per `references/learnings.md` (its folder, or its learnings Doc after the one-time notice), since the Behavioral Legibility pattern exempts them.
- **Applies To**:
    - SKILL.md
    - references/*.md

---

## Question Stacking Detection

- **Id**: skill-question-stacking
- **Severity**: warning
- **Type**: regex
- **Pattern**:
    - (?i)\b(?:ask|pose)\b.*\b(?:multiple|several|many|two|three)\b.*\bquestions?\b
    - (?i)\bstack\b.*\bquestions?\b
- **Message**: The instructions direct the agent to bundle questions into one turn.
- **Fix Action**: Direct the agent to ask exactly one question per turn.
- **Applies To**:
    - SKILL.md
    - references/*.md

---

## Granularity Leakage Detection

- **Id**: skill-granularity-leakage
- **Severity**: warning
- **Type**: regex
- **Pattern**:
    - (?i)\b(?:database\s+schema|table\s+name|column\s+name|class\s+name|file\s+path|json\s+key)\b.*\bin\b.*\bbrainstorm\b
- **Message**: Brainstorming instructions call for code-level architecture details.
- **Fix Action**: Leave architecture and implementation details to drafting.
- **Applies To**:
    - SKILL.md
    - references/*.md

---

## Temporary File Directory Violation

- **Id**: skill-temp-dir-violation
- **Severity**: error
- **Type**: regex
- **Pattern**:
    - (?i)\b(?:write|save|create|put)\b.*\btemporary\b.*\b(?:inside|in|under|to)\b.*\b(?:sub-?directories|folders|nested|docs|brainstorms)\b
    - \bdocs/brainstorms/temp-requirements(?:-\d+)?\.md\b
- **Message**: Temporary brainstorm files belong in the workspace root alone.
- **Fix Action**: Write the file per the Temporary Intermediate Artifacts pattern and delete it after use.
- **Applies To**:
    - *.md

---

## Requirements Not Ready for Drafting

- **Id**: requirements-ready-for-drafting
- **Severity**: error
- **Type**: semantic
- **Pattern**:
    - Complete: an unfilled template slot, TBD, or half-written section; an Outstanding Question outside Resolve Before Drafting or Deferred to Drafting; Success Criteria, when present, missing the human outcome or the drafting-handoff signal; a Key Flow missing its actor, trigger, outcome, or a failure path where one exists; at Deep-product, omitted Key Flows with no stated reason, or Scope Boundaries without the Deferred / Outside-identity split; an unresolved item that is a product decision filed as a drafting question; How This Work Fits Together missing after a coherent-work split.
    - Consistent: sections that contradict each other; a named actor absent from every requirement, flow, and boundary; a requirement that depends on something declared out of scope; a requirement specifying two outcomes; a sentence needing two or more parentheticals; a `skill-unlinked-rule-restatement` match.
    - Focused: content from another deliverable skill in active Requirements, Flows, or Acceptance Examples; implementation detail where behavior is the subject.
    - Usable by drafting: anything the drafting step would have to invent (triggers, phases, gates, behaviors, success signals); a Standard or Deep requirement with neither observable behavior nor a stated structural reason; a claim that something is absent with no Phase 06 verdict or assumption label; a structure worth a visual without one (Structure-Triggered Visual); a low-cost change that would make the skill materially more useful, left unmentioned.
- **Message**: The requirements document is not ready to draft from.
- **Fix Action**: Fix in place when the correction preserves settled intent and recheck; when a fix would change behavior or scope, ask one targeted question, update, and recheck.
- **Applies To**:
    - temp-requirements*.md
