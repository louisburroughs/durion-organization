---
id: pt:catalog/capability/team-decision-record
status: accepted
steward: pt:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/team-decision-record]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 4)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 20)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 8)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-055)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 6)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-039)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-048)
---

# Team decision record

Keeping a record of the team's decisions, including those taken within limits set by the Management Team, so members can find and revisit them. It is the Product Team's own record of what it has decided by consensus.

## Where it sits

Subdomain **Consensus decisions & escalation**, in the Product Team's **Management** domain (the team's own self-management, not the Management Team): "Making collective decisions by consensus. When consensus fails, Business Support can coach the team through it, advise it and facilitate ... If the team and facilitation both fail, the team's Consensus facilitator sends the matter to the Management Team for a decision and records that decision." (domain map). A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to Records management & retention, in the Business Support Team's Data Management & Security domain: "the retention rules and legal holds the team carries out on its own records".

## Roles

- **Accountable:** Consensus facilitator (`pt:role/consensus-facilitator`), described there as "running the team's consensus process, keeping the record of its decisions ... without any authority over members or decisions".
- **Contributing (graph-wide):** Catalog steward (`pt:role/catalog-steward`): "Record of the team's catalog change decisions".
- **In the bonus journey, stage 3:** Consensus facilitator and Profit participation steward (`pt:role/profit-participation-steward`).

The facilitator is accountable for the record being kept, not for the content of any decision. The decisions belong to the members.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**, with **deterministic** as a secondary mode; provider **in-house**. Reason given there: "AI can draft and index each decision record, but members must confirm it states what they actually agreed."

## Starts when

The team has reached a collective decision by consensus ([Consensus decision-making](consensus-decision-making.md), `pt:capability/consensus-decision-making`, whose entry says recording the decision "is a separate candidate capability ..., not part of this one"). In `pt:journey/bonus-structure-and-payout` this is stage 3, "Agreement of the structure and allocations by consensus": the team's agreement of its bonus structure and the split is recorded; per-member allocations are kept in Profit participation allocation's own record, never here (steward survey, Finance 4). The record also holds the team's consensus on a launch and on a product brand, readable by Marketing (Go-to-Market 10 and 12), and is the business-decision record an architecture decision record links to (Go-to-Market 20).

## Ends when

The decision is in the team's decision record, in wording confirmed as stating what the members agreed, and members can find it. The record is then kept under the retention schedule until it may be disposed of.

## Exceptions

Settled by the sources:

- **No consensus.** A matter the team has not reached consensus on is not recorded as a decision of the team ([Consensus, never voting](../invariants/consensus-not-voting.md), points 1 and 3).
- **Outcome of consensus facilitation or of an escalation.** For a hiring decision, such an outcome is input and only returns the matter to the team (decision of 5 December 2026, Management domain map, Decisions from review; Consensus decision-making contract, guarantee 8). It is therefore not recorded as a decision of the team. On every other matter, a bonus decision included, the Management Team's decision binds the team (The Board, E-2, third open register, 10 December 2026, superseding Strategy & Governance 6 and pt2-039 here); it is still the Management Team's decision, recorded as such by Deadlock escalation, and not a decision the team reached by consensus. Whether the record shows that a matter came back with the Management Team's input, or with a binding Management Team decision, stays open (open question 8). When the team reaches consensus itself after escalating, that consensus is recorded here first and the escalation is then withdrawn (fourth open register, pt4-038).
- **Wording not confirmed.** A drafted entry does not stand as the team's record until its wording has been confirmed (graph, mode reason; candidate).
- **Legal hold.** The retention schedule and legal holds reach "the records each team keeps itself"; "Records management & retention sets the rules and whoever holds the record carries them out" (Product Team domain map, Decisions from review, "How far do legal holds and the retention schedule reach?"). The decision record is not disposed of while a hold covers it.
- **What the record holds.** Every decision that binds the team, including those it receives (such as a declared emergency's binding decision), each with a stable id others can link to; a received decision is marked as received and is not the team's own consensus (steward survey, Management 7, 7 December 2026).
- **Reopening.** A recorded decision, including one found to rest on wrong information, is reopened only by the team's consensus (steward survey, Management 7).
- **A pilot invitation from the Technical Team.** The team accepts or declines an open invitation to host a pilot (`tech:capability/research-method-piloting`) by its own consensus, with no gate and no obligation; the decision is recorded here, in Team decision record, and reached in Consensus decision-making. `pt-management` names this capability as the one that records the decision, as the final set asks (open register, tech-055), and the Technical Team's `research-method-piloting` reads the acceptance or refusal from this record (open register 2, tech2-048); the hosting team keeps recordings and transcripts under `pt:capability/research-privacy-safeguards`.

Not settled; each is an open question below:

- Whether a decision has a status, and how a replaced decision points to its successor.
- How long the decision record is kept.
- What the entry for a bonus decision holds about named members (see Personal data).
- Whether the record shows that a member had a personal stake in the decision.

## Rules it depends on

No new rule is written for this capability.

- [Consensus, never voting](../invariants/consensus-not-voting.md) (`pt:catalog/invariant/consensus-not-voting`): only a decision reached by consensus is a decision of the team, so only that is recorded as one.
- Product Team domain map, Decisions from review, "How far do legal holds and the retention schedule reach?". No catalog entry states this rule yet; it belongs to Records management & retention (Business Support Team). See the Business Support glossary terms *Retention schedule* and *Legal hold* ([glossary](../../../business-support/knowledge-catalog/glossary.md)).
- In the bonus journey, the corporate rules the bonus structure must fit come from the Management Team ([Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) is the only pay rule in a catalog; it does not state bonus rules). This capability records the decision; it does not check it against those rules.

## Used by

- `pt:journey/bonus-structure-and-payout`, "Setting the bonus structure and sending bonuses for payout", stage 3, Agreement of the structure and allocations by consensus. This is the only use taken through these phases.
- `pt:journey/consensus-decision`, stage 4, Recording of the decision, which is this capability's own journey.
- More than thirty other stages in the Product Team's journeys (the journey map lists them), among them `pt:journey/profit-share-allocation` stage 4, `pt:journey/operating-budget-setting` stage 5, `pt:journey/budget-revision` stage 5, the member removal journey stage 3 and the emergency journey stage 5 ("Recording of the decisions taken"). See [`../../domain-models/journey-map.md`](../../domain-models/journey-map.md).
- Not used by `pt:journey/member-hiring`: no stage there records the decisions (review notes, `../../domain-models/reviews/member-hiring-phase-5.md`, point 6).

## Specification

[`../specifications/team-decision-record.feature`](../specifications/team-decision-record.feature)

## Contract

[`../contracts/team-decision-record.md`](../contracts/team-decision-record.md) (draft)

## Personal data

Whether an entry holds personal data depends on the decision. A bonus structure names no person. The **allocations** agreed with it may state the bonus of a named member, which is pay of a named person: personal data. No source says whether the decision record holds each member's allocation, or only the structure and a pointer to allocations held in Profit participation allocation (Finance domain), where bonus structure design sits (open question 4). The record is the team's own, held in Consensus decisions & escalation; nothing from it is stored in this repository. A member's position on a matter is not part of an entry: the record holds what the team decided.

## Open questions

1. **Revisiting and status.** Settled in part: a decision is reopened only by the team's consensus (steward survey, Management 7). Still open: whether an entry carries a status (the Business Support Team's log records "their status"; the Product Team's description does not).
2. **Who confirms the wording.** The graph's reason says "members must confirm"; the accountable candidate role is the Consensus facilitator. Whether one member, the facilitator or every member must confirm is not recorded. The specification avoids depending on the answer.
3. **Retention period.** The retention schedule reaches the team's decision record, but no period for it is recorded and the schedule's content is not in the repository. Whether a record of bonus allocations must be kept as a pay record under US or Canadian law is not sourced (notes, evidence needed).
4. Settled: **bonus allocations of named members** are not held here; the record holds only the structure and the split (steward survey, Finance 4, 7 December 2026).
5. **No context-map row carries the retention schedule or a legal hold** from Records management & retention (Business Support Team) to Consensus decisions & escalation, in either team's context map.
6. **No context-map row carries a recorded decision** from Consensus decisions & escalation to Profit participation allocation (Finance domain). The only row out of this subdomain inside the team is "team decisions" to Product roadmap & improvement.
7. Settled: **one recording, not two.** A consensus outcome is the entry in this record, as part of Consensus decision-making, with no separate recording act after consensus (conflict 8, `OUTCOME.md`, answer A, 9 December 2026). This record stays as the home of every binding decision with a stable id, including received decisions, which are no consensus act.
8. **Matters left undecided, escalated or returned with input.** Settled for received decisions: the record holds the Management Team's binding decisions in a declared emergency, marked as received (steward survey, Management 7). Settled (pt4-038): a consensus the team reaches itself after escalating is recorded here before the escalation is withdrawn. Still open: whether it shows that a matter is undecided, was taken to the Management Team, or came back with the Management Team's input (K-03; "direction" in earlier wording).
9. **A member's personal stake.** The journey's stage 3 carries the gap "How a member's own interest in a bonus allocation is handled is not stated beyond the conflict-of-interest rule." The rule comes from the Management Team (context map: "Code of conduct and conflict-of-interest rule", into the Product Team) and its content is not in a catalog. Whether the decision record shows a declared interest, or that a member stood aside, is not recorded.
10. **"Within limits set by the Management Team."** The graph description names such decisions; no source says whether the entry must state the limit the decision was taken within, or whether anyone outside the team reads the record (the context map's row "limits, contract signature, escalations" does not say).
11. Settled: **payout does not rest on the record.** Profit participation allocation sends the allocations from its own record to Payroll & benefits (steward survey, Finance 4).
12. **Role question, parked:** who holds the Consensus facilitator role, and whether it rotates, is a role question for the Management domain map's open questions.
