# Final check by bss-data-management-security (Privacy & data protection) on DRAFT v0.5.0

Status: proposal, not a decision. Focus: can any remaining sign point to one person? Earlier check: `bss-data-management-security.md`. Jurisdiction: no US federal small-count rule is cited; state employee-data law stays open (members' states not recorded).

## Position: OBJECT on two points, agree on the rest

My earlier points are applied: the five-part privacy rule, the dropped TMLU counts, yes/no only, a quarterly calendar, role never named, the hiring deadlock as a fact only. Business Support's history stays steps only. I agree with all of that.

### Objection 1: the leaving-rate signal contradicts privacy rule 3

Rule 3 reports nothing in a period in which a member joined or left. Section 3 makes "members leaving the team by their own choice, or asking to move" a signal. A period with a leaver is exactly the period the rule blanks. As drafted, either the signal never fires or the rule is broken.

In a small team, one leaver or one request to move is one person by definition, and a "yes" shows who. Asking to move is especially sensitive, because it exposes a member's wish before the team or the member has said anything.

Would change my mind: one of these.
- (a) Report the leaving signal only as a trailing 12-month rate for teams at or above the minimum size, and as an exception to rule 3. Show it as a yes/no against the company's rate. Never show a count, and never report "asking to move" at all, only completed departures.
- (b) Drop the leaving rate from the "clearly unhealthy" signals. The other signals remain: the well-being flag, complaints, and conduct escalations.

My recommendation is (a). This needs `mgmt-human-resources` and The Board's setting of the minimum size.

### Objection 2: "one upheld complaint" is a one-person signal

"Clearly" means two signals, or one upheld complaint. Rule 1 turns a count of 1 into yes/no, but the trigger itself is "an upheld complaint exists". In a small team that tells the Management Team that one named kind of matter was upheld, and the members can guess the complainant and the respondent.

Would change my mind: any of these.
- (a) Below the minimum team size, an upheld complaint is not passed to the team-health view at all. It stays on Human Resources' own route, which already acts on it.
- (b) Above the minimum size, the view shows only "clearly unhealthy: yes", with no sign of which signal caused it.
- (c) The draft says a team review never receives a complaint's content. Add that it also never receives the complaint's date, category or outcome.

### Smaller points, to fix in wording (no objection if done)

1. **Yearly review of member agreements.** Say that "not held" means not held for the team as a whole, and that it is reported only at a fixed point in the year. A new member's first review is not due, so a joiner never turns it to "no". The answer to the question left in section 7 is this: as a team-level yes/no, it points to one person only if it is allowed to be per member. Forbid that. In a team under the minimum size, report it to the team only.
2. **Well-being flag.** The flag is aggregate by design. Confirm with `mgmt-human-resources` that it is not computed for a team below the minimum size, since a flag in a team of 3 is nearly always one person.
3. **Decisions "by one member outside a role".** Keep it as a share of decisions, and apply it only at or above the minimum size.
4. **Responsibility coverage and "not all members invited".** Both already fall under rule 1. Add that the planned-cover exclusion is never itself reported, because it shows an absence.
5. **Minimum size.** 5 is still my suggestion, not a researched figure. The Board sets it.

## Related agents

Consistent with `mgmt-human-resources` (not yet checked), so the two objections need that agent's agreement. Consistent with `bss-coaching-advice`: coaching is never read.

## Cross-team conflicts

None new. The rule 3 versus leaving-signal clash is inside the draft. It changes a specification's outcome (the inputs of `team-failure-determination.feature`) and nothing else.

## Open questions

- The minimum team size (The Board).
- State law on employee data (which states the members live in).
- Whether HR can pass the leaving rate at team level without naming a person (`mgmt-human-resources`).
