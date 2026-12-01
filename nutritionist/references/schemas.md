# Data Schemas

This document defines the TOON shape of the four persistent documents and how their directory is resolved. TOON is indentation-based key:value notation; arrays of uniform objects use the compact tabular form `name[N]{col1,col2,...}:` followed by one comma-separated row per item.

All four documents live together in the resolved nutrition directory.

---

## Storage Resolution

These instructions name no path. Resolve the nutrition directory once at session start and use it for every read and write:

1. **A path supplied by the agent environment**: a directory recorded in the environment's settings or project instructions. This wins whenever it exists.
2. **A path the user named**: in this conversation, or in a prior session this conversation can still see.
3. **Ask**: when neither is available, ask the user where the nutrition data lives, or where it should live, before reading or writing anything.

Resolution ending in a question is the normal case on first contact. Guessing a path risks reading an empty directory and re-onboarding a user whose data sits elsewhere. State the resolved directory plainly the first time a file is written.

## Personal-Trainer Data

When the user also uses the personal-trainer skill, its `profile.toon` and `program.toon` live in a separate training directory. Resolve that directory the same way (environment, then a path the user named), and ask once during onboarding whether the user has training data and where it lives. Read those two files only, to learn training days, session timing, and goals; record the training directory as `links.training_dir` in `profile.toon`. Leave every file in the training directory unchanged.

---

## `profile.toon`

```
updated: 2026-11-30
identity:
  name: Sam
  age: 41
  household: Partner and one child; cooks for three most nights
goals[2]{goal,priority}:
  More energy through the afternoon,primary
  Eat more vegetables without it feeling like a chore,secondary
routine:
  typical_day: Coffee only until 11; lunch from the work cafeteria; dinner at home around 7; snacks in the evening
  eating_out: Takeout twice a week
tastes:
  likes: Mexican and Thai food, spicy, crunchy textures, eggs
  dislikes: Mushrooms, olives, very sweet breakfasts
  cultural_or_religious: none
access:
  stores: Large supermarket weekly; corner store nearby
  budget: Moderate; wants to keep groceries about where they are
  shopping_rhythm: One big shop on Sunday, small top-ups midweek
cooking:
  weekday_minutes: 20
  weekend_minutes: 60
  skill: Comfortable with basics
  tools: Stovetop, oven, microwave, rice cooker, sheet pans
health_screen:
  conditions: Prediabetes (A1c 6.0, per physician)
  allergies_intolerances: none
  medications: Metformin
  pregnancy: not applicable
  disordered_eating_history: none
  clinician_limits: none
  last_screened: 2026-11-30
constraints[2]{item,reason,severity}:
  Sugar-sweetened beverages,Prediabetes,limit
  Monitor B12 intake and raise B12 testing with physician,Long-term metformin use,caution
scoring: on
links:
  training_dir: none
```

- `constraints`: derived from `health_screen` per `references/safety.md`, not restated from it; this is the field every menu item is checked against. `severity` is `exclude` (never in a menu, as with an allergen), `limit` (bounded, or the clinician's numeric limit stated in `reason`), or `caution` (allowed with a note or a check).
- `health_screen.clinician_limits`: any therapeutic-diet limit a clinician set, recorded in the clinician's own terms.
- `scoring`: `on` or `off`. Set to `off` whenever `disordered_eating_history` is anything other than `none`, or a disordered-eating red flag appears.
- `last_screened`: refreshed at every cycle review.

---

## `cycle.toon`

```
cycle: 3
log_period:
  start: 2026-11-02
  end: 2026-11-15
menu_period:
  start: 2026-11-16
  end: 2026-12-13
  log_during_menu: no
focus[2]:
  Add a protein and a vegetable to the first meal of the day
  Swap two weekly takeout meals for 20-minute versions at home
menu[4]{slot,option,prep_minutes,notes}:
  Breakfast,Egg and black bean tacos with salsa,10,Batch beans Sunday
  Breakfast,Greek yogurt with oats and frozen berries,3,
  Dinner,Sheet-pan chicken thighs with peppers and sweet potato,25,Oven does the work
  Dinner,Thai-style peanut tofu stir-fry over rice-cooker brown rice,20,Mushroom-free
shopping_list[3]{item,section,notes}:
  Canned black beans,Pantry,3 cans
  Frozen mixed berries,Freezer,
  Brown rice,Pantry,
```

- One active cycle at a time; the prior cycle's plan is superseded at Phase 02 of the next cycle.
- `menu` is the rotating pool the user chooses from each week, not a fixed day-by-day schedule.

---

## `log.toon`

Two sections: full-detail entries for the current cycle and compressed summaries of prior cycles.

```
entries[3]{date,time,entry,notes}:
  2026-11-03,11:15,Bagel with cream cheese and a latte,
  2026-11-03,13:00,Cafeteria burrito bowl with rice beans chicken and salsa,
  2026-11-03,21:30,Handful of chips and some cheese,Late snack
compressed[1]{cycle,date_range,summary}:
  2,2026-09-07..2026-10-31,"Plant variety moderate->high; breakfast protein most days by week 3; takeout 3->2/wk; energy dip improved; no symptoms flagged"
```

- `entries`: only the current cycle's rows, in the user's own words. No calories, labels, or weights.
- `compressed`: one row per prior cycle, written at cycle review. Preserves marker trends, adherence, flagged symptoms, and what stuck; drops individual entries.

---

## `measurements.toon`

```
entries[5]{date,metric,value}:
  2026-11-15,marker_plant_variety,moderate
  2026-11-15,marker_whole_food_share,low
  2026-11-22,checkin_energy,Better in the afternoon most days
  2026-11-22,checkin_menu_ease,Breakfast tacos easy; stir-fry too long on weeknights
  2026-11-25,weight_lb_user_reported,182
```

- Free-form `metric` names: `marker_*` for quality-marker ratings, `checkin_*` for check-in reports, and user-volunteered numbers with a descriptive name (weight, a clinician lab value).
- Small enough to read in full or filter by metric; no compression needed.
