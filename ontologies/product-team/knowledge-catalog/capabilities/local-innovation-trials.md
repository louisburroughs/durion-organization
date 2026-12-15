---
id: pt:catalog/capability/local-innovation-trials
status: accepted
steward: pt:role/innovation-liaison
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/local-innovation-trials]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/journey-map.md
  - mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - pt:catalog/capability/innovation-capture
  - pt:catalog/capability/r-d-fund-allocation
  - pt:catalog/contract/innovation-sharing
  - pt:catalog/contract/new-product-idea-referral
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 14)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-093)
---

# Local innovation trials

Tries a promising local idea on a small scale to show whether it has value before sharing or proposing it. A trial ends with a person's judgement of the innovation's value, recorded with the innovation in Local innovation; it shares nothing and passes nothing on.

## Where it sits

Local innovation subdomain, Product Evolution domain, Product Team (`pt:subdomain/local-innovation`). (A subdomain says where the responsibility lives; it does not act.)

The graph relates no other subdomain to this capability. Two contributing roles from other domains reach it (below); the context map has no row from SRE to Local innovation (open question 3); the R&D fund arrives on the row from Profit participation allocation (pt-093).

## Roles

- Accountable: Innovation liaison (`pt:role/innovation-liaison`), whose role description includes "running small local trials of them".
- Contributing: Site reliability engineer (`pt:role/site-reliability-engineer`): "Provision of the non-production sandbox for a trial". Profit participation steward (`pt:role/profit-participation-steward`): "Handover of the committed R&D fund for trials".
- Also named at the stages that use it: Product engineer and Delivery engineer (`pt:journey/local-innovation-sharing`, stage 3); Roadmap steward (`pt:journey/profit-funded-marketing-and-r-d`, stage 2).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: "Choosing what to try, running it on the live product and judging its value needs a person, with AI doing much of the build." The graph's mode reason says "on the live product"; the Site reliability engineer's contribution says "non-production sandbox". A trial runs in the team's own sandbox, or in production only behind a switch for customers who have consented (third open register P-66; K-16).

## Starts when

- An innovation held in Local innovation is promising enough to try (graph description, "a promising local idea"; `pt:journey/local-innovation-sharing`, stage 3, "Small-scale trial", after capture at stage 1).
- In `pt:journey/profit-funded-marketing-and-r-d`, stage 2, "Commitment of the R&D fund": the team commits R&D fund and the journey names this capability among the uses. A trial is funded from the R&D share once a profit share exists, committed when the team agrees the split by consensus, with no separate consensus for the trial; until then trials come from the team's operating budget (decisions from the steward survey, Product Evolution 6; open question 2).

What makes an idea "promising", and who chooses to try it, is not recorded beyond the graph's mode reason ("Choosing what to try ... needs a person").

## Ends when

The Innovation liaison has judged whether the trial showed the innovation has value, and that judgement is recorded with the innovation in Local innovation, where Innovation sharing or New product idea referral can take it into account (graph description, "before sharing or proposing it"). *Proposed:* the recorded judgement is called the **trial result**.

## Exceptions

Settled by the sources:

- An AI-drafted assessment of the trial is not its result: judging value needs a person (graph mode reason).
- A trial hands nothing to the Technical Team and passes nothing on as a new product idea. Handing over happens only in Innovation sharing and passing on only in New product idea referral, each once the Innovation liaison approves (`pt:catalog/contract/innovation-sharing`, guarantee 2; `pt:catalog/contract/new-product-idea-referral`, guarantee 2).
- A trial records and assigns no intellectual property (`mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`, points 3 and 4).
- The trial would run on the live product, or would use customer data: it runs in the Product Team's own sandbox (Experimentation & Innovation 14), or in production only behind a switch for customers who have consented, and uses only the data the sandbox policy allows (third open register P-66, pt3-070, 10 December 2026; draft; The Board confirmed on 10 December 2026 that P-66 governs a Product Team's own trial and Experimentation & Innovation 14 covers only the Technical Team's experiments, K-16).
- A trial outgrows "small scale": it is not recorded. A trial is small-scale when it runs as above, is paid from money already committed, changes no contract, price, data rule or approved standard, can be switched off at once, and ends by a set date (P-66). No figure is set.
- The Innovation liaison chooses what is tried; the team's consensus is not needed (Product Evolution 1; third open register pt3-042).
- No trial was run: a trial is optional, and the innovation may still be shared; when one was run, the shared write-up carries its result (Experimentation & Innovation 14).

