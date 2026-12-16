---
id: pt:catalog/contract/local-innovation-trials
status: accepted
steward: pt:role/innovation-liaison
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/local-innovation-trials
graph_nodes: [pt:capability/local-innovation-trials]
sources:
  - pt:catalog/capability/local-innovation-trials
  - pt:catalog/specification/local-innovation-trials
  - pt:catalog/contract/innovation-capture
  - pt:catalog/contract/innovation-sharing
  - pt:catalog/contract/new-product-idea-referral
  - mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 14)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-093)
---

# Local innovation trials: capability contract

Promises the rest of Local innovation that a trial of an innovation ends in a person's judgement of its value, recorded with the innovation; and promises the team that a trial does nothing else: it shares nothing, passes nothing on and assigns no intellectual property. It sits in **Local innovation** (Product Team, Product Evolution). `tech:journey/innovation-intake-and-experiment` uses it at stage 1; the capability's other journeys are listed in the entry. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The innovation | An innovation held in Local innovation | Local innovation (same subdomain; `pt:capability/innovation-capture`) | *Proposed:* no | always |
| The choice to try it | That the innovation is to be tried, what is tried and at what scale | Innovation liaison (Product Evolution 1; third open register pt3-042) | no | always, before a trial is recorded |
| A sandbox for the trial | The Product Team's own sandbox, where a trial runs unless it runs in production behind a switch for customers who have consented (third open register P-66, pt3-070; K-16) | *Proposed:* SRE (Product Development; graph contributing role "Provision of the non-production sandbox for a trial"). No context-map row into Local innovation | no | always, when a trial is run |
| Business Support's privacy rules | What customer data, if any, a trial may use | Privacy & data protection, Business Support Team (published constraint) | no | when a trial would use customer data |
| Funding for the trial | What the team has committed to pay for the trial | The R&D share, from Profit participation allocation, once a profit share exists, committed when the team agrees the split by consensus with no separate consensus for the trial; until then the team's operating budget, from Team budget & P&L (Product Evolution 6). Both rows into Local innovation (trial funding) are decided and drawn by the cartographer (open register, pt-093) | no | always, before a trial is recorded |
| The judgement of value | Whether the trial showed the innovation has value, as the Innovation liaison judges it | Innovation liaison (candidate role) | no | always, before a trial result is recorded |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The trial result | *Proposed term.* The Innovation liaison's judgement of whether a trial showed the innovation has value, recorded with the innovation; the shared write-up carries it when there is one (Experimentation & Innovation 14) | Local innovation (same subdomain): Innovation sharing, New product idea referral | *Proposed:* no (open question 6) |
| *Proposed.* A trial under way | That a trial of the innovation has been chosen and is being run | Local innovation (same subdomain) | no |

No input or output is personal data as the sources describe them. That a trial result names no person and no customer is *Proposed* and has not been reviewed by Data Management & Security.

## Preconditions

1. The innovation is held in Local innovation (scenario "There is nothing to try until the innovation is captured"; `pt:journey/local-innovation-sharing`, stage 1 before stage 3; `pt:catalog/contract/innovation-capture`, guarantee 1).
2. Before a trial is recorded: the Innovation liaison has chosen to try the innovation on a small scale (scenario "A trial ends with the Innovation liaison's judgement of the innovation's value", second Given; graph mode reason, "Choosing what to try ... needs a person").
3. Before a trial result is recorded: the Innovation liaison has judged whether the trial showed value (same scenario, When; scenario "An assessment drafted by AI is not a trial result"; graph mode reason, "judging its value needs a person").
4. Before a trial is recorded: the trial is funded, from the R&D share in an agreed split once a profit share exists, otherwise from the team's operating budget (scenarios "A trial is funded from the R&D share once a profit share exists" and "Until a profit share exists, a trial is funded from the operating budget"; Product Evolution 6).
5. Before a trial is recorded: it is to run in the Product Team's own sandbox, or in production behind a switch for customers who have consented, and it uses only the data the sandbox policy allows (scenario "A trial runs in the team's own sandbox"; Experimentation & Innovation 14; widened by third open register P-66, pt3-070, 10 December 2026: The Board confirmed on 10 December 2026 that P-66 governs a Product Team's own trial and Experimentation & Innovation 14 covers only the Technical Team's experiments, K-16).
6. *Proposed.* Before a trial is recorded: the trial is small-scale in the other senses P-66 sets: it changes no contract, price, data rule or approved standard; it can be switched off at once; and it ends by a set date (scenario "A trial stays small-scale"; third open register P-66, pt3-070; draft).

