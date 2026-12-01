# Cycle Protocol

This document defines cycle planning, the diet-quality markers, and the menu-building rules used by nutritionist.

## Cycle Plan

Each cycle has a logging period, a menu period, and a review. At cycle start, ask the user for:

- **Logging period length**: default two weeks. One week is the shortest that captures a weekday and weekend rhythm.
- **Menu period length**: default four weeks.
- **Logging during the menu period**: default no; brief weekly check-ins run either way.

Record the agreed plan in `cycle.toon`. When a user stops logging partway, analyze what exists once it covers at least five days, and say which days are missing.

## Diet-Quality Markers

Rate each marker `low`, `moderate`, or `high` from the plain-language log, counting meals and foods rather than estimating grams. Coarse ratings are deliberate: plain-language entries support pattern judgments, and finer numbers would claim precision the log doesn't hold. Skip this section entirely when `scoring` is `off`.

| Marker | What it reads from the log | Evidence anchor |
|---|---|---|
| Plant variety | Distinct vegetables, fruits, legumes, whole grains, nuts, and seeds across a week | `evidence/dietary_patterns.md` |
| Vegetables and fruit | Share of meals that include either | `evidence/dietary_patterns.md` |
| Fiber sources | How often legumes, whole grains, nuts, or seeds appear | `evidence/nutrients.md` |
| Whole-food share | Share of meals built mostly from minimally processed foods versus ready-made ultra-processed products | `evidence/dietary_patterns.md`, with its contested-register caveat |
| Protein spread | How many main meals include a protein source | `evidence/nutrients.md` |
| Sugary drinks | How often sugar-sweetened beverages appear | `evidence/nutrients.md` |
| Meal regularity | How consistent meal timing is across days, and long gaps followed by large evening intake | `evidence/dietary_patterns.md` |

After rating, name the two or three changes most likely to matter for this user's goals, ranked by evidence strength and by how easily they fit the user's routine. A change that is well supported but impractical for this user ranks below one that is well supported and easy.

## Check-ins

During the menu period, run a brief check-in about weekly, one question per turn: energy, hunger and fullness, digestion, sleep, and how easy the menu has been to follow. Record each answer as a `checkin_*` row. Adjust the menu between check-ins only when the user asks or a meal clearly isn't working.

## Building the Menu

1. **Start from the log**: Keep the meals the user already eats that score well, and adapt those that don't by changing one element (add a vegetable, swap refined for whole grain, add a protein) before proposing new dishes.
2. **Fit the constraints**: Check every item against `constraints`; an `exclude` item never appears, a `limit` item stays within its stated bound, and a `caution` item carries its note.
3. **Fit the life**: Match each meal's prep time to the user's weekday or weekend minutes, use only the tools on hand, draw ingredients from the stores the user uses, and keep the shopping list within the budget direction. Favor ingredients that serve several meals, and batch steps that fit the user's shopping rhythm.
4. **Fit the tastes**: Use the user's cuisines and flavors; leave out disliked foods.
5. **Fit training days**: When personal-trainer data is linked, place a protein-and-carbohydrate meal or snack within a few hours after training sessions and keep pre-session meals light, using the program's days and times.
6. **Size the pool**: Offer roughly three to five options per main meal slot and a few snacks, enough to rotate without decision fatigue.
7. **Express it in food**: State the menu as meals and ingredients. Keep calorie counts, macro targets, and portion weights out of the menu; describe portions in plain terms (a palm of chicken, half the plate vegetables) only when the user asks.
8. **Recipes on request**: When the user asks for a recipe, give ingredients in shopping terms, steps sized to their tools and time, and a storage note for leftovers.

## Comparing Cycles

At review, compare marker ratings and check-in reports with the prior cycle's compressed row. Report what moved, what stuck, and which menu items the user kept eating, and carry the items that stuck into the next menu.