Not settled; each is an open question:

- No fund is available for the trial: neither the agreed R&D share nor, before a profit share exists, the operating budget covers it. The trial is not recorded (Product Evolution 6); what the team does then is its own decision.
- The trial shows no value: what then happens to the innovation.

## Rules it depends on

- [`mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md): a trial assigns no intellectual property.
- [`bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md): the record of a trial is a record the team keeps itself; no period is set.
- Product Team domain map, Product Development, SRE row: "SRE also provides the team's own product-development sandboxes, its non-production environments for development and testing." No catalog policy states it, and none says a trial must run there.
- Product Team domain map, "What the team decides": allocating profit participation to R&D is delegated to the team ([`pt:catalog/policy/team-allocates-its-own-profit-participation`](../policies/team-allocates-its-own-profit-participation.md)). Whether that reaches trials is open.

The Technical Team's rule [Tools-development sandboxes are non-production](../../../technical/knowledge-catalog/policies/tools-development-sandboxes-are-non-production.md) covers the Technical Team's own sandboxes, not a Product Team's; it does not govern this capability.

## Used by

- `pt:journey/local-innovation-sharing`, stage 3, "Small-scale trial".
- `pt:journey/profit-funded-marketing-and-r-d`, stage 2, "Commitment of the R&D fund".
- `tech:journey/innovation-intake-and-experiment`, stage 1, "Sharing of the local innovation" (this run). Its trigger reads "A Product Team shares an innovation it discovered and trialled locally".

## Specification

[`../specifications/local-innovation-trials.feature`](../specifications/local-innovation-trials.feature)

## Contract

[`../contracts/local-innovation-trials.md`](../contracts/local-innovation-trials.md) (draft). A trial hands nothing across a domain boundary itself.

## Open questions

1. **Live product or sandbox.** *Settled (third open register P-66, pt3-070; The Board, K-16):* the team's own sandbox, or production only behind a switch for consenting customers, with only the data the sandbox policy allows; Experimentation & Innovation 14 covers only the Technical Team's experiments. Earlier text: the graph's mode reason says a trial runs "on the live product"; the Site reliability engineer's contribution says "non-production sandbox", and stage 3 of `pt:journey/local-innovation-sharing` uses Sandbox environment provisioning. Where a trial runs, and whether it may touch customers or customer data, changes what a trial may do. Needs agreement from `pt-product-development` (SRE) and, for customer data, `bss-data-management-security`.
2. **Funding.** *Settled (Product Evolution 6):* from the R&D share once a profit share exists, committed when the team agrees the split by consensus; until then from the operating budget. *Settled (open register, pt-093):* two source rows are drawn into Local innovation (trial funding): from Profit participation allocation (`r-d-fund-allocation`), the R&D share committed to a trial once a profit share exists; and from Team budget & P&L, the operating budget committed to a trial until a profit share exists.
3. **No row for the sandbox.** The context map carries "SRE | Product engineering | fixes, sandbox environments", not SRE to Local innovation. Product Development to Product Evolution is a partnership at domain level; whether a sandbox for a trial crosses by that row or needs its own is not recorded.
4. *Settled (open register, pt-093):* the rows for the fund are drawn by the cartographer: from Profit participation allocation (the R&D share, once a profit share exists) and from Team budget & P&L (the operating budget, until a profit share exists) into Local innovation.
5. **Who decides what is tried.** *Settled (third open register pt3-042 and P-66, 10 December 2026):* the Innovation liaison chooses; "small scale" is bounded by P-66's five conditions (Exceptions above). `pt.undecided.local-innovation-trial-decision-undefined` retires.
6. **Whether a trial must come before sharing or referral.** *Settled (Experimentation & Innovation 14):* a trial is optional. Earlier text: the graph description says "before sharing or proposing it" and the Technical journey's trigger says "trialled locally"; no rule makes it a condition (also `pt:catalog/capability/innovation-sharing`, open question 2).
7. **A trial that shows no value.** Whether the innovation stays, is closed, or may still be shared is not recorded.
8. **What a trial result holds**, and whether it may name members or hold customer information. *Proposed:* it names no person and no customer.
9. The roles are candidates; who holds them is a role question, parked in the Management domain map's open questions.
