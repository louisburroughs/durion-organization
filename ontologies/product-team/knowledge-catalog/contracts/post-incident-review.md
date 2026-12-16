---
id: pt:catalog/contract/post-incident-review
status: accepted
steward: pt:role/incident-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/post-incident-review
graph_nodes: [pt:capability/post-incident-review]
sources:
  - pt:catalog/capability/post-incident-review
  - pt:catalog/specification/post-incident-review
  - pt:catalog/contract/incident-response
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk
  - bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 3)
---

# Post-incident review: capability contract

Promises the Product Team that a handled incident is reviewed without blame, that causes and fixes count as agreed only when the people taking part agree on them, and that the committed fixes reach Product engineering; and promises the Management Team that the team's review of a declared emergency covers its own product side and leaves the binding decisions alone. Written for `mgmt:journey/cross-team-emergency`, stage 7 ("Review and feedback into the continuity plan and risk register"); the capability's Product Team journeys were read for inputs and triggers. The capability sits in **SRE** (`pt:subdomain/sre`). The roles named are accepted (approval round 4a); the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The handled incident | What happened, what was done and that service is restored | Incident response, SRE (`pt:catalog/contract/incident-response`, guarantee 1) | *Proposed:* Open (as that contract, open question 4) | always |
| The shared incident record | What is known, decided and done in a security incident | Security operations & incident response, Business Support Team (cross-domain contract, Exposed) | Open (as that contract) | when security was involved |
| The binding decisions and the closure of a declared emergency | What was decided and that the emergency is closed and returned to the team | Enterprise risk, Management Team, through Consensus decisions & escalation (Management cross-domain contract, Exposed) | *Proposed:* Open | when the incident was part of a declared emergency. *Proposed:* Open: how closure is made known |
| *Proposed.* The drafted timeline and findings | What an AI agent has assembled and drafted | SRE (graph mode reason) | Open | always |
| The agreement of the people taking part | That they agree on the causes and on which fixes to commit to | Incident coordinator, Site reliability engineer, Product engineer; the Security incident responder in a joint review | no | always, before causes or fixes count as agreed |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The agreed findings | The causes agreed, stated without naming a member as to blame | SRE | no |
| The committed fixes | Fixes to build in the product | Product engineering (row "SRE \| Product engineering \| fixes, sandbox environments") | no |
| Lessons for the runbooks | What the runbooks should change | On-call and operating procedures, SRE (same subdomain; `pt:journey/on-call-arrangement`, stage 4) | no |
| *Proposed.* Lessons from a declared emergency | What the team learned, for the continuity plan and the risk register | Enterprise risk. Open: no context-map row from SRE (open question 1) | no |
| Lessons for the Technical Team's practices | What the incident shows about reliability methods and tooling | Incident practice guidance (`tech:capability/incident-practice-guidance`), Reliability & observability practices, Technical Team, directly as an input; not through Product Team innovation intake (Delivery Practices & Tooling 3). Context-map row "SRE \| reliability and observability practices & tooling (recovery, incident and capacity-planning practice); lessons from incidents back \| Two-way" | no |

## Preconditions

1. Before a review: the incident has been handled in Incident response (scenario "A handled incident is reviewed and the committed fixes pass to Product engineering"; made true by `pt:capability/incident-response`, guarantee 1).
2. *Proposed.* Before causes are recorded as agreed or a fix is committed: the people taking part have agreed on them (scenario "Findings drafted by AI are not the review's findings until people agree on them"; graph mode reason).

## Guarantees

1. A handled incident's causes are agreed by the people taking part, and the fixes they commit to pass to Product engineering to be built (scenario "A handled incident is reviewed and the committed fixes pass to Product engineering").
2. *Proposed.* Findings drafted by an AI agent are never recorded as agreed, and no fix is committed, until the people taking part agree (scenario "Findings drafted by AI are not the review's findings until people agree on them").
3. The findings state causes in the product and in how it is run, and name no member as to blame (scenario "The review is blameless").
4. Where security was involved, the Security incident responder takes part in the review of the product side (scenario "A security incident in the product is reviewed jointly with security operations").
5. After a declared emergency, the review covers the team's own product side and neither reviews nor changes the binding decisions made in Enterprise risk (scenario "After a declared emergency the team reviews its own product side"; Management policy, points 1 and 2).
6. Lessons from the review for reliability practice go directly to Incident practice guidance in the Technical Team as an input (scenario "Lessons for reliability practice go directly to Incident practice guidance"; Delivery Practices & Tooling 3).

It promises nothing about which incidents are reviewed, how soon after an incident, how lessons reach Enterprise risk, or whether committing to fixes is a decision of the whole team.

## Error behaviour

