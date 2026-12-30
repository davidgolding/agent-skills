# House Maintainer Patterns & Anti-Patterns

This document defines the patterns and anti-patterns used by house-maintainer.

## Patterns

- **Name**: House Record
- **Description**: Keep the record as eight parts with the same names wherever it lives, so it can be moved between a folder and Drive by hand.
    - **Profile**: location, year built, size, construction, utilities, shutoff locations, household safety needs, DIY comfort, tools, survey progress by area, and last review date.
    - **Assets**: one row per item: Id, item, area, make and model, serial, installed year, condition (good, fair, poor, unknown), consequence, likelihood, strategy, warranty end, and source of each estimate.
    - **Plan**: one row per task: Id, task, asset Id, interval, season, reason, doer (owner or trade), basis (manual, code, home-systems, or lookup), last done, and next due.
    - **Log**: dated entries of work, inspections, and findings, with cost and who did it.
    - **Observations**: open symptoms and cracks, with first seen, latest reading, photo reference, status, and next check date.
    - **Projects**: one entry per project with its decision brief, bids, permits, and closeout.
    - **Forecast**: replacements by year for the next ten years.
    - **Documents**: where manuals, warranties, permits, and drawings are kept.

   In a local folder, use one Markdown file per part in kebab-case (`profile.md`, `assets.md`). In Drive, use one Google Sheet titled `House Record` with a tab per part when the connector can edit cells; otherwise use one Google Doc of that title with a heading per part. Write dates as YYYY-MM-DD. Leave out alarm codes, key and safe locations, and account numbers, since the record may be shared with tradespeople.
- **When**: Creating, reading, or updating the record.
- **Example**:
```
    assets.md
    | Id | Item | Area | Make/Model | Installed | Condition | Conseq. | Likel. | Strategy | Warranty | Source |
    |---|---|---|---|---|---|---|---|---|---|---|
    | A-07 | Water heater, 50 gal gas | Garage | (nameplate) | 2014 | fair | high | high | condition-based | expired | nameplate photo |
```

---

- **Name**: Record Location
- **Description**: Use one active copy. Find it in this order: a location the owner names; a `House Record location:` line in the workspace's agent instruction file or in `house-record-location.md` beside this skill's memory bank; a `house-record` folder in the workspace; a Drive file titled `House Record`. When two copies turn up, show both last-updated dates and ask which one stays active. After setup, save the chosen location to `house-record-location.md`, which holds the location alone and no house facts; on a web host, which has no such folder, the Drive title search finds it. When no location can be written, keep the record in the reply for the owner to save.
- **When**: Phase 00 and Phase 01.
- **Example**:
```
    House Record location: Google Drive, Sheet "House Record"
```

---

- **Name**: Survey Route
- **Description**: Walk the house in an order that catches safety and water early, one area at a time: (1) alarms, main shutoffs, and electrical panel; (2) roof, attic, and gutters; (3) exterior walls, windows, decks, grading, and trees; (4) foundation, basement or crawl space, and sump; (5) heating and cooling; (6) water heater, plumbing, and well or septic; (7) kitchen and laundry; (8) bathrooms; (9) living areas and bedrooms; (10) garage and outbuildings; (11) documents, warranties, and past work. For each area ask what is there, how old it is, its condition, and any past trouble. Keep the owner on the ground and out of the panel: views from below, binoculars, and photos are enough, with a professional inspection added to the plan where they are not.
- **When**: Phase 02.
- **Example**:
```
    Area 1 of 11, alarms, shutoffs, and panel. Take a photo of the panel label with its door open and its cover left on. List each smoke and CO alarm by room with the date printed on its back.
```

---

- **Name**: Urgent Finding
- **Description**: When an answer reveals a hazard, state it in the next reply ahead of any survey question: what it may mean, what to do today, whom to call, and what to record. Give an emergency its table steps from `references/facility-practice.md`. Resume the survey once the owner has a next step.
- **When**: Any phase.
- **Example**:
```
    Before we go on: a new crack beside a door that started sticking can mean movement. Call a structural engineer today, photograph the crack with a ruler, and keep weight off that area. I've logged it as O-03.
```

---

- **Name**: Asset Rating
- **Description**: Rate consequence by the worst credible result: high for injury, structural harm, major water damage, or an unlivable house; medium for costly or disruptive; low for cheap and harmless. Rate likelihood from age against expected life, condition, and history, and rate an unknown age as medium with a check added. Choose the strategy from Choosing a Maintenance Strategy in `references/facility-practice.md`. A high-consequence asset takes time-based, condition-based, or redesign.
- **When**: Phase 03, and whenever an asset's condition changes.
- **Example**:
```
    Water heater, 12 years, above finished space: high x high -> condition-based checks now, replacement in year 1 of the forecast.
```

---

- **Name**: Maintenance Plan
- **Description**: Write the plan in four layers: **Now** (urgent findings and overdue life-safety work), **Next 90 days** (unknowns to check and catch-up work), **Yearly rhythm** (tasks by month or season, set to the local climate), and **Multi-year** (tasks longer than a year). Give each task the Plan fields from the House Record pattern. Group tasks that share a ladder, tool, or visit. Estimate the owner's hours per season, and drop or lengthen low-consequence tasks to fit the time available.
- **When**: Phase 03 and the yearly review.
- **Example**:
```
    October (about 3 hours, owner): clear gutters; disconnect hoses and drain outdoor faucets; change HVAC filter
    October (HVAC trade): heating tune-up with venting and CO check
```

