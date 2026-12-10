---
id: mgmt:review/open-register-2-confirm-round-2-pt-product-evolution
status: draft
owner: pt-product-evolution
---

# Round 2: pt-product-evolution

Responses to the items `ROUND-2.md` lists for this agent: Q-007, Q-052, Q-089, Q-126, Q-130, Q-139, Q-140. Files checked: `ROUND-2.md`, `round-1/pt-product-evolution.md`, `round-1/tech-experimentation-innovation.md`, `ontologies/product-team/knowledge-graph/graph.yaml` (the capabilities of New product & ontology proposals, Product roadmap & improvement and Product succession & continuity), the Product Team tool designs `new-venture-proposal.yaml`, `roadmap-prioritization.yaml` and `product-handover.yaml`, and the Management emitters `new-venture-authorization.yaml`, `strategic-theme-setting.yaml` and `product-cover-arrangement.yaml`. No other file was edited.

**Summary: no objection on any item.** Neither Q-061 nor Q-063 is listed for this agent, so there are no crossed positions to report.

| Item | Response |
| --- | --- |
| Q-007 | Can live with: the candidate wording (Option A). |
| Q-052 | Can live with: the candidate wording, plus the receiving operations below for the events addressed to this domain. |
| Q-089 | Can live with: candidate wording (a). Stand aside on (b). |
| Q-126 | Can live with: the candidate wording, including `tech-experimentation-innovation`'s Proposal on `validation-in-product-team-sandbox`. |
| Q-130 | Can live with: the candidate wording. |
| Q-139 | Can live with: the candidate wording. |
| Q-140 | Can live with: the candidate wording. |

## Q-007

**Can live with:** Option A, as worded. This is this agent's round-1 answer, and nobody else responded.

For The Board (one line of position only, not an answer): keeping `pt.not-ready.proposed-ontology-not-approved` depends on reading Confirmation 15 as not reaching a `not-ready` code for a live state (guarantee 2 of `proposed-ontology-drafting`). The Board should confirm that reading.

My round-1 condition still holds: I would accept removing the row from the cross-domain contract only (and keeping it in `proposed-ontology-drafting`) if `pt-product-ontology` shows that Domain modeling & context mapping never asks for the proposed ontology.

## Q-052

**Can live with:** the candidate wording. It names the receiving capabilities from the emitters' side and leaves the operations to the Product Team agents. The note says this agent gave no answer, so here are the operations for the four events addressed to this domain's subdomains. Each one uses an input the operation already has, unless marked otherwise.

| Event | Receiving operation | Basis |
| --- | --- | --- |
| `mgmt:event/new-venture-authorization/venture-decision-returned` | `pt:operation/new-venture-proposal/record-venture-decision` | That operation already takes "The venture decision: authorized, or declined with reasons" from `mgmt:subdomain/product-portfolio-management`, `personal_data: false`, which matches the emitter. Its open question 2 ("its event belongs to the Management Team's side") is then answered. |
| `mgmt:event/strategic-theme-setting/strategic-themes-published` | `pt:operation/roadmap-prioritization/record-prioritization-proposal` | It already takes "Strategic themes" from `mgmt:subdomain/strategy`, `required: conditional` ("the prioritization does not wait for them"), `personal_data: false`, which matches the emitter. The last clause of open question 1 ("the strategic themes' event is the Management Team's") is then reworded. |
| `mgmt:event/product-cover-arrangement/cover-arranged` | `pt:operation/product-handover/propose-product-handover-material` | It already takes "The cover arranged" from `mgmt:subdomain/product-portfolio-management`, `required: conditional`, `personal_data: true`. Both sides flag it as personal data. |
| `mgmt:event/product-cover-arrangement/product-returned-to-team` | `pt:operation/product-handover/propose-product-handover-material` (**Proposal**) | The operation has no input for this yet. The Proposal adds the conditional input "The return of the product to a team" from `mgmt:subdomain/product-portfolio-management`, `personal_data: false`, to match the emitter, with the note "When a product handed to cover comes back to a team". This builds on `product-handover`'s own scope ("arranged cover") and on the Management contract's text, which names `pt:capability/product-handover` and `pt:capability/product-continuity-planning` on the Product Team side. Adopting it settles half of `product-handover`'s contract open question 6: a hand-back from cover is a case of Product handover. A handover to a buyer stays open. |