Codes are proposed in the notes for the team's `contracts/errors.md`, except those marked existing. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A review is to start and the incident has not been handled (precondition 1) | `pt.not-ready.incident-not-handled` | No review is opened | Finish handling the incident in Incident response |
| *Proposed.* A review or the incident it concerns is looked for and none is recorded | `pt.not-found.post-incident-review-not-found` | Nothing is changed | Check which review or incident is meant |
| *Proposed.* Causes are to be recorded as agreed, or a fix committed, before the people taking part agree (precondition 2) | `pt.not-ready.review-findings-not-agreed` | Nothing is recorded as agreed or committed (guarantee 2) | Bring the draft to the people taking part |
| A finding would name a member as to blame | `pt.not-permitted.member-named-as-to-blame` | The finding is not recorded in that form (guarantee 3) | Restate it as a cause in the product or in how it is run |
| The review is asked to review or change a binding decision of a declared emergency | `pt.not-permitted.reserved-emergency-authority-not-held-in-team` (new, this run, from Incident response) | Nothing is changed (guarantee 5) | Take the point to Enterprise risk through Consensus decisions & escalation |
| *Proposed.* Lessons from a declared emergency are to go from SRE to Enterprise risk and no context-map row carries them | `pt.undecided.emergency-lessons-handover-not-agreed` | The lessons stay in the review record | Stop and raise the open question (open question 1) |
| *Proposed.* It must be said whether committing to fixes is a decision of the team by consensus | `pt.undecided.fix-commitment-decision` | Fixes agreed by the people taking part are recorded as theirs; nothing is recorded as a team decision | Stop and raise the open question (open question 3) |
| *Proposed.* It must be said which incidents are reviewed | `pt.undecided.incidents-to-review` | Open | Stop and raise the open question (open question 4) |
| *Proposed.* Facts about a person are to be recorded with the review | `pt.undecided.personal-data-in-incident-record` (new, this run, from Incident response) | Open | Stop and raise the open question (open question 5) |

## Rules enforced

- `mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk`: guarantee 5 (points 1 and 2).
- `pt:catalog/invariant/consensus-not-voting`: applies only if committing to fixes is a decision of the team (open question 3); it shows in no precondition yet.
- Preconditions 1 and 2 and guarantees 2 and 3 rest on the graph's candidate mode and the candidate role description, not on a catalog rule.

## Related capabilities

Edges within `mgmt:journey/cross-team-emergency` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/post-incident-review` | requires | `pt:capability/incident-response` | Precondition 1 holds only because Incident response has handled the incident (its guarantee 1) |
| `mgmt:capability/emergency-declaration-and-coordination` | precedes | `pt:capability/post-incident-review` | Stage 6 (closure) before stage 7. Mere order: how closure is made known is open, so not `requires` |
| `pt:capability/post-incident-review` | parallel_with | `bss:capability/post-incident-review` | Both in stage 7; in a security incident the product side is reviewed jointly with the Security incident responder (`pt:journey/security-incident-product-side`, stage 7, "Joint post-incident review") |
| `pt:capability/post-incident-review` | precedes | `pt:capability/secure-coding` | Outside this journey: review fixes are built in a new stage of `pt:journey/security-incident-product-side`, after the joint review, through Secure coding (decisions-steward-survey, Product Development 2) |
| `pt:capability/post-incident-review` | triggers | `tech:capability/incident-practice-guidance` | Outside this journey: the review passes its findings directly to Incident practice guidance (decisions-steward-survey, Delivery Practices & Tooling 3) |
| `pt:capability/post-incident-review` | triggers | `tech:capability/release-and-roll-back-practice` | Outside this journey: a lesson from a release or roll-back incident, the same route as Delivery Practices & Tooling 3 (open register, FINAL-SET tech-075) |

Not reported: edges with `mgmt:capability/continuity-plan-exercising` and `mgmt:capability/enterprise-risk-register` (stage 7). No source shows the team's lessons reaching either (open question 1).

## Links

- Capability entry: [`../capabilities/post-incident-review.md`](../capabilities/post-incident-review.md)
- Specification: [`../specifications/post-incident-review.feature`](../specifications/post-incident-review.feature)
- Rules: [`cross-team-emergencies-declared-in-enterprise-risk`](../../../management/knowledge-catalog/policies/cross-team-emergencies-declared-in-enterprise-risk.md), [`consensus-not-voting`](../invariants/consensus-not-voting.md)
- Decisions: Product Team domain map, Decisions from review, "What is reserved to the Management Team in an emergency?".
- Cross-domain contracts it relies on: [`security-operations-incident-response-to-sre-incident-handling`](../../../business-support/knowledge-catalog/contracts/security-operations-incident-response-to-sre-incident-handling.md) (Business Support owns it); [`enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination`](../../../management/knowledge-catalog/contracts/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination.md) (Management owns it).

## Open questions

Question 1 is for the steward; the rest are parked.

1. **Lessons from a declared emergency to Enterprise risk:** no capability names a corporate review and no context-map row carries the team's lessons from SRE. Would change stage 7 of `mgmt:journey/cross-team-emergency`.
2. **Lessons to the Technical Team.** Settled (Delivery Practices & Tooling 3): they go directly to Incident practice guidance as an input. They travel on the row "SRE \| reliability and observability practices & tooling (recovery, incident and capacity-planning practice); lessons from incidents back \| Two-way".
3. **Who commits to fixes:** the people taking part, or the team by consensus.
4. **Which incidents are reviewed.**
5. **What the review record holds about people.**