## Guarantees

1. A judged trial puts its trial result with the innovation in Local innovation, where Innovation sharing and New product idea referral can take it into account ("A trial ends with the Innovation liaison's judgement of the innovation's value"; graph description, "before sharing or proposing it").
2. No trial result is recorded until the Innovation liaison has judged the trial; an AI-drafted assessment is not one ("An assessment drafted by AI is not a trial result"; graph mode, AI-assisted, and its reason).
3. A trial hands nothing to the Technical Team, passes nothing on as a new product idea, and records or assigns no intellectual property ("A trial shares and passes on nothing"; `pt:catalog/contract/innovation-sharing`, guarantee 2; `pt:catalog/contract/new-product-idea-referral`, guarantee 2; `mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`, points 3 and 4).
4. A trial draws on the R&D share only through a split the team has agreed by consensus, and asks for no separate consensus of its own; before a profit share exists it draws on the operating budget (precondition 4; Product Evolution 6).
5. A trial runs only in the Product Team's own sandbox, or in production behind a switch for consenting customers, and uses only the data the sandbox policy allows (precondition 5; scenario "A trial runs in the team's own sandbox"; Experimentation & Innovation 14 as widened by P-66).
6. A trial is optional: an innovation may be shared or referred without one, and when a trial was run the shared write-up carries its result (scenario "An innovation may be shared without a trial"; Experimentation & Innovation 14).
7. *Proposed.* A recorded trial is small-scale: paid from money already committed (guarantee 4), changing no contract, price, data rule or approved standard, able to be switched off at once, and ending by a set date (precondition 6; third open register P-66, pt3-070, 10 December 2026; draft).

It promises nothing about what a trial costs; P-66 sets no figure.

## Error behaviour

New codes are proposed in the notes for the team's `contracts/errors.md`. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A trial is asked for and no innovation is held in Local innovation for it | `pt.not-found.innovation-not-found` (existing) | No trial is recorded (precondition 1) | Have the innovation captured first (Innovation capture) |
| *Proposed.* A trial or its result is looked for and none exists for the innovation | `pt.not-found.local-innovation-trial-not-found` | Nothing is returned | Have a trial chosen first |
| A trial is to be recorded and the Innovation liaison has not chosen to try the innovation | `pt.not-ready.local-innovation-trial-not-chosen` | No trial is recorded (precondition 2) | Take the innovation to the Innovation liaison |
| A trial result is asked for, or is to be recorded, and the Innovation liaison has not judged the trial | `pt.not-ready.local-innovation-trial-result-not-judged` | No trial result is recorded or returned (guarantee 2) | Take the trial to the Innovation liaison for judgement |
| A trial is asked to hand the innovation to the Technical Team, pass it on as a new product idea, or record or assign intellectual property | `pt.not-permitted.local-innovation-trial-hands-nothing-over` | Nothing is handed over, passed on, recorded as IP or assigned (guarantee 3) | Use Innovation sharing or New product idea referral; take IP to Intellectual property support (Business Support Team) |
| A trial is to run outside the Product Team's own sandbox and not behind a switch for consenting customers in production, or to use data the sandbox policy does not allow | `pt.not-permitted.local-innovation-trial-outside-sandbox` (meaning to widen, P-66); replaces `pt.undecided.local-innovation-trial-environment-undefined`, settled by Experimentation & Innovation 14 | No trial is recorded (precondition 5; guarantee 5) | Set the trial up in the team's own sandbox, or behind a switch for consenting customers, with only the data the sandbox policy allows |
| A trial is to be recorded and neither the agreed R&D share nor, before a profit share exists, the operating budget funds it | `pt.not-ready.innovation-trial-not-funded`; replaces `pt.undecided.innovation-trial-funding-source`, settled by Product Evolution 6 | No trial is recorded (precondition 4) | Have the trial covered in the team's agreed split, or in its operating budget, then ask again |
| *Proposed.* A trial would change a contract, a price, a data rule or an approved standard, cannot be switched off at once, or has no set end date | `pt.not-permitted.local-innovation-trial-beyond-small-scale` (*proposed new code*; replaces `pt.undecided.local-innovation-trial-decision-undefined`, settled by pt3-042 and P-66) | No trial is recorded (precondition 6; guarantee 7) | Bring the trial within the bound, or take the change to the roadmap or the route that owns it |

