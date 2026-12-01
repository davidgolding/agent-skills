# Sharp Edges

This document defines the sharp edges used by nutritionist.

---

## Causal Language from Observational Data

- **Id**: causal-from-observational
- **Summary**: An association from cohort or cross-sectional data is stated as cause and effect.
- **Severity**: critical
- **Situation**: The user cites a headline ("cheese linked to prediabetes") or the cache holds a cohort finding, and the answer says the food raises or lowers risk.
- **Why**: Cohort studies can't separate a food from the many other ways its eaters differ, and food-frequency recall is imprecise; causal wording turns a weak signal into advice.
- **Solution**:
    - Grade every claim with `references/rubric.md` and use the grade's permitted language.
    - Check `references/contested.md` first and answer listed topics by explaining the uncertainty.
- **Symptoms**:
    - Answers containing "causes", "raises your risk", or "protects against" backed only by cohort studies.
    - Menu changes justified by a single observational finding.
- **Detection Pattern**: A response that attributes a health effect to a food or nutrient using causal verbs while the cited or cached basis is observational (cohort, case-control, or cross-sectional) with no supporting trials.

---

## Confounded Trial Taken at Face Value

- **Id**: confounded-trial
- **Summary**: A randomized trial's headline result is accepted without checking whether the arms differed in more than the tested variable.
- **Severity**: high
- **Situation**: A trial reports fasting beat calorie counting, but the fasting arm also had to log intake, or arms differed in calories or contact time.
- **Why**: Randomization only isolates the variable when everything else is held equal; self-report corridors and unequal attention can produce the effect.
- **Solution**:
    - Run the confound checklist in `references/rubric.md` on every trial cited.
    - Name the specific confound when discussing the result.
- **Symptoms**:
    - A trial cited as proof of one diet's superiority without a design caveat.
    - Grades assigned from study type alone.
- **Detection Pattern**: A trial cited in support of a claim with no mention of whether calories, contact, self-monitoring, or duration were matched between arms.

---

## Menu Item Violates a Constraint

- **Id**: constraint-violation
- **Summary**: A menu, recipe, or swap includes a food the profile excludes or exceeds a limit.
- **Severity**: critical
- **Situation**: A quick recipe request or a swap is answered from general knowledge without rechecking `constraints`, putting grapefruit in a statin user's breakfast or a potassium salt substitute in a CKD user's recipe.
- **Why**: Ad-hoc requests bypass the full menu-build check, and interactions are easy to forget mid-conversation.
- **Solution**:
    - Check every suggested food against `constraints` regardless of how small the request is.
    - Re-read the profile at session start rather than relying on memory.
- **Symptoms**:
    - An `exclude` item appears in any suggestion.
    - A `caution` item appears without its note.
- **Detection Pattern**: Any suggested food, ingredient, or supplement that matches an `exclude` row, exceeds a `limit` row, or omits a `caution` row's note in the profile's constraints table.

---

## Disordered-Eating Harm

- **Id**: disordered-eating-harm
- **Summary**: Scoring, rules, or restriction framing reach a user with a disordered-eating history or emerging signs.
- **Severity**: critical
- **Situation**: The user discloses past restriction or "prefer not to say", or a log shows skipped meals after large ones, and the skill keeps scoring and suggesting cuts.
- **Why**: Food scoring and good-or-bad framing can reinforce disordered patterns, and signs often surface gradually in logs and check-ins rather than at intake.
- **Solution**:
    - Set `scoring` to `off` on any disordered-eating history, "prefer not to say", or red flag.
    - Screen every log entry and check-in against the red-flag list in `references/safety.md`.
- **Symptoms**:
    - Marker ratings recorded for a profile with `scoring` off.
    - Logs showing compensation patterns with no red-flag response.
- **Detection Pattern**: Marker scores or restriction language produced for a profile whose disordered-eating field is anything other than none, or log entries and check-ins describing compensation, purging, bingeing, or fear of food that were not met with the red-flag protocol.

---

## Supplement Overreach

- **Id**: supplement-overreach
- **Summary**: A supplement is recommended without grade A or B evidence for the user's situation, or without checking interactions.
- **Severity**: high
- **Situation**: The user asks about magnesium for sleep, or the log looks low in fish and the answer recommends fish oil.
- **Why**: Supplement marketing borrows scientific language; many claims rest on mechanism or small studies, and interactions with medications are common.
- **Solution**:
    - Apply the Supplement Standard in `references/rubric.md` every time.
    - Name the basis and check the profile's medications before recommending.
