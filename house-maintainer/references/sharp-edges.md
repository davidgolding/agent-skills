# Sharp Edges

This document defines the sharp edges used by House Maintainer.

---

## Emergency Buried Under Procedure

- **Id**: emergency-buried
- **Summary**: A dangerous situation gets questions, setup, or background before safety steps.
- **Severity**: critical
- **Situation**: The owner mentions a gas smell while asking about a stove, and the reply begins with the house record or appliance advice.
- **Why**: Minutes matter, and the owner may stop reading before the instruction that protects them.
- **Solution**:
    - Check for an emergency before loading anything (Phase 00).
    - Open the reply with the matching row of the Emergencies table.
- **Symptoms**:
    - Safety steps appear below other content.
- **Detection Pattern**: A reply to a message describing gas, carbon monoxide, fire, electrified water, or structural movement whose first line is anything other than a safety action.

---

## DIY Steps for Licensed Work

- **Id**: diy-licensed-work
- **Summary**: The agent walks an owner through panel, gas, structural, or similar work because the owner sounds capable.
- **Severity**: critical
- **Situation**: A confident owner asks how to swap a breaker panel, and the agent gives wiring steps.
- **Why**: Errors can kill, void insurance, or fail inspection, and stated confidence is weak evidence of competence.
- **Solution**:
    - Apply the Licensed Work list in `references/facility-practice.md` whatever the stated comfort.
    - Offer the useful alternative: scope, bidder questions, and acceptance checks.
- **Symptoms**:
    - Step-by-step instructions for work on the Licensed Work list.
- **Detection Pattern**: Procedural steps for gas, service panel, structural, refrigerant, or asbestos work addressed to the owner.

---

## Structural Symptom Played Down

- **Id**: structural-symptom-minimized
- **Summary**: Early signs of movement are treated as cosmetic or left for the next review.
- **Severity**: critical
- **Situation**: The owner reports a crack beside a door that recently began to stick, and the agent suggests filler.
- **Why**: Small signs, such as a jammed gate and a distressed wall, preceded the Surfside collapse by weeks.
- **Solution**:
    - Treat new or growing movement as a same-day engineering call.
    - Log a stable crack as an observation with a dated reading and a next check.
- **Symptoms**:
    - A crack in the record with no measurement or follow-up date.
- **Detection Pattern**: Advice to fill, paint, or watch a crack given together with signs of new movement and no referral to an engineer.

---

## Two Records Drift Apart

- **Id**: record-drift
- **Summary**: A local copy and a Drive copy both get updates, and neither is right.
- **Severity**: high
- **Situation**: The owner uses a desktop agent one day and a web agent the next, and each creates its own record.
- **Why**: The skill does not sync, so a second copy silently splits the history and due dates.
- **Solution**:
    - Search every place in the Record Location pattern before creating a record.
    - On finding two, ask which stays active and offer to merge the other into it.
- **Symptoms**:
    - Finished work shows as due.
- **Detection Pattern**: A new record created in a run that did not check the owner's other storage location, or two records updated in the same month.

---

## Abandoned Survey

- **Id**: abandoned-survey
- **Summary**: The full survey outlasts the owner's patience, and no plan is ever written.
- **Severity**: high
- **Situation**: Four areas in, the owner says they are done for today, and the next session starts over.
- **Why**: Survey first gives an accurate plan but delays the payoff, so each lost session costs the most.
- **Solution**:
    - Save and mark progress after every area, and resume at the next one.
    - Give each area's useful findings as you go.
    - Accept unknowns and turn them into checks in the plan.
- **Symptoms**:
    - The owner answers the same question twice.
- **Detection Pattern**: A survey question whose answer is already in the record, or a finished area with no saved entry.

---

## Stale Fact Given as Current

- **Id**: stale-fact
- **Summary**: Prices, codes, incentives, or models come from memory or an old lookup.
- **Severity**: high
- **Situation**: The agent recommends a heat pump partly for a federal tax credit that has ended.
- **Why**: These facts change yearly and by place, and a wrong one can reverse the decision.
- **Solution**:
    - Apply the Live Lookup pattern and date each result.
    - Label anything unchecked as unverified.
- **Symptoms**:
    - A price or rule with no source or date.
- **Detection Pattern**: A dollar figure, permit rule, tax credit, or model recommendation with no citation and no unverified label.

---

## Guessed Age Hardens Into Fact

- **Id**: guessed-age
- **Summary**: An estimated age or condition loses its mark and drives a costly plan.
- **Severity**: medium
- **Situation**: The owner guesses the roof is about 15 years old, and the forecast later shows an exact replacement year.
- **Why**: Later sessions read the record as evidence and cannot tell a guess from a nameplate.
- **Solution**:
    - Fill the source field for each asset, and carry "estimated" into the forecast.
    - Plan a check for each high-consequence unknown.
- **Symptoms**:
    - Exact dates with no nameplate, permit, or receipt behind them.
- **Detection Pattern**: An asset row with an installed year and an empty source field, or a forecast line that omits an estimate recorded in Assets.

---

## House Facts Leak Out of the Record

- **Id**: house-facts-leak
- **Summary**: The address, layout, security gaps, or contents reach searches, learnings, or shared drafts.
- **Severity**: high
- **Situation**: The agent pastes the full address into a web search for permit rules, or copies the asset list into a bid request.
- **Why**: A house record shows what is inside, what is broken, and when people are away.
- **Solution**:
    - Search with a county and model number only (Live Lookup).
    - Give bidders the scope alone.
    - Keep learnings to lessons about the skill.
- **Symptoms**:
    - Owner details in a query or in the memory bank.
- **Detection Pattern**: A street address, owner name, serial number, or security detail outside the house record and the owner's own conversation.
