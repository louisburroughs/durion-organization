---
id: pt:catalog/contract/on-call-and-operating-procedures
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/on-call-and-operating-procedures
graph_nodes: [pt:capability/on-call-and-operating-procedures]
sources:
  - pt:catalog/capability/on-call-and-operating-procedures
  - pt:catalog/specification/on-call-and-operating-procedures
  - pt:catalog/contract/product-handover
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 14)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 15)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-049)
---

# On-call and operating procedures: capability contract

Promises a Product Team's members that nobody is on call for the product who has not agreed to it, and promises whoever answers for the product (the team's own members on call, or a receiving team after a transfer) that the runbooks they work from are ones the accountable role has approved. Written for `pt:journey/product-transfer`, stage 3 ("Transfer of operation and access"); the capability's other journeys were read for inputs and triggers only. The capability sits in **SRE** (`pt:subdomain/sre`). It is a draft of a candidate capability; all roles named are candidates, and the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The members' agreement on who is on call | That named members have agreed among themselves to take on on-call duty for the product | The team's members (graph mode reason) | yes: which member has agreed to be on call. Held in Responsibilities & TMLUs | always, before on-call duty is recorded |
| A drafted or updated runbook | The steps for running the product and for handling an incident | SRE; Incident coordinator (incident coordination steps); Delivery engineer (deployment and infrastructure operations) | no | when a runbook is written or changed |
| The approval of the runbook | That the accountable role approves or declines the draft | Site reliability engineer | no | always, before a draft is a runbook worked from |
| Incident and reliability practices | Offered practice; the runbook practice comes from Reliability practice guidance, to which Incident practice guidance points (Delivery Practices & Tooling 2) | Reliability & observability practices, Technical Team (graph edge), on the row to be renamed "reliability and observability practices & tooling" (Delivery Practices & Tooling 1) | no | when the team chooses: offered, not imposed |
| The Management Team's decision on a transfer | That the product is to be transferred, and to whom | Through Product handover (`pt:catalog/contract/product-handover`, precondition 1). No context-map row carries it to SRE | no | when a product is transferred |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The on-call arrangement | Who has taken on on-call duty for the product | The team's members; Responsibilities & TMLUs (graph edge: the record of who has taken on on-call duty). Open: no context-map row carries it (open question 4) | yes: which member is on call. Held in Responsibilities & TMLUs |
| The approved runbooks | The runbooks the members on call work from | SRE; the members on call | no |
| The approved runbooks, for a handover | The product's running procedures | Product handover, in Product succession & continuity (`pt:catalog/contract/product-handover`, input "Operational knowledge and running procedures"). Open: no context-map row carries it (open question 4) | no |

## Preconditions

