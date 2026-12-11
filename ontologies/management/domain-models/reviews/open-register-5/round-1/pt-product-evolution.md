---
id: mgmt:domain-model/review/open-register-5/round-1/pt-product-evolution
status: draft
owner: Product Team, Product Evolution
---

# Round 1: pt-product-evolution

Rows answered: the README rows in sections T, P and R that name `pt-product-evolution`. T: pt5-046, pt5-048, pt5-052, pt5-054. P: pt5-070, pt5-075. R: none name this agent (pt5-079 is `pt-management`'s).

## T rows

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
|---|---|---|---|---|
| pt5-046 | Answer | **A: an input fact**, as `product-handover` now reads (input "The receiving team's consensus to take the product", precondition 4). No context-map row. **Stage and role (Proposal):** add a first stage to `pt:journey/product-transfer`, "Agreement of the receiving team", before "Planning of the handover", with roles `pt:role/consensus-facilitator` (the receiving team's, records the consensus) and `pt:role/continuity-steward` (the receiving team's, contributing). The stage applies only when the receivers are an existing Product Team, not cover or a rebuild's members. | The consensus is a decision inside the receiving team that the handover reads as a recorded fact; it is not work handed between two subdomains, so a row would add an interface that carries nothing. Planning a handover the receiver has not agreed to would be wasted, so the agreement comes first. If the receiving team cannot agree, the settled escalation path applies (facilitation, then the Management Team, which binds). | pt-management (Consensus facilitator is its role); mgmt-strategy-governance |
| pt5-048 | Answer | **A: yes.** Stage 9 of `pt:journey/product-retirement` ("Report of completion to the Management Team") reads roles `["pt:role/retirement-coordinator", "pt:role/team-governance-liaison", "mgmt:role/portfolio-steward"]`. The Retirement coordinator prepares the completion report; the Team governance liaison carries it to the Management Team; the Portfolio steward confirms. | The Retirement coordinator is accountable for Product retirement execution (`role-map.md`), and the completion report is that capability's output (`pt:event/product-retirement-execution/retirement-steps-done`, on `product-succession-continuity-to-product-portfolio-management-retirement-completion`). The role already holds stages 2, 3, 7 and 8; leaving it off the last stage breaks the chain. | None (Product Team design); pt-management can confirm the liaison stays |
| pt5-052 | Answer | **A: add it.** In `record-prioritization-proposal` (`roadmap-prioritization.yaml`, and the contract `roadmap-prioritization.md`), add an optional conditional output "A request for compliant alternatives": the roadmap item and the constraint that blocks it, sent to Regulatory compliance advisory, Business Support Team, on the existing two-way row "Product roadmap & improvement / compliant-path design"; condition "when the team asks Legal about a roadmap item that conflicts with a constraint (stage 2 of `pt:journey/compliant-path-redesign`)"; advice is asked, never a gate. No event id is invented; the id is named with the Business Support side contract `regulatory-compliance-advisory-to-product-roadmap-improvement-compliant-path-design`. | The row is two-way and stage 2 of the journey ("Request to Business Support", Roadmap steward) has the request, but no operation emits it; the answer (`compliant-alternatives-given`) is already consumed here. Adding the output makes the outbound half visible. | bss-legal (can live with either) |
| pt5-054 | Answer | **A: accept the id** `pt:event/feedback-collection-and-consolidation/improvement-feedback-evidence-issued`. Then this domain adds to `improvement-outcome-review` a conditional input "Feedback evidence on a delivered improvement" (aggregated and anonymised; when the body of feedback holds evidence on the improvement under review) and a `consumes` entry for that event (pt4-024 work). | The id is already declared in `feedback-collection-and-consolidation.yaml` (line 168) and the cross-domain contract `customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs.md` row 49 uses it; it follows the operation/event naming pattern. The id is pt-customer-experience's to name; this domain has no objection. | pt-customer-experience |

## P rows

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
|---|---|---|---|---|
| pt5-070 | Options | **A (Proposal, recommended):** keep the standing default The Board accepted (a review, never automatic closure, opens when losses exceed the envelope for two consecutive quarters, or a milestone is missed by more than one quarter), still marked "not checked against a Durion number", and recheck it when the first venture's results are known. **B (Proposal):** drop the figures from the default; each authorization must set its own review triggers, figures for Product portfolio management to set per venture. **C (Proposal):** decide later, when Durion has a venture's operating results. | Source: P-36 option A (`open-register-4/BOARD-ANSWERS.md`) and C-08. No source states a Durion figure; the figures are The Board's accepted defaults, not evidence-based. Not a law question. Option A keeps a safety net while per-venture figures govern. | pt-finance (recommended the P-01 envelope at P-36) |
| pt5-075 | Options (products only) | **A (Proposal, recommended):** a product's failure is never automatic. Product portfolio management opens a review when named signals hold for a period: sustained losses beyond the team's approved budget, a declining product health assessment, or a key dependency the team cannot cover; the figures and periods are for The Board to set. The review chooses improve, transfer, split, cover or retire. **B (Proposal):** no company-wide criteria; Product portfolio management sets each product's review triggers in its portfolio review, as P-36 does for ventures. **C (Proposal):** decide later, when Durion has operating results from its first products. Failure criteria for failing teams: `pt-management`'s to draft. | P-36 and C-08 cover incubation only (domain map open question 5). Operating model Rev9: failure determination is the Management Team's; "product incubation and failure criteria" is listed as to be defined. No source gives figures. Option A extends P-36's "review, never automatic closure" shape to established products. | pt-management; mgmt-strategy-governance (Product portfolio management) |

## R rows

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
|---|---|---|---|---|
| None | - | No R row names `pt-product-evolution`. | - | - |

## Cross-team conflicts

None found. Known earlier difference, already decided: at P-36 `pt-finance` recommended option B (the P-01 envelope); The Board took A. pt5-070 option A keeps that outcome.