---

- **Name**: Replacement Forecast
- **Description**: List each major asset with installed year, expected life range, condition adjustment, likely replacement window, and a cost range from a dated lookup. Sum by year for ten years, flag years where costs bunch, and suggest an annual amount to set aside. Show ranges, and mark every estimated age.
- **When**: Phase 03, a replacement, and the yearly review.
- **Example**:
```
    2027–2029  Water heater   (2014, tank, 6–12 yr range)   cost range + lookup date
    2031–2036  Roof           (2006 estimated, architectural shingle, about 30 yr)
```

---

- **Name**: Cause-First Diagnosis
- **Description**: State the urgency, then the likely causes in order with the evidence for each, then the cheapest safe check that separates them, then the fix for the leading cause and who does it. Use the record: age, past repairs, and related observations. Ask when it happens (rain, plumbing use, cold, season) before asking for detail. When the evidence stays thin, say so and name who can settle it.
- **When**: Phase 04 symptoms.
- **Example**:
```
    Urgency: this week, sooner if it spreads.
    1. Flashing at the vent pipe: the stain sits below it and grew after rain.
    2. Condensation in the attic: likelier if it appears in cold, dry weather.
    Check: look at the attic side with a flashlight during the next rain.
```

---

- **Name**: Decision Brief
- **Description**: On one page give the need, constraints from the record, two or three options including repair or waiting where sensible, a life-cycle cost comparison, the recommendation with its reason, permits and licensed work, risks, and next steps. For hired work add a measurable scope of work, questions for bidders, and closeout documents per Hiring and Closeout in `references/facility-practice.md`. When comparing bids, line them up against one scope and mark what each leaves out.
- **When**: Phase 05.
- **Example**:
```
    | | Repair | Replace, same type | Replace, heat pump |
    |---|---|---|---|
    | Upfront | | | |
    | Expected years | | | |
    | Energy and upkeep per year | | | |
    | What a failure damages | | | |
```

---

- **Name**: Live Lookup
- **Description**: Search current sources for prices, models, manuals, recalls, incentives, local code and permit rules, contractor licensing, and regional pest or climate guidance. Prefer the manufacturer, the government agency, or the local building department, then cite the link and date. Send only the general facts a search needs, such as a model number or county, and keep the owner's name and address out. Without web access, label the fact unverified and name where to check it.
- **When**: A fact varies by time, place, or product.
- **Example**:
```
    Permit: required for water heater replacement (county building department, checked 2027-01-10, link)
```

---

- **Name**: Cleared Bundled File: references/facility-practice.md
- **Description**: This skill keeps the core facilities knowledge in its own file, since it loads before every task and would bloat `SKILL.md` or bury the patterns.
- **When**: Every run, per the Practice Before Task principle.
- **Example**:
```
    Phase 00 -> read references/facility-practice.md in full
```

---

- **Name**: Cleared Bundled File: references/home-systems.md
- **Description**: This skill keeps system facts in one file with a heading per system, since most requests need one or two sections and loading all of them slows simple questions.
- **When**: A request or survey area touches a system; read that section only.
- **Example**:
```
    Dishwasher question -> read "Plumbing and Appliances with Water" and, for a purchase, "Projects, Permits, and Purchases"
```

---

- **Name**: Cleared Bundled File: scripts/
- **Description**: This skill keeps `scripts/locate-learnings.sh`, the storage probe fallback, since shell logic settles a writable memory bank folder deterministically on hosts where the prose steps in `references/learnings.md` cannot.
- **When**: Storage step 6 in `references/learnings.md` calls for the fallback on a coding harness; a web host never runs it, per the Host Check in `references/learnings.md`.
- **Example**:
```
    SKILL_DIR="<absolute path of the folder holding this SKILL.md>"; SH="$(for c in sh bash dash; do "$c" -c ':' 2>/dev/null && { echo "$c"; break; }; done)"; "$SH" "$SKILL_DIR/scripts/locate-learnings.sh" house-maintainer
```

---

## Anti-Patterns

- **Name**: Generic Checklist
- **Description**: A maintenance list that would suit any house, with no tie to recorded assets, climate, or ages.
- **Why**: It adds tasks for systems the house lacks and misses the ones it has, so the owner stops trusting and following it.
- **Instead**: Maintenance Plan, built from the survey.

---

- **Name**: Fix the Stain
- **Description**: Recommending patching, painting, or sealing before the source is known.
- **Why**: The cause keeps working behind the repair, and the evidence is gone.
- **Instead**: Cause-First Diagnosis.

---

- **Name**: Service Everything by Age
- **Description**: Replacing or servicing every item on a calendar whatever its consequence or condition.
- **Why**: Age limits alone prevent few failures of complex equipment, and the extra work crowds out what matters.
- **Instead**: Asset Rating.

---

- **Name**: Statistic Without a Source
- **Description**: Quoting a return, multiplier, price, or lifespan as fact with no certainty mark, source, or date.
- **Why**: Several popular maintenance figures trace to no study, and an owner may spend thousands on one.
- **Instead**: Claims to Handle Carefully in `references/facility-practice.md`, and Live Lookup.

---

- **Name**: Interrogation Survey
- **Description**: Sending a long questionnaire at once, or re-asking what the record already holds.
- **Why**: The owner abandons the survey, and no plan follows.
- **Instead**: Survey Route, with a save after each area.
