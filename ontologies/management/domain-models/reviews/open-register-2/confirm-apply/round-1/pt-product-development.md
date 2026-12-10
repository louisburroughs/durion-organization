---
id: mgmt:review/open-register-2-confirm-round-1-pt-product-development
status: draft
owner: pt-product-development
---

# Round 1: answers of `pt-product-development` (10 December 2026)

Brief: [`../ROUND-1.md`](../ROUND-1.md). Register: [`../QUESTIONS.md`](../QUESTIONS.md). This domain covers the Product Team's Product Development domain (Product design & UX, Product engineering, DevOps, SRE). Every T item that names this agent is answered below, along with Q-130, which covers this domain's codes. Q-014, Q-047 and Q-126 cover no code of this domain. Q-059, Q-064 and Q-065 name this agent but are B items, so they are not answered here. Q-063 below changes what they leave for The Board.

Decisions checked: Product Team `domain-models/decisions-steward-survey.md` (Product Ontology 3, line 138; pt-023, line 205; confirmation 10, line 308), `../../CONFIRMATIONS.md`, `../../FINAL-SET.md` (pt-029, pt2-017, pt2-036 as cited in the contracts), and the Product Team and Management `context-map.md` files.

| Item | Kind of answer | Answer |
| --- | --- | --- |
| Q-032 | Answer | Sales & customer contracts, not Product engineering. |
| Q-057 | Answer | Retire the code. Product engineering can receive the choice as it stands. |
| Q-063 | Answer (gives way) | Remove the edge with no redraw, which is pt-finance's 8-F3. The conflict is closed. |
| Q-078 | Answer | (a): remove both rows. |
| Q-130 | Answer | This domain's 14 doubtful codes stay open. |
| Q-135 | Answer | (a), with the exact edges below. |
| Q-138 | Answer | Stop using `billing-integration-operation` at stage 6. This needs agreement from `pt-go-to-market`. |
| Q-014, Q-047, Q-126 | Stand aside | No code of this domain is involved. |

## Q-032: Sanctions-screening events

**Answer: Sales & customer contracts.** The two events of `mgmt:tools/operations/sanctions-and-export-screening.yaml` (`screening-result`, `match-decision`) concern a prospective customer. That customer is referred, and the result is acted on, in Sales & customer contracts:

- Product Team context map, line 266: "Sales & customer contracts | Trade-screening referrals; the result back | Two-way".
- pt-023: Sales closes the opportunity and gives the prospect the fixed message.

Product engineering's own link is the other half of the row at line 250, the trade-compliance programme and the product's classification. It already consumes `mgmt:event/trade-compliance-programme/programme-version-published` in `product-trade-classification.yaml`. Product engineering does not consume a screening result, and it has no step that could act on one.

What this domain needs from others (it does not answer for them):

- `mgmt-risk-compliance`: change `counterpart` and `from` in `sanctions-and-export-screening.yaml` (lines 40, 167, 174) to `pt:subdomain/sales-customer-contracts`. Also move the "screening half" out of the cross-domain contract `compliance-to-product-engineering-trade-compliance-programme-and-screening`, into a contract on the Sales row. The contract open question 1 and entry open question 6 then close.
- `pt-go-to-market`: name the consuming operation.
- `context-map-cartographer`: line 250 of the Product Team map (and its Management mirror) says "Trade-compliance programme and screening". Narrow it to "Trade-compliance programme" so the row no longer suggests that screening results reach Product engineering. This needs agreement from `mgmt-risk-compliance`.

What would change my mind: a recorded decision that Product engineering screens something itself, for example the product's end-use. None exists.

## Q-057: `pt.undecided.technical-choice-destination`

**Answer: retire it, with no replacement.** I can live with `pt-product-ontology`'s recommendation. The destination is decided by Product Ontology 3 (`decisions-steward-survey.md` line 138): ADRs stay in Product engineering's ADR set and link both ways to Domain Decision Records. The route exists: Product Team context map, line 137, "Domain modeling & context mapping | Product engineering | Links between Domain Decision Records and ADRs, both ways".

On Product engineering's side, a technical choice that has been set apart arrives as an input to `pt:capability/architecture-and-framework-selection`, on `propose-architecture-decision`. It is then recorded as an ADR linked to the DDR it came from. Contract guarantee 8 of `architecture-and-framework-selection` already promises that link.

Two points for others:

- `rule-classification-and-state-modeling` is `part_of` Catalog stewardship & change control, not Domain modeling & context mapping. The choice therefore reaches the row inside the Product Ontology domain, where subdomains may share a model. That step is `pt-product-ontology`'s. The cartographer decides whether row 137 should name "technical choices set apart" explicitly. Product engineering does not need it to.
- Knock-on effects for the steward: drop the error row at line 79 of the `rule-classification-and-state-modeling` contract and at line 186 of its tool design. Also, the glossary entry "Architecture decision" still says "Where it is recorded is not defined". That is out of date after Product Ontology 3.

**Proposal**, built on contract guarantee 8 and Product Ontology 3: add an input row "A technical choice set apart in rule classification, with the DDR it rests on" to the `architecture-and-framework-selection` contract and to `propose-architecture-decision`. This is optional. Adopting it needs only the steward's agreement, because it changes no stage and no owner.

## Q-063: `outside-service-contracting` `precedes` `customer-environment-and-data-migration`

**Answer: remove, with no redraw. I give way to `pt-finance`'s 8-F3.** My 8c already offered removal as the alternative. Redrawing the edge to `vendor-data-recovery` would record order only ("mere order": the recovery does not need the replacement's contract). The journey's stages already show that order. My only argument for the redraw was consistency with the journey's other mere-order edges. That is a point of style, not a stake I hold, so I don't block on it. The two agents now agree, and the item needs no further round.

