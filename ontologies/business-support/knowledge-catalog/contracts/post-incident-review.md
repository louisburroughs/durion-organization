---
id: bss:catalog/contract/post-incident-review
status: accepted
steward: bss:role/security-incident-responder
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/post-incident-review
graph_nodes: [bss:capability/post-incident-review]
sources:
  - bss:catalog/capability/post-incident-review
  - bss:catalog/specification/post-incident-review
  - bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
  - bss:catalog/contract/security-incident-response
  - bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling
  - mgmt:catalog/contract/emergency-declaration-and-coordination
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
---

# Post-incident review: capability contract

Promises Security policy & risk and the affected team that each security incident is reviewed once it is contained and recovered, that findings are relied on only after the Security incident responder has approved them with the affected team, and that approved lessons are handed to Security policy & risk for policy and risk assessment and to the team as advice on its practice; the review changes no policy and decides no team's practice. Written for one journey: *Declaring and coordinating an emergency* (`mgmt:journey/cross-team-emergency`, stage 7). The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The incident record | What is known, decided and done in the security incident, including that it is contained and recovered | Security operations & incident response (Security incident response, same subdomain) | Open: yes where it names people affected or accounts compromised; held in Security operations & incident response | always |
| The record of the referral and of what came back | For an incident referred to the Management Team: the declaration, binding decisions and closure received | Security operations & incident response (Security incident escalation, same subdomain) | Open | when the incident was referred |
| The product side of the incident | What the Product Team saw and did in its product | Product Team, Incident coordinator (`pt:role/incident-coordinator`), through the row "incident handling" | Open | for a product incident |
| The approval of the findings | That the Security incident responder approves the findings, with the affected team | Security incident responder | no | before any lesson is handed on |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The draft findings, awaiting approval | The timeline, the findings and the lessons as AI drafted them | Security incident responder | Open (as the incident record) |
| *Proposed.* The post-incident review record | The approved findings and lessons, and the record of the approval | Held in Security operations & incident response | Open (open question 4) |
| Lessons for policy and risk | Approved lessons that bear on security policy or security risk assessment | Security policy & risk, Security risk architect (graph relation; same domain) | no |
| Lessons for the team's practice | Approved lessons that bear on how the affected team works, as advice | The affected team: for a Product Team, SRE (row "incident handling") | no |
| *Proposed.* Lessons for the continuity plan and the risk register | Open: no row carries them (open question 2) | Open: Enterprise risk (journey outcome) | no |

## Preconditions

1. The security incident is recorded and has been contained and recovered (scenario "Each security incident is reviewed after it is contained and recovered", Given; graph description "afterwards").
2. For a product incident: the Product Team's Incident coordinator takes part (scenario "A product incident is reviewed jointly with the Product Team").
3. To hand on any lesson: the Security incident responder has approved the findings with the affected team (scenarios "Approved lessons for policy and risk go to Security policy & risk", "Lessons for a team's practice are advice the team decides on", "Findings that are not approved are not passed on").
4. *Proposed.* To read a review: it is recorded (*Proposed* shape).

## Guarantees

