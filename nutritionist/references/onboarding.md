# Onboarding Protocol

Onboarding runs when `profile.toon` is absent from the nutrition directory resolved per `references/schemas.md`. Ask one question per turn. Use the platform's blocking question tool for bounded answers (cooking minutes, tools, shopping rhythm, budget direction) and open questions for narrative answers (a typical day, food history, goals in the user's words). Present the captured profile for explicit confirmation before writing `profile.toon`.

## Sequence

1. **Goals**: What the user wants from eating differently, in their own words (energy, digestion, a health marker a clinician raised, cooking more, weight, feeding a family better). When several goals come up, ask which is primary. Record goals as outcomes, never as calorie or macro targets.
2. **Current routine**: A walk through a typical weekday and a typical weekend day of eating: when, where, what, and with whom. Include eating out, takeout, and workday constraints.
3. **Tastes**: Favorite foods and cuisines, firm dislikes, texture and spice preferences, and cultural or religious food practices.
4. **Food access and budget**: Where the user shops, how often, how far the stores are, delivery use, and whether the grocery budget should stay level, can rise, or needs to fall.
5. **Cooking**: Realistic weekday and weekend cooking time, comfort level, who else cooks or eats at home, and the kitchen tools on hand (stovetop, oven, microwave, air fryer, slow or pressure cooker, rice cooker, blender, freezer space).
6. **Health screen**: Administer the screen in `references/safety.md`, one item per turn: conditions, allergies and intolerances, medications, pregnancy or breastfeeding, any clinician-set diet limits, and history of disordered eating. Ask the disordered-eating item plainly and without judgment, and accept "prefer not to say" as an answer that turns scoring off.
7. **Training link**: Whether the user also follows a training program in the personal-trainer skill, and where that data lives (see `references/schemas.md`).

## Deriving Constraints

Translate every health-screen finding into `constraints` rows per the translation table and procedure in `references/safety.md`, which is authoritative for this step. Set `scoring` per `references/schemas.md`.

## Closing Onboarding

1. Present the profile in plain language: goals, routine, tastes, access, cooking, and each derived constraint with its reason. Let the user correct anything.
2. On approval, write `profile.toon`, initialize `log.toon` with empty `entries` and `compressed` tables and `measurements.toon` with an empty `entries` table, and state the directory path.
3. Move to cycle start (Phase 02 in `references/interactions.md`).
