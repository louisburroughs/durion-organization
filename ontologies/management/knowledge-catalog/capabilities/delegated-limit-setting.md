---
id: mgmt:catalog/capability/delegated-limit-setting
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/delegated-limit-setting]
sources:
  - ontologies/management/domain-models/domain-map.md (Governance row; Responsibilities confirmed in review; Decisions from review, service credits and refunds)
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:rag/organizational-operating-model
  - mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
  - bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 5)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-066)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-038)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-058)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-05, P-07, P-31, P-62, P-63, P-64, mgmt3-062)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-03, C-01, C-02)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-02, P-05, P-32)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-037, bss4-046)
---

# Delegated limit setting

Sets the limits for outside buying, delegated contract signature and team pricing that every team works within. The team pricing limit also covers service credits and refunds. (Graph description, meaning unchanged.)

The limits now have **draft values**, set by The Board as policy content on 10 December 2026 (open register 3, P-31: the recommended option, relative to budget; the percentages are `mgmt-strategy-governance`'s proposal and rest on no stated source):

- **Outside buying:** one purchase up to 10% of the team's approved yearly budget.
- **Delegated signature:** within that limit, a term of 12 months or less, on standard terms. The limit applies to purchases only; a customer contract follows the approval of Sales & customer contracts (The Board, K-17, 10 December 2026). A customer contract is measured by its total value over the committed term after discounts; any contract with terms outside the published standard terms (liability, indemnity, extra credits, termination rights) goes higher whatever its value (P-62).
- **Team pricing:** a discount up to 20% off the published price; a credit or refund up to one month's fees. A negotiated discount counts as price; a non-price term counts against the signature limit; the Account executive may agree alone only terms within agreed plans and a discount range the team set by consensus (P-63). A credit or refund is measured as the 12-month total of discretionary credits and refunds to the same customer; credits promised in the signed contract do not count (P-64).
- **Upper cap:** the Management Team sets the upper dollar cap (The Board, K-18, 10 December 2026: not the board, as P-31 first said). Its rule is set (The Board, P-03, 11 December 2026, the recommended option, `mgmt-strategy-governance`'s Proposal): one purchase a team makes alone may not exceed the lower of P-31's 10% of the team's yearly budget and half of P-39's board line (2.5% of the company's annual operating budget). The same dollar figure caps one discount's value and one customer's credits and refunds over 12 months (P-64). The Management Team reviews it with each yearly budget. No dollar figure exists until the first operating budget is approved; before it, a team's "budget" is the product's funding envelope (bss4-046, P-01). The percentages are Proposals and are not checked against any Durion number. When the first operating budget is approved, the figure the rule gives is recorded in Governance; each team's own limit is the lower of that figure and 10% of its yearly budget, and the Management Team reviews it with each yearly budget (The Board, P-02, fifth open register, 11 December 2026: decide later, from the rule). Nothing more is chosen now for the buying, discount and signing limits: they are already set in relative form, all capped by that figure (The Board, P-05, fifth open register).
- **Renegotiated contracts:** a renegotiated contract, or an amendment that changes price, term, scope or terms, is measured against the limits again, as it will stand after the change, as a new contract on its new total value and term, and passes signature routing again. A renewal on unchanged terms, or an amendment that changes none of these, is not re-measured (The Board, P-32, fifth open register, 11 December 2026; draft).
- **Corporate purchases:** the team limits of P-31 do not bind purchases for the corporation; P-39 sets when such a purchase goes to the board. A purchase the Management Team makes as a team, from its own team budget, is bound by P-31 as for every team (P-05) (mgmt4-037; the corporate-purchasing contract is `mgmt-shared-operations`').

Business Support buying outside help or an outside training programme has no separate limit (P-05); nor has a Product Team's own AI model provider account (P-07), nor paid training in the Technical Team beyond its agreed training budget line (P-82, the Technical Team's). The values are drafts until published in Business Support's service catalog.

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team (Management domain map, Governance row; "Responsibilities confirmed in review": "Setting limits for outside buying, delegated contract signature and team pricing | Governance"). A subdomain says where the responsibility lives; it does not act.

Publishing the limits does not sit here: Business Support publishes them once, in its service catalog, in Service catalog & service levels ([Business Support policy](../../../business-support/knowledge-catalog/policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md)). Governance's record of the limits governs where the two differ (Strategy & Governance 5).

## Roles

- Accountable: Governance rules steward (`mgmt:role/governance-rules-steward`).
- Contributing: Chief executive officer (`mgmt:role/chief-executive-officer`), "agreement of the limits within the Management Team".
- In the journey *Setting and revising delegated limits*: the Enterprise risk officer and the Treasurer give risk and capital input (stage 2); the Chief technology officer and the Management consensus facilitator take part in the decision (stage 4); Business Support's Service catalog owner publishes (stage 5).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: setting the limits is a reserved decision by people; AI models the effect of candidate limits on teams and risk.

## Starts when

Limits are first needed, are due for review, or a team or Finance shows that a limit no longer fits (trigger of `mgmt:journey/delegated-limit-setting`; candidate). Drafting waits until the board has approved the risk appetite (Strategy & Governance 5; the risk appetite is in the board's reserved set, Strategy & Governance 1). The appetite comes from [Risk appetite setting](risk-appetite-setting.md), which this capability `requires` (open register item mgmt-066).

## Ends when

The limits the Management Team decided by consensus are in force and have been passed to Business Support's Service catalog & service levels for publication (context-map row "Delegated limits for outside buying, contract signature and team pricing | Out to the team"). The journey's outcome goes further (publication, guidance to teams, recording as operating rules); those steps belong to other capabilities.

## Exceptions

Settled by a recorded decision:

- Only three delegated limits exist: outside buying, delegated contract signature and team pricing (Strategy & Governance 5). A separate limit for service credits and refunds, or a "spending" limit, is asked for: none is set. Credits and refunds fall under the team pricing limit (Management domain map, Decisions from review, "Is there a separate delegated limit for service credits and refunds?").
- The limits are decided by the Management Team's consensus; they are not in the board's reserved set (Strategy & Governance 1).
- The limits reach teams only through Business Support's service catalog; Governance's record governs (Strategy & Governance 5).
- One limit-check rule is set here and applied by each team's own routing (Strategy & Governance 5); the check is not done here. It is made once, in Business Support's Signature routing, which Product Team contract and outside-service capabilities `require` and do not duplicate; the signer within the limit is a Contract support role on Governance's list (conflict 10).

Not settled; each is an open question:

- The Management Team does not reach a decision on a drafted limit (its own-deadlock route is recorded, but no source applies it to limits).
- A limit is changed while a team's price, purchase or contract made under the earlier limit is still running.

## Rules it depends on

- [The Management Team sets the delegated limits; Business Support publishes them in the service catalog](../../../business-support/knowledge-catalog/policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md) (Business Support Team, draft). The rule is Governance's; the entry was written in Business Support's catalog. No second entry was written here.
- [Contracts above a delegated signature limit are signed in Governance](../policies/contracts-above-delegated-limits-signed-in-governance.md) (Management Team, draft), point 3.
- Operating model, Product Teams and decision rights (evidence, not policy): a team decides "pricing and its own purchases and vendors within limits". No catalog entry.

No external constraint is stated. Whether Delaware (US) law or the corporate documents fix who may delegate authority to sign or to bind the company, and whether the board must act, is not in the RAG. Canada is not covered.

## Used by

- `mgmt:journey/delegated-limit-setting`, stage 3, "Drafting of the limits". In the same journey, stage 2 ("Risk and capital input") uses [Risk appetite setting](risk-appetite-setting.md), where a revision of the appetite may also be drafted (open register 2, mgmt2-038), and stage 1 ("Collection of evidence on current limits") reads the number of exceptions to the team pricing limit from the records of [Above-limit price decision](above-limit-price-decision.md); no separate count is kept (mgmt2-058). Purchase exceptions recorded in [Above-limit purchase decision](above-limit-purchase-decision.md) are evidence for reviewing the outside-buying limit too, read as a count and a reason, never changing a limit on their own (open register 3, mgmt3-062).
- Also, per the graphs: `bss:journey/pricing-advice`, `bss:journey/profit-rule-or-limit-change-impact`, `bss:journey/buying-rule-change-propagation`, `bss:journey/delegated-limits-publication`; `pt:journey/product-purchase-to-payment`, `pt:journey/price-and-plan-change`, `pt:journey/pricing-limit-change`.

## Specification

[`../specifications/delegated-limit-setting.feature`](../specifications/delegated-limit-setting.feature)

## Contract

[`../contracts/delegated-limit-setting.md`](../contracts/delegated-limit-setting.md) (draft). Cross-domain: [`../contracts/governance-to-service-catalog-service-levels-delegated-limits.md`](../contracts/governance-to-service-catalog-service-levels-delegated-limits.md) (draft).

## Open questions

1. *Draft values set* (The Board, P-31, P-62 to P-64; see the top of this entry): relative to each team's approved yearly budget and published prices. Left open: the upper dollar cap's figure, which follows from P-03's rule once the first operating budget is approved; it is then recorded in Governance (P-02, fifth open register). Settled (The Board, P-03, 11 December 2026): the cap's rule. Settled (The Board, C-01 and C-02, 11 December 2026): signature routing checks no value for a customer contract and applies P-62's non-standard-terms rule; a contract with no purchase (an NDA, a research agreement, a settlement) goes to the Management Team for signature, because no recorded limit covers a contract with no value. Settled (The Board, K-18, 10 December 2026): the Management Team sets the cap, not the board, so P-31's "The board sets an upper dollar cap" is replaced and the limits stay outside the board's reserved set (Strategy & Governance 1).
2. Settled on 7 December 2026: the Management Team decides a limit by consensus and the board does not approve it (Strategy & Governance 1).
3. Settled on 7 December 2026: only three limits exist; there is no "spending" limit (Strategy & Governance 5). The Management context map's row to Product Teams still reads "Pricing, spending, outside-buying and signature limits out" and needs correcting.
4. Settled on 7 December 2026: the limits are published once, through Business Support's service catalog, and Governance's record governs (Strategy & Governance 5). The same context-map row still sends the limits to Product Teams directly.
5. What evidence a limit must rest on, beyond the board-approved risk appetite, which drafting waits for. The journey collects spend, pricing advice and guidance (stage 1) and capital input (stage 2); no source says these are required, and no context-map row carries them to Governance. Two pieces of evidence are settled: stage 1 reads the number of above-limit price exceptions from the recorded exceptions (open register 2, mgmt2-058), and purchase exceptions as a count and a reason (open register 3, mgmt3-062).
6. When a new limit takes effect, and what happens to commitments made under the earlier one.
7. *Settled in part* (P-05, mgmt4-037): a purchase the Management Team makes from its own team budget is bound by P-31 as for every team; Business Support's outside help and training, a Product Team's own AI model provider account (P-07) and the Technical Team's paid training within its budget line (P-82) have no separate limit. Still open: whether the signature and pricing limits apply to the Business Support and Technical Teams as they do to Product Teams.
8. *Settled* (The Board, P-02 and P-03, 11 December 2026): the cap and each team's limit are reviewed with each yearly budget.