1. Each security incident is reviewed after it is contained and recovered; *Proposed:* AI builds the timeline and drafts findings and lessons, and nothing drafted is relied on until the Security incident responder approves it with the affected team ("Each security incident is reviewed after it is contained and recovered"; graph mode reason).
2. Approved lessons that bear on policy or risk assessment are handed to Security policy & risk; the review changes no policy itself ("Approved lessons for policy and risk go to Security policy & risk"; graph relation; context-map row "security policies").
3. Approved lessons that bear on a team's practice are given to the team as advice; the team decides its own practice ("Lessons for a team's practice are advice the team decides on"; domain map, team description).
4. A product incident is reviewed jointly with the Product Team's Incident coordinator; the product side stays in the Product Team's own review ("A product incident is reviewed jointly with the Product Team"; `pt:journey/security-incident-product-side`, stage 7).
5. *Proposed.* Findings that are not approved pass to no one ("Findings that are not approved are not passed on").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The incident to be reviewed is not recorded | `bss.not-found.no-security-incident-recorded` (existing) | Nothing is reviewed | Checks which incident is meant |
| A review is asked for before the incident is contained and recovered | `bss.not-ready.security-incident-not-yet-recovered` (new) | Nothing is drafted as findings (precondition 1) | Waits for recovery in Security incident response |
| *Proposed.* A lesson is to be handed on before the findings are approved | `bss.not-ready.post-incident-findings-not-approved` (new) | Nothing is handed on (guarantee 5) | Has the Security incident responder review the findings |
| *Proposed.* The Security incident responder does not approve the draft findings | `bss.declined.post-incident-findings-not-approved` (new) | Nothing is handed on (guarantee 5) | Redrafts the findings, or closes the review without lessons |
| The review is asked to change a security policy | `bss.declined.review-changes-no-policy` (new) | No policy is changed (guarantee 2) | Takes the lesson to Security policy & risk |
| The review is asked to set or change a team's practice | `bss.declined.team-practice-stays-with-team` (new) | Nothing is imposed on the team (guarantee 3) | The team decides, with the lesson as advice |
| *Proposed.* Lessons are to reach the continuity plan or the risk register and no route is agreed | `bss.undecided.post-incident-lessons-to-enterprise-risk-route` (new) | The lessons are kept in the review record; nothing is sent over an assumed link | Stops and raises the open question (entry, open question 2) |
| *Proposed.* The review is to cover the Management Team's coordination of a declared emergency | `bss.undecided.declared-emergency-corporate-review` (new) | The review covers the security incident only | Stops and raises the open question (entry, open question 1) |
| *Proposed.* A review asked for does not exist | `bss.not-found.no-post-incident-review-recorded` (new) | Nothing is changed | Checks which review is meant |

## Rules enforced

- `bss:catalog/policy/security-incidents-coordinated-below-declared-emergency`: the review covers the security incident Business Support handles; the declared emergency's coordination is not reviewed here (the `undecided.declared-emergency-corporate-review` error).
- *Proposed.* The graph's mode (AI-led and human-approved, candidate): guarantees 1 and 5 and the `not-ready` and `declined` approval errors.
- Guarantee 3 rests on the Business Support team description (advises and enables rather than gates) and the context-map design rules, not on a catalog policy.

## Related capabilities

Edges to capabilities of `mgmt:journey/cross-team-emergency` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Emergency declaration and coordination (`mgmt:capability/emergency-declaration-and-coordination`) | precedes | Post-incident review | Stage 6 (closure) before stage 7. Mere order: Enterprise risk closes the emergency (steward survey Risk & Compliance 1; open register mgmt-099), and the review rests on the incident's recovery, not on the closure |
| Post-incident review | parallel_with | Post-incident review (Product Team) (`pt:capability/post-incident-review`) | "Joint post-incident review" (`pt:journey/security-incident-product-side`, stage 7); both at stage 7 here and in `bss:journey/security-incident-response` |

Not reported as edges: Enterprise risk register and Continuity plan exercising share stage 7, but no row or source carries lessons from this review to them (entry, open question 2).

## Links

- Capability entry: [`../capabilities/post-incident-review.md`](../capabilities/post-incident-review.md)
- Specification: [`../specifications/post-incident-review.feature`](../specifications/post-incident-review.feature)
- Rules: [`../policies/security-incidents-coordinated-below-declared-emergency.md`](../policies/security-incidents-coordinated-below-declared-emergency.md)
- Decisions: Business Support domain map, Decisions from review, "Does Business Support lead emergencies that cross teams?"
- Cross-domain contracts it relies on: [`security-operations-incident-response-to-sre-incident-handling`](security-operations-incident-response-to-sre-incident-handling.md), which does not yet list lessons among what it exposes (open question 5). The hand-over to Security policy & risk links two subdomains of one domain; no cross-domain contract is needed.

## Open questions

1. Whether a corporate review of a declared emergency exists, and where it sits (entry, open question 1).
2. How lessons reach the continuity plan and the risk register (entry, open question 2).
3. What "with the affected team" requires (entry, open question 3).
4. What the review record holds about people, who may read it and how long it is kept (entry, open question 4).
5. Lessons to a Product Team are not listed in the "incident handling" cross-domain contract; the Technical Team and corporate systems have no row (entry, open question 5).
6. Any legal duty to review a security incident or keep its record, US and Canada: no source in the RAG (entry, open question 6).
