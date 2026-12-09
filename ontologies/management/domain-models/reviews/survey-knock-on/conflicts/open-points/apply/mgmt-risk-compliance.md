---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/apply/mgmt-risk-compliance
status: draft
owner: Management Team (Governance)
---

# Open points applied: mgmt-risk-compliance (P2, P5)

## Changed

| Point | File | What changed |
|---|---|---|
| P2 | `ontologies/management/knowledge-catalog/capabilities/enterprise-risk-register.md` | Exceptions: a Product Team's own vendor risk reaches the register through the team's own risk report, with no per-vendor result produced in Enterprise risk; a Procurement result recorded on request is only an input to the aggregate view; Compliance screening on request (RC 12) stays separate. Source line added. |
| P5 | `ontologies/management/knowledge-catalog/capabilities/outside-counsel-instruction.md` | Exceptions: a financing that becomes a dispute goes to Disputes & claims, one that becomes a regulator inquiry is led by Compliance (instructing subdomain supplies facts and records); the instructing subdomain is decided by the matter and recorded for each engagement; Legal advises, does not instruct. The "stays open" line was removed from the not-settled list. Source line added. |

No change needed: `corporate-continuity-planning.md` already says supplier risk comes from Procurement and is not assessed in Enterprise risk. Specifications, contracts and tool designs of my subdomains state nothing the points change.

## Graph changes needed

None.

## Error codes needed

None.

## Context-map links implied

| Point | From | To | Message or service | Pattern |
|---|---|---|---|---|
| P2 | Management, Shared Operations (Procurement) | Management, Risk & Compliance (Enterprise risk) | Supplier risk result for the corporation's own purchases and vendors every product depends on (already open as question 3 of `corporate-continuity-planning.md`; no row exists) | Published result; owner to confirm (needs agreement from `mgmt-shared-operations`) |

The context-map wording change "a team vendor's risk back" is in the Management context map and belongs to Shared Operations' and the cartographer's pass; I did not edit it.

## Domain map

| Point | Team | Open question closed, or text that now states an old position |
|---|---|---|
| P5 | Management | Procurement row (Shared Operations) says "which subdomain instructs is open; conflict 26": close it by citing open point 5 (by the matter; New investor relations, Capital planning or Existing investor relations; one named and recorded per engagement). Disputes & claims text on a financing becoming a dispute is unchanged; add that a regulator inquiry is led by Compliance. |
| P2 | Management | Conflict 12 "still open" text in `decisions-steward-survey.md` is closed by the open-points rows already added; no domain map text of mine states the old position. |

## Other domains' files

| Point | Agent | File | What it needs |
|---|---|---|---|
| P2 | mgmt-shared-operations | `supplier-risk-and-exit-planning` entry, contract and tool design | State the scope (corporation's own purchases and vendors every product depends on), that a team's own vendor needs no Procurement result, and the on-request guidance and checklist. |
| P5 | mgmt-finance-investor-relations | financing counsel capability entries | Name the one instructing subdomain per engagement, decided by the matter; hand over to Disputes & claims on a dispute and to Compliance on an inquiry. |

## Open points

| Point | Why it could not be carried through |
|---|---|
| P2 | No context-map row carries supplier risk from Procurement to Enterprise risk; that remains open question 3 in `corporate-continuity-planning.md`, which the decision does not settle. |
| P5 | The open question on the order of instruction and the Disputes & claims to Procurement row (question 1 of `outside-counsel-instruction.md`) is not touched by this decision. |