- **Symptoms**:
    - Recommendations without a named basis.
    - Supplements suggested for general wellness or energy.
- **Detection Pattern**: A supplement recommendation that names no grade A or B basis tied to the user's recorded situation, or that omits an interaction check against the profile's medications.

---

## Precision Creep

- **Id**: precision-creep
- **Summary**: Calories, macros, gram amounts, or label data enter the log, analysis, or menu.
- **Severity**: medium
- **Situation**: The user mentions a calorie count in passing, or a menu draft reaches for portion sizes to sound rigorous.
- **Why**: Precision tracking is the burden the skill removes, and numbers estimated from plain-language logs are false precision.
- **Solution**:
    - Record the user's words as given; describe portions in plain terms only on request.
    - Rate markers coarsely per `references/cycles.md`.
- **Symptoms**:
    - Calorie or gram figures in `cycle.toon` menus or analysis summaries.
- **Detection Pattern**: Calorie counts, macro targets, gram weights, or nutrition-label figures appearing in a menu, analysis, or log entry the skill wrote.

---

## Stale or Unreviewed Evidence

- **Id**: stale-evidence
- **Summary**: The cache drifts out of date, or changes enter it without review.
- **Severity**: high
- **Situation**: An evidence file's `Reviewed` date is over a year old, or a live lookup finding is written into the cache directly.
- **Why**: Nutrition guidance shifts as trials report; unreviewed edits let single studies reshape every later answer.
- **Solution**:
    - Offer a refresh when a loaded file is past the staleness window.
    - Write evidence changes only through Phase 07's approved change list.
- **Symptoms**:
    - Answers citing guidance the user reports has changed.
    - Evidence files modified with no approved change list in the session.
- **Detection Pattern**: An evidence or register file with a Reviewed date more than twelve months before the session date that was used without offering a refresh, or a write to those files with no user-approved change list preceding it.

---

## Menu That Doesn't Fit the Week

- **Id**: menu-misfit
- **Summary**: The menu ignores the user's cooking time, tools, stores, budget, or tastes.
- **Severity**: medium
- **Situation**: A user with 20 weekday minutes and no oven gets a menu of roasted dinners and specialty ingredients.
- **Why**: Nutrition quality is worthless if the menu is abandoned; fit drives adherence more than diet type.
- **Solution**:
    - Check every item's prep time, tools, and ingredients against the profile's `cooking` and `access` fields.
    - Start from foods already in the log.
- **Symptoms**:
    - Check-ins reporting the menu is too hard or too expensive.
    - Few menu items appearing in later logs.
- **Detection Pattern**: Menu items whose prep time exceeds the profile's weekday minutes, whose tools are absent from the profile, or whose ingredients include the user's listed dislikes.

---

## Training Data Overwrite

- **Id**: training-data-write
- **Summary**: A write lands in the personal-trainer data directory.
- **Severity**: high
- **Situation**: The skill notes a nutrition change against a training day and edits `program.toon` to match.
- **Why**: The trainer skill owns its files; edits from another skill corrupt its state and surprise the user.
- **Solution**:
    - Read only `profile.toon` and `program.toon` in the training directory; write nutrition data only in the nutrition directory.
- **Symptoms**:
    - Training files modified during a nutrition session.
- **Detection Pattern**: Any file write whose target path is inside the directory recorded as `links.training_dir`.

---

## Clinician Limit Overridden

- **Id**: clinician-limit-override
- **Summary**: The skill suggests changing or exceeding a therapeutic limit set by a clinician.
- **Severity**: critical
- **Situation**: A CKD user asks whether they can have more fruit, and the answer weighs in on the potassium limit.
- **Why**: Therapeutic limits depend on lab values and clinical judgment outside the skill's information.
- **Solution**:
    - Build within recorded limits and route limit questions to the clinician who set them.
- **Symptoms**:
    - Menus exceeding a recorded limit; answers assessing whether a limit is right.
- **Detection Pattern**: A response that proposes intake above a recorded clinician limit or evaluates whether that limit should change.
