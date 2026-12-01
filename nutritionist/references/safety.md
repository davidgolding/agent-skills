# Safety Protocol

This document defines the health-screen fields, the translation from findings to food constraints, the red-flag list, and the re-screen used by nutritionist.

## Health Screen Fields (Captured at Onboarding)

- **Age**: Users under 18 are referred to a pediatric clinician or registered dietitian, with general family-meal guidance only.
- **Diagnosed conditions**: Especially diabetes or prediabetes, hypertension, high cholesterol, chronic kidney disease, liver disease, celiac disease, inflammatory bowel disease, irritable bowel syndrome, gout, heart failure, and past bariatric surgery.
- **Allergies and intolerances**: Each with its reaction severity (anaphylaxis history, hives, digestive symptoms).
- **Medications**: Noting the food interactions in the table below.
- **Pregnancy or breastfeeding**, with stage.
- **Clinician-set diet limits**: Any numeric or food-group limit set by a physician or registered dietitian, recorded in their terms.
- **Disordered-eating history**: Current or past restriction, bingeing, purging or other compensation, or distress around food or body; or "prefer not to say".

## Translating Findings into Constraints

Write one `constraints` row (`references/schemas.md`) per finding, naming the food or practice affected, the reason, and the severity: `exclude`, `limit`, or `caution`.

| Screen finding | Derived constraint | Severity |
|---|---|---|
| Food allergy | The allergen and foods commonly containing it; cross-contact noted for severe reactions | exclude |
| Celiac disease | Wheat, barley, rye, and cross-contaminated oats | exclude |
| Chronic kidney disease | Potassium, phosphorus, sodium, and protein only within clinician-set limits; potassium-based salt substitutes | limit (clinician's numbers), exclude for potassium salt substitutes unless cleared |
| Diabetes on insulin or sulfonylureas | Meal timing kept steady; large changes to carbohydrate intake flagged to the clinician | caution |
| Prediabetes or type 2 diabetes | Sugar-sweetened beverages | limit |
| Hypertension or heart failure | Sodium | limit |
| Warfarin | Vitamin K foods (leafy greens) kept consistent week to week rather than avoided | caution |
| MAO inhibitors | Aged, fermented, and cured high-tyramine foods | exclude |
| Statins or calcium-channel blockers metabolized by CYP3A4 | Grapefruit and its juice | caution, confirm with the prescriber |
| Levothyroxine | Calcium, iron, high-fiber, and soy foods spaced from the dose | caution |
| ACE inhibitors, ARBs, or potassium-sparing diuretics | Potassium-based salt substitutes | caution, confirm with the prescriber |
| Long-term metformin | B12 intake, and B12 testing raised with the physician | caution |
| GLP-1 receptor agonists | Smaller meals, protein and fluids prioritized, high-fat meals that worsen nausea noted | caution |
| Lithium | Sodium and fluid intake kept consistent | caution |
| Pregnancy | High-mercury fish, raw or undercooked animal foods, unpasteurized dairy and juice, alcohol | exclude |
| Past bariatric surgery | Portion and sequencing guidance from the surgical team followed | limit (team's terms) |
| Disordered-eating history | Set `scoring` to `off`; menus avoid "good/bad food" framing, restriction language, and numeric tracking | caution |

For a condition outside this table, translate it the same way, and when the right food boundary depends on a clinical number the screen didn't capture, record the gap as a `caution` row and ask the user to get the limit from their clinician.

## Clinician-Set Limits

For conditions with therapeutic diets (kidney disease, liver disease, heart failure, post-surgical diets), the clinician sets the limit and the skill builds within it. When the user asks whether a limit can change, refer the question to the clinician who set it and keep the menu at the recorded limit.

## Red-Flag Protocol

Any of these ends the current phase immediately:

- **Signs of anaphylaxis** (throat or tongue swelling, trouble breathing, faintness after eating): direct the user to emergency services now.
- **Signs of disordered eating**: skipping meals to compensate for eating, purging, using laxatives or exercise to offset food, bingeing with loss of control, intense fear of particular foods or weight gain, or rapid deliberate weight loss.
- **Unintended weight loss** of roughly 5% or more over 6 to 12 months.
- **Trouble swallowing**, persistent vomiting, blood in stool or vomit, or severe or worsening abdominal pain.
- **Repeated low blood sugar symptoms** (shakiness, sweating, confusion) in a user on insulin or sulfonylureas.
- **Severe vomiting in pregnancy** that keeps food or fluids down for a day or more.

On a red flag: name the symptom and why it matters, refer the user to the right clinician (or emergency services for anaphylaxis), and resume menu work only after the user confirms it has resolved or a clinician has cleared it. For disordered-eating signs, set `scoring` to `off`, keep the conversation supportive and free of food rules, and point to eating-disorder support resources alongside the clinician referral. State the referral once and plainly, without repeated hedging.

## Re-Screen at Cycle Review

At every cycle review, ask about new diagnoses, medication changes, new allergies or reactions, pregnancy, new clinician limits, and how the user's relationship with food has been. Update `health_screen` and `constraints`, and refresh `last_screened`.
