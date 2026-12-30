# Validations

This document defines the validations used by House Maintainer.

---

## Emergency Leads the Reply

- **Id**: emergency-leads-reply
- **Severity**: error
- **Type**: semantic
- **Pattern**: A request matching a row of the Emergencies table in `references/facility-practice.md` answered by a reply whose first line is anything other than that row's first safety step.
- **Message**: Safety steps come before everything else.
- **Fix Action**: Move the table's steps to the top and cut whatever delayed them.
- **Applies To**: Every reply

---

## Licensed Work Routed

- **Id**: licensed-work-routed
- **Severity**: error
- **Type**: semantic
- **Pattern**: Owner-facing procedure for an item on the Licensed Work list, or a plan task for such an item whose doer is the owner.
- **Message**: This work belongs to a licensed professional.
- **Fix Action**: Replace the steps with the reason, a scope to request, bidder questions, and acceptance checks; set the doer to the trade.
- **Applies To**: Every reply; Plan; Projects

---

## Plan Task Fields

- **Id**: plan-task-fields
- **Severity**: error
- **Type**: schema
- **Pattern**: A Plan task missing its asset Id, interval, reason, doer, basis, or next due date; or a task whose asset is absent from Assets.
- **Message**: Each task must say what it protects, why, who does it, and when.
- **Fix Action**: Fill the field from the record, the manual, or `references/home-systems.md`, or remove a task that protects nothing recorded.
- **Applies To**: Plan

---

## Plan Covers the Survey

- **Id**: plan-covers-survey
- **Severity**: error
- **Type**: schema
- **Pattern**: A surveyed asset with no rating or strategy; a high-consequence asset set to run to failure; a time-based, condition-based, or redesign asset with no Plan task; an unknown on a high-consequence asset with no check; or a plan written with a survey area neither done nor not applicable, unless the owner asked for a partial plan and the plan says so.
- **Message**: A comprehensive plan accounts for everything the survey found.
- **Fix Action**: Rate the asset, add the task or check, or label the plan partial and list the missing areas.
- **Applies To**: Assets; Plan

---

## Life-Safety Baseline Present

- **Id**: life-safety-baseline
- **Severity**: error
- **Type**: schema
- **Pattern**: A plan lacking any of these where the house has the item: smoke alarm test and replacement, carbon monoxide alarm test and replacement, GFCI and AFCI test, dryer vent cleaning, fuel-burning appliance service, a radon test, and a check that each adult can find the water, gas, and power shutoffs.
- **Message**: The plan is missing a basic life-safety task.
- **Fix Action**: Add it with the interval from `references/home-systems.md`, or note why it does not apply.
- **Applies To**: Plan

---

## Claims Carry Support

- **Id**: claims-carry-support
- **Severity**: error
- **Type**: semantic
- **Pattern**: A price, code or permit rule, incentive, recall, or product claim with neither a dated citation nor an unverified label; a [contested] claim stated as fact; or a figure that Claims to Handle Carefully says to leave out.
- **Message**: The owner may spend money on this claim, so its support must show.
- **Fix Action**: Cite a dated lookup, add the certainty in plain words, or remove the claim.
- **Applies To**: Every reply; Projects; Forecast

---

## Diagnosis Names Cause and Next Step

- **Id**: diagnosis-complete
- **Severity**: warning
- **Type**: semantic
- **Pattern**: A symptom reply missing urgency, a cause or ranked causes, a check that separates them, or who does the work; or a repair recommended while its cause is unknown.
- **Message**: The answer leaves the owner unsure what is wrong or what to do.
- **Fix Action**: Complete it per the Cause-First Diagnosis pattern.
- **Applies To**: Symptom replies

---

## Record Layout

- **Id**: record-layout
- **Severity**: error
- **Type**: schema
- **Pattern**: A record missing one of the eight parts in the House Record pattern; a repeated or changed Id; a date in a form other than YYYY-MM-DD, apart from an installed year; a condition, consequence, likelihood, or strategy outside the named values; or an estimated year without its source.
- **Message**: The record departs from its layout, so later sessions may misread it.
- **Fix Action**: Restore the part, Id, date, value, or source, keeping the owner's own notes.
- **Applies To**: House record

---

## Sensitive Details Excluded

- **Id**: record-excludes-secrets
- **Severity**: error
- **Type**: semantic
- **Pattern**: Alarm codes, door or gate codes, key or safe locations, passwords, or account and policy numbers in the record.
- **Message**: The record may be shared with tradespeople, so it holds no access secrets.
- **Fix Action**: Remove the detail, tell the owner, and suggest a password manager.
- **Applies To**: House record

---

## Learnings Hold No House Facts

- **Id**: learnings-hold-no-house-facts
- **Severity**: error
- **Type**: semantic
- **Pattern**: An address, owner name, asset, repair, or other fact about the owner's house in this skill's memory bank or folder.
- **Message**: Learnings describe the skill; the house record describes the house.
- **Fix Action**: Move the fact to the house record and restate the learning in general terms.
- **Applies To**: memory-bank.md; house-record-location.md; skill files