1. To record on-call duty: the member concerned has agreed to take it on (specification, scenarios "On-call duty is taken on by agreement among the members and recorded" and "On-call duty is not placed on a member who has not agreed"; rests on the graph's mode reason).
2. Before a draft is a runbook worked from: the Site reliability engineer has approved it (scenario "A drafted runbook is not worked from until the Site reliability engineer has approved it"; candidate mode).
3. To pass runbooks on for a transfer: the Management Team has decided to transfer the product (scenario "The approved runbooks pass to the receiving team when a product is transferred"; made true as `pt:catalog/contract/product-handover`, precondition 1).

## Guarantees

1. Every member recorded as on call for the product agreed to take the duty on, and who has taken it on is on record in Responsibilities & TMLUs (scenario "On-call duty is taken on by agreement among the members and recorded").
2. On-call duty is never placed on a member who has not agreed: not by another member, not by an AI agent, and not by a transfer decision (scenarios "On-call duty is not placed on a member who has not agreed" and "Members of the receiving team take on on-call duty by their own agreement").
3. A draft is never among the runbooks worked from, and is never passed on as a runbook, before the Site reliability engineer has approved it (scenarios "A drafted runbook is not worked from until the Site reliability engineer has approved it" and "The approved runbooks pass to the receiving team when a product is transferred").
4. When a product is transferred, the approved runbooks are at hand for the handover as the product's running procedures (scenario "The approved runbooks pass to the receiving team when a product is transferred").
5. It decides no transfer, chooses no receiver, moves no member and sets no commitment in a TMLU (capability entry, Rules it depends on; `pt:catalog/contract/product-handover`, guarantees 1, 4 and 5; no scenario).
6. During a transfer both teams hold on-call duty for an overlap: the handing-over team's recorded arrangement stands while members of the receiving team take on duty by their own agreement, and the handover requires receiving members on call (Product Evolution 14 and 15; no scenario). Guarantee 2 holds for both teams. The overlap ends when the receiving team has carried one full on-call rotation alone without calling the handing-over team, and at the latest 30 days after the hand-over is confirmed (third open register, P-54, pt3-059, 10 December 2026; *draft*, no scenario yet).

It promises nothing about the hours on-call covers, how quickly a member on call answers, or how duty rotates or is compensated (open questions 2 and 3).

## Error behaviour

Codes are proposed in the notes for the team's `contracts/errors.md`. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| On-call duty is to be recorded for a member who has not agreed to take it on (precondition 1) | `pt.not-permitted.on-call-duty-without-members-agreement` | The member is not recorded as on call (guarantee 2) | Have the members agree among themselves who is on call |
| A runbook is asked for, or is to be passed on, and only a draft exists that the Site reliability engineer has not approved (precondition 2) | `pt.not-ready.runbook-not-approved` | The draft is not given as a runbook (guarantee 3) | Take the draft to the Site reliability engineer |
| The Site reliability engineer declines a drafted runbook | `pt.declined.runbook-not-accepted` | The draft does not stand; an earlier approved runbook is unchanged | Change the draft and propose it again |
| An on-call arrangement or a runbook is looked for and none exists for the product | `pt.not-found.on-call-arrangement-or-runbook-not-found` | Nothing is returned | Have the arrangement made or the runbook written |
| Runbooks are asked for to hand a product over and the Management Team has not decided a transfer, arranged cover or begun a rebuild (precondition 3) | `pt.not-ready.product-handover-not-decided` (existing) | Nothing is passed on for a handover | Wait for the Management Team's decision |
| No member agrees to take on on-call duty for the product | `pt.undecided.nobody-takes-on-call-duty` | Open: nobody is recorded as on call (guarantee 2) | Stop and raise the open question (open question 2) |
| It must be said what hours on-call covers, how quickly a member answers, how duty rotates, or how it is compensated or balanced | `pt.undecided.on-call-terms-not-defined` | Open: none is recorded | Stop and raise the open question (open question 3) |

## Rules enforced

- `pt:catalog/policy/team-keeps-its-own-tmlu-records`: guarantee 1 (the record of who is on call is kept in the team, in Responsibilities & TMLUs) and guarantee 5 (no commitment is set here).
- `pt:catalog/invariant/consensus-not-voting`: applies only if the arrangement is a collective decision of the team (open question 2); it shows in no precondition yet.
- Preconditions 1 and 2 and guarantees 1 to 3 rest on the candidate mode in the graph, not on a catalog rule.

## Related capabilities

Edges within `pt:journey/product-transfer` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/on-call-and-operating-procedures` | parallel_with | `pt:capability/production-infrastructure-operation` | Both in stage 3, "Transfer of operation and access"; no source shows either using the other's output |
| `pt:capability/product-handover` | requires | `pt:capability/on-call-and-operating-procedures` | Approved runbooks and receiving members on call, before a transfer's handover is confirmed (Product Evolution 14; `product-handover` precondition 3). Holds for a transfer's handover (stage 7 of `pt:journey/product-transfer`) only; it is not widened to the cover handover (`pt:journey/product-cover-handover`), which is for `pt-product-evolution` to say (open register 2, second confirmation cycle, Q-049) |
| `pt:capability/on-call-and-operating-procedures` | precedes | `pt:capability/customer-contract-register` | Stage 3 before stage 4. Mere order |
| `pt:capability/on-call-and-operating-procedures` | precedes | `pt:capability/team-vendor-management` | Stage 3 before stage 4. Mere order |
| `pt:capability/on-call-and-operating-procedures` | precedes | `bss:capability/contract-ending-and-transfer-support` | Stage 3 before stage 4. Mere order |

## Links

- Capability entry: [`../capabilities/on-call-and-operating-procedures.md`](../capabilities/on-call-and-operating-procedures.md)
- Specification: [`../specifications/on-call-and-operating-procedures.feature`](../specifications/on-call-and-operating-procedures.feature)
- Rules: [`../policies/team-keeps-its-own-tmlu-records.md`](../policies/team-keeps-its-own-tmlu-records.md), [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): Product Team domain map, "What is reserved to the Management Team in an emergency?" (the team keeps handling its own product incidents).
- Cross-domain contracts it relies on: none. The row "SRE | incident handling | Two-way" (Security operations & incident response, Business Support Team) exposes Business Support's service, so its contract is Business Support's to write; none exists yet. No row carries the on-call record or the runbooks out of SRE (open question 4).

## Open questions

Question 2 is for the steward; the rest are parked.

1. **Who answers for the product out of hours during a transfer.** *Settled* (Product Evolution 14 and 15; open register 2, confirmation 16): both teams hold on-call duty for an overlap, and the handover requires receiving members on call with production access and approved runbooks (guarantee 6). `pt.undecided.on-call-cover-during-product-transfer` is retired. When the overlap ends is settled (third open register, P-54, 10 December 2026): after one full rotation carried alone by the receiving team, at the latest 30 days after the hand-over is confirmed (guarantee 6). How long a rotation is stays part of open question 3.
2. **What happens when no member agrees to take on on-call duty**, and whether the arrangement is a collective decision of the team (by consensus) or an agreement among the members concerned. Would change precondition 1 and scenarios 1 and 2.
3. **The terms of on-call:** hours covered, how quickly a member answers, rotation, and how duty is compensated or balanced (gap on stage 1 of `pt:journey/on-call-arrangement`). No legal point is stated; no source is in the RAG.
4. **Hand-overs with no context-map row:** the record of who has taken on on-call duty from SRE to Responsibilities & TMLUs; the approved runbooks from SRE to Product succession & continuity; the transfer decision to SRE.
5. **The route to security operations** given to members on call (Business Support's Out-of-hours security response); not recorded.
6. **Whether a runbook of the handing-over team stays approved in the receiving team**, or the receiving team's Site reliability engineer approves it again.
7. **Guarantee 5 has no scenario.**