Effect on the B items: Q-065 (8d, `vendor-data-recovery` `requires` `team-vendor-exit-planning`) becomes the only edge that ties exit planning to the data step, and I keep recommending it to The Board. It still needs `pt-finance`'s agreement. Q-059 (8a, remove) and Q-064 (8b, redraw to `requires` `bss:capability/contract-ending-and-transfer-support`, needs `bss-legal`) are unchanged.

## Q-078: The row "DevOps | delivery risk; risk insight back | Two-way"

**Answer: (a), remove both rows:**

- Product Team `context-map.md` line 237: "DevOps | delivery risk; risk insight back | Two-way".
- Management `context-map.md` line 290: "Product Teams | Enterprise risk | Delivery risk; risk insight back | Two-way".

Reasons:

- Confirmation 10 retired the only contract that realized these rows (`devops-to-enterprise-risk-delivery-risk`).
- Delivery risk now reaches Enterprise risk only inside the team's risk report. It travels from DevOps to Project management (Product Team line 141), then on the team-report rows: Product Team line 275 and Management line 317.
- Both team-report rows already carry "risk insight back". Keeping "risk insight back" alone on a DevOps row would duplicate them, with no message behind it.

What would change my mind: `mgmt-risk-compliance` naming a risk-insight message that goes to DevOps specifically and not to the team. Correcting my step 2 note: the Management row at line 290 is the mirror of the DevOps row and should go too. The team report's row at line 317 stays.

Knock-on effect, not asked here and not answered: the SRE row "The risk from the team's own AI agents; risk insight back | Two-way" (Product Team line 257, Management line 310) is in the same position. Its periodic part also became an input to the team's risk report (Product Team line 140, pt-029). If The Board removes the DevOps rows, the same question should be put for the SRE rows in a later round. Event-driven AI-agent risk may still need its own route, so I do not assume the answer.

## Q-130: Doubtful codes of this domain

**Answer: all 14 stay open.** My step 2 notes give the reasons (`../pt-product-development.md`, "doubtful codes (list 1b)"). No decision recorded since then settles any of them. Two of them are now policy content rather than team design:

- `pt.undecided.delivery-risk-content`: what the periodic input holds is Enterprise risk's policy content (mgmt-103, P).
- `pt.undecided.agent-risk-report-content`: the same, for SRE.

They stay open as codes until that policy exists. The two codes I kept with narrowed meanings (`production-access-and-accounts-on-product-transfer` and `release-approval-not-defined`) also stay open.

## Q-135: Stage 7 of `pt:journey/production-release`

**Answer: (a).** The exact change to `ontologies/product-team/knowledge-graph/graph.yaml`:

- **Stage name:** "Periodic delivery-risk input to the team's risk report" (was "Reporting of delivery risk").
- **Roles:** `pt:role/delivery-engineer` (approves the input, guarantee 10 of `release-planning-and-rollback`) and `pt:role/work-coordinator` (owner of `pt:capability/team-risk-reporting`, which receives it). Remove `mgmt:role/enterprise-risk-officer`.
- **Uses at stage 7:**
  - remove `pt:capability/release-deployment` (its contract no longer sends delivery risk, confirmation 10);
  - remove `mgmt:capability/enterprise-risk-register` (Enterprise risk receives only the team's report, which `team-risk-reporting` sends);
  - add `pt:capability/release-planning-and-rollback`.
- **Gap**, reworded: "What the periodic delivery-risk input holds, and how often it is sent, is Enterprise risk's policy content (mgmt-103)."
- **`hands_to`:** add "Team risk reporting (pt-management)".
- **Edges:** no new typed edge is needed. `release-planning-and-rollback` `precedes` `team-risk-reporting` already exists (contract line 122).

This changes a journey's stages, so The Board confirms it.

Needed from others:

- `pt-management`: agreement that the Work coordinator is named on this stage as the receiver.
- `mgmt-risk-compliance`: agreement that its capability leaves the stage.

I prefer (a) to (b) because, without stage 7, the journey would no longer show that a release cycle feeds the team's risk report.

## Q-138: Stage 6 of `pt:journey/price-and-plan-change`

**Answer: stop using `pt:capability/billing-integration-operation` at stage 6.** This needs agreement from `pt-go-to-market`, which owns the journey.

Since Go-to-Market 5, prices and plans are configured by Revenue collection & billing operations (`mgmt:capability/billing-service-configuration`) from the team's hand-over (`pt:capability/billing-service-configuration`). Both already sit on stage 6 (graph lines 18654 to 18668). The billing integration contract now promises the opposite of a part in this stage:

- guarantee 5: nothing is configured here;
- the error `pt.not-permitted.price-and-plan-configuration-sits-in-central-billing`.

Removing the `uses` edge at graph line 18659 matches the contract. Whether `pt:role/delivery-engineer` also leaves stage 6 is the journey owner's call. That role appears there only because of this capability, so I would expect it to leave.

What would change my mind: if `pt-go-to-market` shows that a new plan routinely needs a change to the product's billing integration (for example a new usage meter or an entitlement). Even then, that change is a separate request into DevOps (`propose-integration-change`) made before configuration. It is not a part of stage 6. I don't propose a branch for it.

Knock-on effect, not asked: stage 3 of `pt:journey/subscription-change` uses `billing-integration-operation` beside `mgmt:capability/billing-operations`. A subscription change is not price configuration, so Go-to-Market 5 does not obviously reach it. I leave it as it is.

## Q-014, Q-047, Q-126

**Stand aside.** They cover Management and Technical codes. None of them is cited by a contract or tool design in this domain.
