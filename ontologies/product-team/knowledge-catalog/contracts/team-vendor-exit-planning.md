---
id: pt:catalog/contract/team-vendor-exit-planning
status: accepted
steward: pt:role/team-purchasing-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/team-vendor-exit-planning
graph_nodes: [pt:capability/team-vendor-exit-planning]
sources:
  - pt:catalog/capability/team-vendor-exit-planning
  - pt:catalog/specification/team-vendor-exit-planning
  - pt:catalog/capability/team-vendor-management
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - bss:catalog/policy/procurement-advice-is-advisory
  - bss:catalog/contract/contract-ending-and-transfer-support
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 13)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 15)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance other 18)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 11)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 11)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 16)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 8)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L3)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-054)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-005)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-26)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-053, Q-061, Q-062)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-34, R-37, pt3-032)
  - ontologies/management/domain-models/reviews/open-register-4/register-product-team.md (pt4-027)
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
---

# Team vendor exit planning: capability contract

Promises a Product Team, and those who rely on its preparation for losing or leaving a vendor, that a vendor dependency assessment and a vendor exit plan for one of the team's own vendors stand only on the team's consensus (R-37), and that a plan ends no contract and pays nobody. Written for `mgmt:journey/product-financial-wind-down`, stage 3 ("Settlement of the product's suppliers and withdrawal of cards"); what the plan holds when the product ends is left open. The capability sits in **Purchasing & outside services** (`pt:subdomain/purchasing-outside-services`). It is a draft of a candidate capability; all roles named are candidates, and "vendor dependency assessment", "vendor exit plan" and the grouping of inputs and outputs are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team vendor | Which team vendor the plan is for, with its signed contract | Purchasing & outside services (team vendor record; `pt:capability/team-vendor-management`) | *Proposed:* Open: yes where the vendor, its signatory or its contact is a person; held in Purchasing & outside services | always |
| What the product's reliability depends on | Which vendor services the product's reliability depends on: the published vendor services, and the notice that a vendor has failed or is failing (Product Development 11) | SRE (Product Team; graph), on the row "SRE | Purchasing & outside services | Vendor services the product depends on; vendor failure notice" (Product Development 11) | no | *Proposed:* Open (question 5); the failure notice, when a vendor fails |
| Contract support's help with a single vendor's exit | Help ending the vendor's contract, and what the contract obliges on the return of data (Legal 11) | Contract support (Business Support Team), through Contract ending and transfer support. Open: no context-map row carries it (question 4) | Open, as above | when the plan is used to leave one vendor |
| The chosen hosting or provider | The hosting or provider Product engineering chose as an architecture choice, so its dependency can be assessed (Product Development 16) | Product engineering, on the row "Product engineering | Purchasing & outside services | Hosting or provider chosen, to buy" (Product Development 16) | no | when the vendor is hosting or a provider chosen there |
| *Proposed.* The cost of a second source or replacement vendor | What a second source or a replacement would cost | Team finance steward (graph contributing role); Team budget & P&L, same domain | no | when the plan names a second source or a replacement |
| The drafted assessment and plan | How far the product depends on the vendor, and how it would be replaced, with a second source and the return of data, as drafted | Purchasing & outside services; Team purchasing coordinator | *Proposed:* Open: the kinds of data the vendor holds may include personal data (question 8) | always |
| The approval of the plan | That the Product Team has agreed the drafted plan by consensus, or declined it (third open register, R-37, The Board, 10 December 2026; replaces the Team purchasing coordinator's approval under Finance 15 with Finance 7) | Consensus decisions & escalation (`pt:capability/consensus-decision-making`); recorded by the Consensus facilitator (R-34); the Team purchasing coordinator prepares the draft | no | always, before a plan stands |
| Vendor dependency advice; renewal and exit advice | Business Support's advice on the vendor, advice only: Business Support drafts no plan for the team (Finance 15). Renewal and exit advice covers a vendor already failing | Vendor management (Business Support Team), over the row "sourcing and vendor advice", as `bss:event/vendor-dependency-advice/vendor-dependency-advice` and, for the exit side only, `bss:event/renewal-and-exit-advice/renewal-and-exit-advice` (open register 2, Q-053, 10 December 2026) | no | when the team asks for it; never a precondition |
| Notice that a model changes or is ending | That an AI model provider the product depends on changes a model or ends its support | Product engineering (Product Team), which receives it from Automation & agent tooling (Technical Team) and passes it on inside the team (Finance other 18; pt-054: `pt:capability/live-product-maintenance` passes it), on the row "Product engineering | Purchasing & outside services | Model change notice" | no | when the vendor is a model provider |
| *Proposed.* The decision that the product ends | That the Management Team has decided to retire, sell or spin off the product | Open: no context-map row carries it to this subdomain; the journeys show it reaching the team through Product retirement execution (question 2) | no | when the plan is used in a wind-down |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The vendor dependency assessment | How far the product depends on the team vendor | Purchasing & outside services; Team purchasing coordinator | no by kind; Open (question 8) |
| The vendor exit plan | How the vendor would be replaced, with a second source and the return of data, and that it was approved | Purchasing & outside services; Team purchasing coordinator | Open (question 8) |
| The decision to leave the vendor | The approved vendor exit plan, once the team has agreed it by consensus | DevOps (Product Team, Product Development), on the row "Purchasing & outside services \| DevOps \| The decision to leave the vendor (the approved vendor exit plan)" (pt3-032), as `pt:event/team-vendor-exit-planning/vendor-exit-plan-approved` under [`purchasing-outside-services-to-devops-vendor-exit-plan`](purchasing-outside-services-to-devops-vendor-exit-plan.md) (fourth open register, pt4-027; draft names) | Open (question 8) |
| Supplier risk the team reports | The risk of losing the team vendor, with the dependency and second-source view; kept as the team's own result and given as an input to the team's one risk report (L3) | Team risk reporting (`pt:capability/team-risk-reporting`, Project management), which sends the report to Enterprise risk; the financial part is read through `pt:capability/financial-risk-reporting`. Nothing goes to Enterprise risk by a route of its own | no |

## Preconditions

1. The provider is a team vendor: its signed contract is in the team vendor record (scenario "An exit plan for a team vendor stands once the team agrees it", first Given; made true by `pt:capability/team-vendor-management`, guarantee 1). Whether a plan may be prepared earlier is Open (question 6).
2. The vendor is not one every product depends on (scenario "Exit planning for a vendor every product depends on stays with Procurement").
3. Before a plan stands: the Product Team has agreed it by consensus (third open register, R-37, The Board, 10 December 2026; this replaces the Team purchasing coordinator's approval that rested on Finance 15 and Finance 7; scenario "An exit plan for a team vendor stands once the team agrees it"). A decision to leave the vendor is likewise the team's by consensus (Team vendor management, guarantee 10).

## Guarantees

1. Once approved, the vendor dependency assessment and the vendor exit plan stand for the team vendor, and the plan says how the vendor would be replaced, with a second source and the return of data (scenario "An exit plan for a team vendor stands once the team agrees it").
2. A drafted plan that is not approved does not stand, *Proposed:* and no risk is recorded as accepted by it (scenario "A drafted exit plan that the team does not agree does not stand").
3. No exit plan is prepared here for a vendor every product depends on; its supplier risk and exit planning stay with Procurement (scenario "Exit planning for a vendor every product depends on stays with Procurement").
4. Advice on dependency or exit never approves or refuses anything; the plan changes only on the team's consensus (R-37) (scenario "Advice on dependency and exit leaves the decision with the team").
5. A plan ends no contract, gives no notice, signs nothing and pays no supplier (scenario "An exit plan ends no contract and pays no supplier").
6. Business Support's advice is advice only: it drafts no assessment or plan for the team, and for a vendor already failing the advice comes from Renewal and exit advice (scenarios "Advice on dependency and exit leaves the decision with the team" and "A vendor already failing is met with renewal and exit advice"; Finance 15).
7. A product's end leaves shared vendors and their contracts with Procurement untouched (scenario "A product's end leaves shared vendors untouched"; Finance 13).
8. A model change or end notice reaches this capability from Product engineering, inside the team, not directly from the Technical Team (scenario "A model change notice reaches the team's buying through Product engineering"; Finance other 18; needs agreement from `pt-product-development`). Both hold (L4-26, The Board, 11 December 2026): the notice is addressed to Product engineering; the team's purchasing coordinator acts on the vendor account.
9. Once the team has agreed an exit plan by consensus, the plan reaches DevOps as the decision to leave the vendor; a drafted plan never does, and sending it ends no contract and gives no notice (guarantee 5) (scenario "Only an agreed exit plan reaches DevOps"; pt3-032; fourth open register, pt4-027).

It promises nothing about what a dependency assessment tests, about what is settled with a supplier when the product ends, or about who carries out an exit (questions 2, 3 and 5).

## Error behaviour

Codes marked *new* are proposed in the notes for the team's `contracts/errors.md`. No scenario covers the `undecided` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A plan is asked for and the provider is not in the team vendor record (precondition 1) | `pt.not-found.team-vendor-not-found` | Nothing is drafted | Check whether a contract was signed and filed |
| A plan is asked for a vendor every product depends on (precondition 2) | `pt.not-permitted.shared-vendor-exit-planning-stays-with-procurement` (*new*) | No plan is prepared in the team (guarantee 3) | Procurement (Management Team) holds the supplier risk and the exit planning |
| *Proposed.* A vendor exit plan is looked for and none exists for the team vendor | `pt.not-found.vendor-exit-plan-not-found` (*new*) | Nothing is returned | Ask for a plan to be drafted |
| A vendor exit plan is asked for and only a draft exists that the team has not agreed (precondition 3) | `pt.not-ready.vendor-exit-plan-not-approved` (*new*) | The draft is not given as the plan | Bring the draft to the team's consensus decision |
| The team declines the drafted plan | `pt.declined.vendor-exit-plan-not-accepted` (*new*) | The draft does not stand; *Proposed:* no risk is recorded as accepted (guarantee 2) | Correct the draft and propose it again |
| The team does not reach consensus on the drafted plan | `pt.declined.consensus-not-reached` (existing) | No plan stands; an earlier agreed plan is unchanged | Keep working on it; if the team cannot agree, Business Support facilitates, then the Management Team decides, and its decision binds the team once the team and facilitation have both failed (K-03) (third open register, E-0 to E-2) |
| A plan is offered as the ending of a contract, a notice to the vendor or a payment to a supplier | `pt.not-permitted.exit-plan-ends-no-contract-and-pays-nothing` (*new*) | No contract is ended and nobody is paid by the plan (guarantee 5) | Have the notice or termination prepared in Contract support; pass purchases on to Payables |
| *Proposed.* A plan is to be drawn up or used because the product is retired, sold, spun off or transferred, and it must say what is ended, what passes on and what is settled | `pt.undecided.vendor-exit-at-product-end` (*new*) | Nothing is assumed about what is ended, assigned or settled | Stop and raise the open question (questions 2, 3 and 9) |
| *Proposed.* The dependency assessment or the exit plan is to be read by, or passed to, a subdomain outside Purchasing & outside services that no context-map row links for it | `pt.undecided.vendor-exit-handover-not-agreed` (*new*; narrowed in open register 2: supplier risk, the reliability dependency and failure notice, and the model change notice are settled by L3, Product Development 11 and 16, and Finance other 18 with pt-054, travel on drawn rows and no longer raise it) | Nothing crosses on an unrecorded link | Stop and raise the open question (question 4) |

## Rules enforced

- `mgmt:catalog/policy/corporate-buying-sits-in-procurement`: precondition 2 and guarantee 3 (point 1; Management domain map decision on vendors every product depends on), and the team's own vendors (point 2).
- `bss:catalog/policy/procurement-advice-is-advisory`: guarantee 4.
- Guarantee 5 rests on the Product Team domain map ("The Management Team's Payables pays") and on `bss:catalog/contract/contract-ending-and-transfer-support`, guarantee 3, not on a Product Team rule entry.
- The invariant "consensus, never voting" ([`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)): precondition 3 (the plan stands on the team's consensus, R-37).
- Precondition 3 rests on The Board's role answer R-37 (third open register), which replaces the Team purchasing coordinator's approval drawn from Finance 15 and Finance 7. Guarantees 6 to 8 rest on Finance 15, Finance 13 and Finance other 18.

## Related capabilities

Edges within `mgmt:journey/product-financial-wind-down` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/team-vendor-exit-planning` | parallel_with | `mgmt:capability/team-purchase-payment` | Both in stage 3; no source shows either using the other's output (what the plan passes to Payables is question 2) |
| `pt:capability/team-vendor-exit-planning` | parallel_with | `mgmt:capability/company-card-administration` | Both in stage 3; no source shows either using the other's output |
| `pt:capability/team-vendor-exit-planning` | precedes | `mgmt:capability/provision-and-liability-accounting` | Stage 3 before stage 4. Order only: no row carries what is still owed to a supplier |

Outside this journey, in the graph: `pt:capability/vendor-data-recovery` `requires` `pt:capability/team-vendor-exit-planning` (The Board's answer C-26, item 4; Q-065: the recovery's input "The decision to leave the vendor", its precondition 2, comes from the approved plan; `pt:journey/team-vendor-exit`, stages 2 and 4). The capability no longer `relates_to` `mgmt:subdomain/procurement` (Q-061 option A) or `mgmt:subdomain/enterprise-risk` (Q-062): the boundary with Procurement stays in precondition 2, guarantees 3 and 7, the `governed_by` edge to `mgmt:catalog/policy/corporate-buying-sits-in-procurement` and `pt.not-permitted.shared-vendor-exit-planning-stays-with-procurement`; supplier risk reaches Enterprise risk only inside the team's one risk report (L3; output "Supplier risk the team reports").

Not reported: an edge with `pt:capability/product-retirement-execution` (stage 2 here, but in `pt:journey/product-retirement` it runs before and after the ending of vendor contracts, and its contract takes "vendor arrangements ended" as an input from the Team purchasing coordinator; the order is not one direction); a `requires` on `pt:capability/team-vendor-management` (precondition 1; that capability is not in this journey).

## Links

- Capability entry: [`../capabilities/team-vendor-exit-planning.md`](../capabilities/team-vendor-exit-planning.md)
- Specification: [`../specifications/team-vendor-exit-planning.feature`](../specifications/team-vendor-exit-planning.feature)
- Rules: [`corporate-buying-sits-in-procurement`](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md); [`procurement-advice-is-advisory`](../../../business-support/knowledge-catalog/policies/procurement-advice-is-advisory.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): Product Team domain map, "Who places a team's orders and manages its vendors?" and "Who watches the risk from AI agents and from the AI model providers they depend on?"; Management domain map, "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?".
- Cross-domain contracts it relies on: [`sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice`](../../../business-support/knowledge-catalog/contracts/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md) (Business Support's; carries the advice). Written here: [`purchasing-outside-services-to-devops-vendor-exit-plan`](purchasing-outside-services-to-devops-vendor-exit-plan.md), which carries the approved plan to DevOps (fourth open register, pt4-027).

## Open questions

For the steward:

1. Settled again (third open register, R-37, The Board, 10 December 2026): the exit plan is approved by the team's consensus, not by the accountable role alone as Finance 15 with Finance 7 had it. The specification's approval scenarios are reworded; the graph's roles for the approval are to follow (see the apply-3 notes; The Board confirmed on 10 December 2026 that R-37 governs over Finance 7 and 15 on this point, K-14).
2. **What the capability does when the product ends**, where nothing is replaced, and what it hands to Payables and Company card administration at stage 3. Shared vendors are left untouched (Finance 13). Settled in part (Finance & Investor Relations 8): the product's retirement execution ends the vendors and hands final invoices and cards to Payables, so this plan hands Payables nothing itself (guarantee 5). Whether the stage moves to another capability is still open.
3. **Who carries out the exit** (notice, ending of the contract, return of data): the Product Team or the Management Team, and where.

Parked:

4. **Hand-overs with no context-map row**: settled in part (checked in open register 2, confirmation 16). Drawn: from SRE (vendor services and failure notice, Product Development 11); from Product engineering (the model change notice, Finance other 18 and pt-054; the hosting or provider chosen, Product Development 16); to Project management (the team's own vendor risk result, an input to the team's risk report, L3). Nothing crosses to Procurement for a team vendor: its supplier risk goes only into the team's risk report (pt2-005), and a vendor every product depends on stays with Procurement (guarantee 3). Still open: who outside the subdomain may read the assessment or the plan, and the way back of Contract support's help with a single vendor's exit (the row "Requests for support with a single team vendor's exit" runs one way, out to Business Support).
5. **What a dependency assessment tests**, and when a vendor counts as one the product depends on.
6. **Whether a plan may be prepared before the provider is a team vendor.**
7. **Whether the assessment and the plan belong to the team vendor record**, and so to the retention schedule and legal holds.
8. **Personal data**: the kinds of data a vendor holds, and a vendor's contact, where the plan names them.
9. **Sale, spin-off or transfer**: the plan for a vendor whose contract is assigned and not ended.
