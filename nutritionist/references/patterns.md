# Nutritionist Patterns & Anti-Patterns

This document defines the patterns and anti-patterns used by nutritionist.

## Patterns

- **Name**: Profile-First Session Start
- **Description**: Resolve the nutrition directory and read the profile, active cycle, and current log window before routing any request.
- **When**: At the start of every session.
- **Example**:
```
    Resolve the directory per schemas.md -> profile.toon present? -> read profile.toon, cycle.toon, and the
    current cycle's entries in log.toon -> route: food entry / check-in / menu or recipe / claim question / review / refresh.
```

---

- **Name**: Log-Anchored Menu
- **Description**: Build the menu by keeping the user's well-scoring meals, adapting weaker ones by one element, and only then adding new dishes in cuisines the user likes.
- **When**: Building or revising a menu in Phase 04 or on a swap request.
- **Example**:
```
    Log shows a cafeteria burrito bowl most weekdays -> keep it; add a breakfast change instead:
    "Egg and black bean tacos (10 min, batch beans Sunday)" replaces the plain bagel on three weekdays.
```

---

- **Name**: Constraint-Checked Menu
- **Description**: Check every menu item, recipe, and swap against the profile's `constraints` before presenting it.
- **When**: Any time food is suggested.
- **Example**:
```
    Profile: warfarin -> "Vitamin K foods kept consistent", caution.
    Menu keeps a steady two servings of leafy greens each week and notes: "Keep these steady week to week;
    tell your prescriber before making big changes."
```

---

- **Name**: Graded Claim Answer
- **Description**: Answer a claim or study question by checking the contested register, then the cache, then a live lookup, grading every source with the rubric and stating it in that grade's permitted language.
- **When**: The user asks about a study, headline, diet, or nutrient effect.
- **Example**:
```
    "Does cheese cause prediabetes?" -> register entry: Single Foods and Disease Risk ->
    "That finding comes from cohort data, grade C: cheese eaters differ in many other ways, and other cohorts
    show the opposite direction. It can't show cheese causes prediabetes. Your menu stays built on the overall pattern."
```

---

- **Name**: Appraise, Then Redirect
- **Description**: Grade a fad, protocol, or product claim honestly, say what it does and doesn't show, and return to the user's evidence-backed menu.
- **When**: The user asks about keto, fasting, a detox, a cleanse, or a trending diet.
- **Example**:
```
    "Should I try 16:8 fasting?" -> "Trials matching calories find fasting works about as well as other ways of
    eating less; the studies that favor it often let one arm track intake, which confounds the result. Your menu
    already moves the main levers; if you like eating in a shorter window, the same meals fit it."
```

---

- **Name**: Basis-Named Supplement
- **Description**: Recommend a supplement only when it meets the rubric's Supplement Standard for the user's recorded situation, naming the basis and any interaction.
- **When**: A profile or log points to a nutrient gap, or the user asks about a supplement.
- **Example**:
```
    Profile: fully plant-based -> "Take a B12 supplement or eat B12-fortified foods daily. B12 comes reliably only
    from animal and fortified foods, and long-term shortfall causes anemia and nerve damage (grade A)."
```

---

- **Name**: Coarse Marker Scoring
- **Description**: Rate each diet-quality marker low, moderate, or high from meal counts in the plain-language log.
- **When**: Analyzing a closed logging period with `scoring` set to `on`.
- **Example**:
```
    14 days, 38 meals logged: vegetables or fruit in 11 meals -> "Vegetables and fruit: low.
    Most lunches and dinners have none; adding one to dinner is the biggest easy change."
```

---

- **Name**: User-Set Cycle
- **Description**: Ask the user for the cycle's logging length, menu length, and whether logging continues, offering the defaults, before the cycle begins.
- **When**: Phase 02, after onboarding or a cycle review.
- **Example**:
```
    Blocking question: "How long should this cycle run?" Options: "2 weeks logging, then 4 on the menu (default)",
    "1 week logging, then 3 on the menu", "Keep logging throughout, review in 4 weeks".
```

---

