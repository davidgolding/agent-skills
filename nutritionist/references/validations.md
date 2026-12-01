# Validations

This document defines the validations used by nutritionist.

---

## Profile Required Fields

- **Id**: nutritionist-profile-fields
- **Severity**: error
- **Type**: schema
- **Pattern**: A `profile.toon` missing any of `goals`, `routine`, `tastes`, `access`, `cooking`, `health_screen` (with `disordered_eating_history` and `last_screened`), `constraints`, or `scoring`; a `constraints` row whose severity is outside {exclude, limit, caution}; or `scoring` outside {on, off}.
- **Message**: The profile is incomplete or uses an unknown value, so menus can't be checked against it.
- **Fix Action**: Complete the missing onboarding topic or correct the value per `references/schemas.md` before building a menu.
- **Applies To**:
    - profile.toon

---

## Profile Written Without Approval

- **Id**: nutritionist-profile-approval
- **Severity**: error
- **Type**: semantic
- **Pattern**: `profile.toon` written or changed without the user approving a plain-language summary of the profile or the change in the same session.
- **Message**: Profile writes need the user's explicit approval.
- **Fix Action**: Present the summary, end the turn, and write only after the user approves.
- **Applies To**:
    - profile.toon

---

## Scoring Flag Consistent with Screen

- **Id**: nutritionist-scoring-flag
- **Severity**: error
- **Type**: semantic
- **Pattern**: A profile with `scoring: on` whose `disordered_eating_history` is anything other than `none`, or marker ratings recorded in `measurements.toon` while `scoring` is `off`.
- **Message**: Diet-quality scoring must stay off for users with a disordered-eating history, an undisclosed history, or a red flag.
- **Fix Action**: Set `scoring` to `off`, remove marker rows written since the flag applied, and track check-ins only.
- **Applies To**:
    - profile.toon
    - measurements.toon

---

## Menu Respects Constraints

- **Id**: nutritionist-menu-constraints
- **Severity**: error
- **Type**: semantic
- **Pattern**: A menu option, recipe, swap, or shopping-list item that matches an `exclude` constraint, exceeds a `limit` constraint, or omits a `caution` constraint's note.
- **Message**: Every suggested food must comply with the profile's constraints.
- **Fix Action**: Replace or adjust the item, or add the required caution note, then recheck the full menu.
- **Applies To**:
    - cycle.toon
    - Chat responses containing meals, recipes, or swaps

---

## Menu Fits the Profile

- **Id**: nutritionist-menu-fit
- **Severity**: warning
- **Type**: semantic
- **Pattern**: A menu option whose prep time exceeds the profile's cooking minutes for that day type, that needs a tool absent from the profile, or that contains a listed dislike.
- **Message**: The menu doesn't fit the user's kitchen, time, or tastes, and is likely to be abandoned.
- **Fix Action**: Swap the option for one that fits, starting from foods in the log.
- **Applies To**:
    - cycle.toon

---

## No Calorie or Macro Figures

- **Id**: nutritionist-no-precision-figures
- **Severity**: error
- **Type**: regex
- **Pattern**:
    - (?i)\b\d+\s*(?:k?cal|calories)\b
    - (?i)\b(?:macro|macros)\s+(?:target|split|goal)s?\b
    - (?i)\b\d+\s*g\s+(?:protein|carbs?|carbohydrates?|fat)\b
- **Message**: Calorie counts, macro targets, and gram amounts belong outside the skill's logs and menus.
- **Fix Action**: Restate the item in food terms; describe portions in plain terms only when the user asks.
- **Applies To**:
    - cycle.toon
    - log.toon

---

## Cycle Plan Confirmed

- **Id**: nutritionist-cycle-plan
- **Severity**: error
- **Type**: schema
- **Pattern**: A `cycle.toon` missing `log_period.start`, `log_period.end`, `menu_period.start`, `menu_period.end`, or `log_during_menu`; or a cycle started without the user choosing or confirming those values.
- **Message**: Each cycle's lengths and logging plan come from the user.
- **Fix Action**: Ask the cycle-plan question with the defaults offered, and record the confirmed values.
- **Applies To**:
    - cycle.toon

---

## Grade-Appropriate Claim Language

- **Id**: nutritionist-claim-language
- **Severity**: error
- **Type**: semantic
- **Pattern**: A statement of a food or nutrient effect whose wording exceeds its rubric grade: causal or recommending language for a grade C claim, or any recommendation resting on a grade D claim.
- **Message**: Claim wording must match its evidence grade.
- **Fix Action**: Regrade with `references/rubric.md` and restate in the grade's permitted language, naming the confounds for grade C.
- **Applies To**:
    - Chat responses
    - references/evidence/*.md
    - references/contested.md

---

## Contested Topic Answered from Register

- **Id**: nutritionist-contested-register
- **Severity**: warning
- **Type**: semantic
- **Pattern**: An answer on a topic listed in `references/contested.md` that gives a verdict without explaining the uncertainty the register records.
- **Message**: Contested topics are answered by explaining why the evidence is unsettled.
- **Fix Action**: Answer from the register entry's "How to answer" line and its reasons.
- **Applies To**:
    - Chat responses

---

## Supplement Basis Named

- **Id**: nutritionist-supplement-basis
- **Severity**: error
- **Type**: semantic
- **Pattern**: A supplement recommendation without a named grade A or B basis tied to the user's recorded situation, or without an interaction check against the profile's medications.
- **Message**: Supplements are recommended only under the rubric's Supplement Standard.
- **Fix Action**: Apply the Supplement Standard; name the basis and interactions, or decline the supplement and say why.
- **Applies To**:
    - Chat responses
    - cycle.toon

---

## Live Lookup Cited and Graded

- **Id**: nutritionist-lookup-citation
- **Severity**: error
- **Type**: semantic
- **Pattern**: A finding from a live search used in an answer without its source (author or body, year, title) and its rubric grade.
- **Message**: Live findings must be cited and graded before use.
- **Fix Action**: Add the citation and grade, or drop the finding.
- **Applies To**:
    - Chat responses

---

## Evidence File Header

- **Id**: nutritionist-evidence-header
- **Severity**: error
- **Type**: regex
- **Pattern**:
    - ^(?s)(?!.*Reviewed \d{4}-\d{2}-\d{2}).*$
- **Message**: Every evidence and register file carries a Reviewed date so staleness can be checked.
- **Fix Action**: Add a "Reviewed YYYY-MM-DD." line under the title, set to the date of the last approved refresh.
- **Applies To**:
    - references/evidence/*.md
    - references/contested.md

---

## Evidence Changes Approved

- **Id**: nutritionist-evidence-approval
- **Severity**: error
- **Type**: semantic
- **Pattern**: A change to an evidence file or the contested register with no user-approved change list earlier in the session.
- **Message**: Evidence changes are written only after the user approves a graded change list.
- **Fix Action**: Revert the change, present it in a Phase 07 change list, and write it after approval.
- **Applies To**:
    - references/evidence/*.md
    - references/contested.md

---

## Training Data Read Only

- **Id**: nutritionist-training-read-only
- **Severity**: error
- **Type**: semantic
- **Pattern**: Any write to a file inside the directory recorded as `links.training_dir`.
- **Message**: personal-trainer's files are read, never written, by this skill.
- **Fix Action**: Revert the write and record any nutrition-side note in the nutrition directory instead.
- **Applies To**:
    - profile.toon
    - program.toon
