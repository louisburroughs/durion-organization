# Approval round 5a: policies and invariants (brief)

The Board, 15 December 2026, chose how round 5 runs:
- **Split:** 5a policies and invariants (the rules everything else follows), then 5b capability entries, then 5c specifications, one pull request each.
- **What is approved:** the meaning as written. Open questions, figures still to be set ("TBD") and notes of evidence still needed are **not approved and stay open**, as gaps did for journeys.
- **Steward:** approval names the steward as an accepted **role**, never a person: for a policy, the role the owning domain's agent names.
- **Record:** front matter `status: accepted`, `version: 1.0.0` and a new `decision` field naming the Decisions from review row.

It takes the same three steps as rounds 2 to 4b. First the owner reviews and its team consents. Then the Management agents agree for Governance. Then The Board confirms.

## What this round covers

All 110 draft policies and the 2 invariants in the four knowledge catalogs. The six engineering-principles policies (`tech:catalog/policy/engineering-principles-*`) are already accepted and are not reviewed.

For each rule, the round approves:
- its **title** and **statement** (what the rule says, its scope and its exceptions);
- its **kind** (`rule_kind`);
- its **graph nodes** (what it governs);
- its **steward role**.

For an external constraint, it also approves its **jurisdiction**: US first, then where Canada differs, each rule naming where it comes from. Sources are not re-checked this round; a source you can see is wrong is still a finding.

## Who reviews what

The agent of the domain that the rule governs reviews it. Its list is in `/tmp/claude-1000/s/594408340393/scratchpad/r5a/<agent>.md`. For each rule, the list gives the file, the kind, the graph nodes, the capabilities the rule governs, and the accountable roles of those capabilities (the steward candidates). Read each rule's file.

## What to flag

| Kind | Flag when |
| --- | --- |
| 1 | The rule contradicts a recorded decision (cite the file and the row) or an accepted node (team, domain, subdomain, capability, role, journey). |
| 2 | The graph nodes are wrong: the rule governs a capability it does not list, or lists one it does not govern (name each by id). |
| 3 | The kind is wrong. Under `pt:catalog/policy/rules-classified-by-kind` there are four kinds: an external constraint (law), an invariant, an application policy and a configurable policy. |
| 4 | Wording: unclear, says who instead of where, names a technology or vendor, or presents one country's law as universal. |
| 5 | An open point a recorded decision already settles: propose removing it, citing the decision. |
| 6 | A source that is plainly wrong or missing for a statement of law. |

Not a flag:
- an open point no decision settles;
- a figure still to be set;
- a rule you would like added.

## Steward

For **every** rule, give one steward: an accepted role id. Usually it is the accountable role of the capability the rule mainly governs. Where the rule governs several capabilities, pick the role that keeps the rule current. Never a subdomain, a domain or a person.

## How to write a finding

Write only `findings/<agent>.md` in this folder:

```
# <agent>: round 5a findings

## Stewards
| Rule id | Steward role |

## Findings
| Rule id | Kind (1-6) | Source | Proposal |
```

- *Proposal*: give exact Old and New text for wording; name ids added to or removed from `graph_nodes`; give the new kind.
- End with "No other findings: I consent to the rest."
- Keep it under 700 words.
- Write only labelled Proposals, and never invent a decision.