The other events in Q-052 (the hiring, emergency, TMLU, People Enablement, Legal, Procurement Advisory, code-of-conduct, conflict-of-interest, mandatory-change and Technical method events) do not reach this domain. I stand aside on those; their operations belong to `pt-management`, `pt-customer-experience`, `pt-go-to-market`, `pt-finance` and `pt-product-development`.

## Q-089

**Can live with:** candidate wording (a). The Venture proposer is a candidate role in New product & ontology proposals, and `pt:capability/product-business-model-outline` is `part_of` that subdomain and `owned_by` `pt:role/venture-proposer`, so a two-way row from Pricing, budgeting & expense advisory, read by that capability, fits this domain's side. On the reading I can live with: the advice is a `conditional` input to the outline and never a precondition of the outline or of `new-venture-proposal` (`bss:catalog/policy/financial-advice-is-advisory`, as `pt-finance` notes under Q-053). The row still has to be drawn in both teams' context maps by `context-map-cartographer`.

**Stand aside** on (b): where pricing advice lands inside a running Product Team belongs to `pt-finance` and `pt-go-to-market`.

## Q-126

**Can live with:** the candidate wording. Most of it covers Technical codes, and I stand aside on those. On the one point that needs this agent, `tech-experimentation-innovation`'s Proposal on `validation-in-product-team-sandbox` (allowed on the terms of Experimentation & Innovation 14, at a willing Product Team's choice, code retired with no replacement): I can live with it, on this reading. A validation run that Generalization & validation supplies is not a local innovation trial. It does not pass through `pt:capability/local-innovation-trials`, and it adds no step before `innovation-sharing`, because validation comes after hand-over (Product Evolution 5). Whether hosting a run needs the team's consensus, and the sandbox itself, belong to `pt-product-development` and `pt-management`. I do not answer that here.

## Q-130

**Can live with:** the candidate wording. It records this domain's codes as all kept open, with `funding-of-unprofitable-product` and `new-product-scope-boundary` as P. The rest of the per-code table in `round-1/pt-product-evolution.md` stands as written, including the three labelled Proposals:
- `succession-case-team-agreement`: submit on the team's consensus. Needs agreement from `pt-management`.
- `innovation-sharing-prior-steps`: narrow it to the IP-recording question. Needs `bss-legal` and `mgmt-strategy-governance`.
- `local-innovation-trial-decision-undefined`: narrow it to what bounds "small scale" (P).

The apply should carry them as Proposals, not as settlements. The P, E and R parts stay in the section for The Board.

## Q-139

**Can live with:** the candidate wording. It matches this agent's round-1 changes, and `bss-legal` gives the same wording. Two points stay open in the contract after the apply, as the candidate's note says:
- Which role in Product portfolio management confirms completion (R, Management open question 13).
- Whether the team also agrees completion by consensus (contract open question 5).

The context-map row "Product succession & continuity ⇄ Product portfolio management" is still needed from `context-map-cartographer`, and the confirming operation and output row from `mgmt-strategy-governance`. So `pt.undecided.retirement-completion-report-not-agreed` stays.

## Q-140

**Can live with:** the candidate wording: only through stated needs, and Product roadmap & improvement adds no consumer. My round-1 conditions for changing my mind still hold. They are for `pt-customer-experience` (the emitter) and `bss-data-management-security`, neither of whom answered in round 1. If either condition is met, the fallback stays a `consumes` on `improvement-outcome-review`, not on `roadmap-prioritization`.