## Rules enforced

- `mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`: the IP part of guarantee 3 and its `not-permitted` error.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: trial records are kept in Local innovation under the retention schedule; no period is set, so no guarantee states one.
- Guarantees 1 and 2 and preconditions 2 and 3 rest on decided scenarios of the specification and on Product Evolution 1 and third open register pt3-042; no catalog rule states them.

## Related capabilities

Both edges are in the graph. Edges to capabilities of `tech:journey/innovation-intake-and-experiment` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Local innovation trials | requires | Innovation capture (`pt:capability/innovation-capture`) | Precondition 1 holds because capture produced the innovation (its guarantee 1) |
| Local innovation trials | precedes | Innovation sharing (`pt:capability/innovation-sharing`) | Mere order: `pt:journey/local-innovation-sharing` stage 3 before stage 5, and the graph description "before sharing or proposing it". Not a requirement: a trial is optional (guarantee 6; Experimentation & Innovation 14) |

## Links

- Capability entry: [`../capabilities/local-innovation-trials.md`](../capabilities/local-innovation-trials.md)
- Specification: [`../specifications/local-innovation-trials.feature`](../specifications/local-innovation-trials.feature)
- Rules: [`ip-assignment-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md); [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Product Team decisions from the steward survey, Product Evolution 1 and 6; Technical Team, Experimentation & Innovation 14; open register pt-093; third open register pt3-042 and P-66 (pt3-070); The Board, K-16. Product Team domain map, Product Evolution row "Local innovation"; Product Development row "SRE" (sandboxes).
- Cross-domain contracts it relies on: none written. No context-map row carries a sandbox from SRE into Local innovation; the funding rows from Profit participation allocation and Team budget & P&L are drawn (open register, pt-093), with no cross-domain contract written yet.

## Open questions

1. *Settled (Experimentation & Innovation 14):* a trial runs in the Product Team's own sandbox and uses customer data only as Business Support's privacy rules allow.
2. *Settled (Product Evolution 6):* from the R&D share once a profit share exists, committed when the team agrees the split; until then from the operating budget.
3. Which rows carry a sandbox from SRE into Local innovation: none exists. *Settled (open register, pt-093):* funding enters Local innovation by two rows, from Profit participation allocation (the R&D share committed to a trial once a profit share exists) and from Team budget & P&L (the operating budget committed to a trial until a profit share exists).
4. *Settled (third open register pt3-042 and P-66, 10 December 2026):* the Innovation liaison chooses what is tried (Product Evolution 1; the consensus half was dropped, funding being committed by consensus in the split, Product Evolution 6), and "small scale" is bounded by P-66's five conditions (preconditions 4 to 6). `pt.undecided.local-innovation-trial-decision-undefined` retires. The Board confirmed (K-16, 10 December 2026) that P-66 governs a Product Team's own trial and Experimentation & Innovation 14 covers only the Technical Team's experiments.
5. *Settled (Experimentation & Innovation 14):* a trial is optional; when one is run, the shared write-up carries its result.
6. What a trial result holds, and whether it may name members or hold customer information. *Proposed:* it names no person and no customer.
7. What happens to an innovation whose trial shows no value.