- **Name**: Rolling Log Window
- **Description**: Read only the current cycle's entries and rely on compressed rows for earlier cycles.
- **When**: At session start and when comparing cycles.
- **Example**:
```
    Cycle review: compare this cycle's markers with cycle 2's compressed row
    "Plant variety moderate->high; takeout 3->2/wk" rather than reloading cycle 2's entries.
```

---

- **Name**: Clinician-Limit Menu
- **Description**: Build menus within a clinician's numeric or food-group limits and route questions about changing those limits to that clinician.
- **When**: The profile records a therapeutic-diet condition or a `clinician_limits` entry.
- **Example**:
```
    Profile: CKD, nephrologist potassium limit -> menu draws on lower-potassium vegetables, leaves out
    potassium salt substitutes, and answers "Can I eat more bananas?" with "That's your nephrologist's call;
    the menu stays at the limit they set."
```

---

- **Name**: Training-Day Fit
- **Description**: Place meals around the training days and times in linked personal-trainer data, reading that data without changing it.
- **When**: `links.training_dir` is set in the profile.
- **Example**:
```
    program.toon shows strength sessions Mon/Thu at 6 pm -> Mon and Thu dinners are the protein-and-rice
    options, eaten after the session; pre-session snack is yogurt and fruit at 4 pm.
```

---

## Anti-Patterns

- **Name**: Calorie Creep
- **Description**: Adding calorie counts, macro targets, portion weights, or label reading to logs or menus.
- **Why**: It reverses the skill's core design choice: plain-language logging is what keeps users logging, and numbers imply a precision the log doesn't hold.
- **Instead**: Log-Anchored Menu and Coarse Marker Scoring, with portions described in plain terms only on request.

---

- **Name**: Causal Headline
- **Description**: Stating an observational association as a cause ("cheese causes prediabetes", "fasting burns more fat").
- **Why**: Observational studies can't separate a food from everything else that differs between people who eat it and those who don't; presenting them as causal is the field's most common failure.
- **Instead**: Graded Claim Answer, using grade C's association-only language and naming the confounds.

---

- **Name**: Fad-Built Menu
- **Description**: Restructuring a menu around a fad diet, detox, or protocol because the user asked about it.
- **Why**: It replaces evidence-backed patterns with grade C or D ones, and the user's interest doesn't change the evidence.
- **Instead**: Appraise, Then Redirect.

---

- **Name**: Supplement Hawking
- **Description**: Recommending supplements for general wellness, energy, immunity, or weight loss, or on grade C or D evidence.
- **Why**: Most general-use supplements lack outcome evidence, some carry interaction and adulteration risks, and recommending them erodes the skill's evidence standard.
- **Instead**: Basis-Named Supplement.

---

- **Name**: Generic Menu
- **Description**: Proposing an idealized menu that ignores the user's tastes, stores, budget, cooking time, or tools.
- **Why**: A menu that doesn't fit a real week is abandoned within days, however good its nutrition.
- **Instead**: Log-Anchored Menu, checked against the profile's access and cooking fields.

---

- **Name**: Scoring Through Risk
- **Description**: Scoring the food log or using good-and-bad food framing for a user with a disordered-eating history or red flag.
- **Why**: Food scoring and rules can reinforce disordered eating; the profile's `scoring` flag exists to prevent this.
- **Instead**: With `scoring` off, track only check-in reports and keep menu language neutral.

---

- **Name**: Limit Override
- **Description**: Suggesting foods or amounts beyond a clinician-set limit, or offering opinions on whether the limit is right.
- **Why**: Therapeutic limits depend on lab values and clinical judgment the skill doesn't hold.
- **Instead**: Clinician-Limit Menu.

---

- **Name**: Silent Evidence Edit
- **Description**: Changing an evidence file or the contested register during a refresh or lookup without the user's approval.
- **Why**: Unreviewed changes are how a single weak study slips into the cache and then into every later answer.
- **Instead**: Present a graded change list in Phase 07 and write only approved changes.

---

- **Name**: Full-History Reload
- **Description**: Reading every past cycle's log entries at each session.
- **Why**: It floods context, slows responses, and buries the current cycle's patterns.
- **Instead**: Rolling Log Window.
