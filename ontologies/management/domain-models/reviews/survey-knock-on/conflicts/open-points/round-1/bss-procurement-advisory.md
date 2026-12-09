---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/round-1/bss-procurement-advisory
status: draft
owner: bss-procurement-advisory
---

# Round 1: bss-procurement-advisory (P2, P4)

Every answer is a proposal until The Board confirms it.

## P2: Does supplier risk in signature routing cover a Product Team's own vendors, and where is the result produced?

**Answer.** Proposal: the condition covers the corporation's own purchases and vendors every product depends on, where Procurement (Management) records the result. For a Product Team's own vendors, Signature routing does not require a Procurement-recorded supplier risk result. The team decides on its own vendor within its limits, and Procurement Advisory only offers guidance for that.

**Basis.**
- `ontologies/business-support/domain-models/domain-map.md` (lines 73, 113, 130): Procurement Advisory gives advice and guidance only. A Product Team places its own orders and manages its own vendors within its limits. The Management Team buys for the corporation. Business Support places its own orders in the same way.
- Conflict 12 decision (`ontologies/business-support/domain-models/decisions-steward-survey.md`, line 198): supplier risk is among the results Procurement records. Signature routing checks only that they are on record. Enterprise risk does not assess individual vendors. Scope and producer are left open.
- `.claude/topics.yaml`, topic `buying-and-vendors`: `pt-finance` buys for the product and manages the team's own vendors. `mgmt-shared-operations` buys for the corporation.
- `ontologies/business-support/domain-models/journey-map.md` (line 1614): "Supplier risk and exit planning" is a Management Team capability, used for vendors every product depends on.
- CLAUDE.md: Business Support "enables rather than gates". A Procurement-recorded result required before a team signs would be a routine approval gate for the Product Team.

**Proposal** (invented, inside my domain only; builds on the domain map above).
- Procurement Advisory offers a team a supplier-risk checklist and exit-planning guidance for its own vendors, as part of vendor management advice. The team keeps the result as its own record.
- Signature routing's "results on record" would then be defined per owner of the vendor. For vendors Procurement holds (corporate and shared vendors), the results are Procurement's. For a team's own vendor, they are whatever the team's own limits require, and Signature routing is not blocked for want of a Procurement-recorded result.
- Adopting it needs these decisions:
  - Whether Product Teams' vendor-risk results are required at all, which `pt-finance` holds.
  - How the signature-routing precondition is worded per vendor owner (`bss-legal`, `mgmt-shared-operations`).
  - Whether the producer for shared vendors is "Supplier risk and exit planning" (`mgmt-shared-operations`, `mgmt-risk-compliance`). I do not produce the result in either case.

**What I could not accept.** Any reading that makes Procurement (Management) or Business Support produce or approve a Product Team's own vendor risk result as a condition of its signature. That turns advice into a gate and moves the Product Team's vendor management out of the team. If The Board wants team vendors covered, that moves a responsibility between teams and is The Board's decision, not mine. I could live with the result for team vendors being produced by the team itself, with Procurement Advisory's guidance.

**Changes in my domain if adopted.**
- Vendor performance review guidance and Vendor security requirements guidance would gain wording on supplier risk and exit planning for team vendors as advice.
- The domain map's Procurement row would say the supplier risk condition applies to Procurement's vendors only.
- The open question in `bss-vendor-exit-02` (`ontologies/business-support/domain-models/competency-questions.md`) about where the risk of losing a team vendor goes would be answered.
- No change to the graph beyond that.

## P4: What is the verb for Procurement's step among vendors the Technical Team has recommended?

**Answer.** Proposal: "contracts with" (in full, "contracts with a vendor from among those the Technical Team has evaluated, holds the contract and signs"). It names what Procurement does and does not suggest that Procurement judges technical fit or re-picks the vendor.

**Basis.**
- Conflict 22 decision (`ontologies/management/domain-models/decisions-steward-survey.md`, line 164): the Technical Team's choice binds on technical fit. Procurement selects only among vendors the Technical Team has evaluated, holds the contract and signs. A vendor that fails the supplier risk and exit-plan checks may be returned to the Technical Team. A different vendor goes back to the Technical Team. No selection skips the vendor checks.
- `ontologies/management/domain-models/reviews/survey-knock-on/conflicts/round-1-collated.md`, Conflict 22: the two positions (A, "selects"; B, the Technical Team selects as a recommendation and Procurement signs).
- The Technical Team decides build or buy (topic `buying-and-vendors`).

**Proposal** (wording only).
- "Selects" suggests a free choice, and Procurement's step is bounded by the Technical Team's choice. "Recommends" would give the same word to both teams.
- "Confirms" suggests an approval gate over the Technical Team's choice, but Procurement also returns a vendor that fails the checks. That is a different act.
- "Contracts with" describes the act (checks, negotiation, contract, signature) and leaves the choice to the Technical Team on technical fit and to the checks.
- The domain-map row would read: "The Technical Team recommends the vendor (build or buy, technical fit) and its choice binds on technical fit; Procurement contracts with a vendor from among those it has evaluated, holds the contract and signs; a vendor that fails the vendor checks, or a different vendor, goes back to the Technical Team."

**What I could not accept.** Nothing in my domain. Procurement Advisory advises Product Teams and does not take part in the step. I only ask that Product Team-facing guidance does not call a Product Team's own vendor choice a "selection by Procurement". I would also object to any verb that suggests Procurement approves a product's technical choice.

**Changes in my domain if adopted.** None to my files. Where my guidance describes shared vendors, it would use "contracts with" and point to `mgmt-shared-operations`'s capabilities rather than restate them.

## Cross-team conflicts

- P2 and `pt-finance`: whether a Product Team's own vendor needs any supplier-risk result is not stated in `ontologies/product-team/domain-models/domain-map.md` as far as I have checked. I did not read the file in this round, so this is an open question for `pt-finance`.
- P2 and `mgmt-shared-operations` (SO 5 and 6, Management decisions): SO describes supplier risk as Procurement's condition. If SO means every vendor contract, my reading above conflicts with it. Answer would change a specification's outcome (the `signature-routing` precondition), not a journey's stages.
