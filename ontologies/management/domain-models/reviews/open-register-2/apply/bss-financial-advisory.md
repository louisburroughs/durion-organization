---
id: mgmt:domain-model/review/open-register-2/apply/bss-financial-advisory
status: draft
owner: Business Support Team
---

# Second open register: apply notes, bss-financial-advisory

Items read: bss2-018, bss2-020, bss2-021, bss2-023 and mgmt2-007 (FINAL-SET.md, named first), and mgmt2-004, mgmt2-005 and mgmt2-006, which change files of Product economics & profit participation. mgmt2-002 and mgmt2-003 change only Management files and the Management graph (`mgmt-finance-investor-relations`); nothing of mine changes for them. No W row in `register-business-support.md` or any other register names `bss-financial-advisory` first. Not mine to apply: bss2-019 (R, the approver role of `issue-profit-participation`) and bss2-022 (P, envelope and funding for products not yet profitable), left open; bss2-024 and bss2-069 are duplicates (of mgmt2-007 and mgmt2-001). None of my files says "Governance team" or carries founder-hiring wording.

## Changed

| Item | File | Change |
| --- | --- | --- |
| bss2-018 | `ontologies/business-support/knowledge-catalog/capabilities/profit-participation-calculation.md` | Open question 3: adds the decision (stage 4 of `bss:journey/profit-participation-calculation` uses `mgmt:capability/calculated-allocation-confirmation`; this capability `requires` it; the reverse `relates_to` is replaced, Board answer 2). Source line added. |
| bss2-018 | `ontologies/business-support/knowledge-catalog/contracts/profit-participation-calculation.md` | Precondition 5 names the `requires` edge and stage 4. Related capabilities: new row `requires` `mgmt:capability/calculated-allocation-confirmation`. Open question 2 updated. Source line added. |
| bss2-018, bss2-021, mgmt2-005, mgmt2-006 | `ontologies/business-support/knowledge-catalog/specifications/profit-participation-calculation.feature` | Scenario "A figure Accounting & financial reporting does not confirm is not issued": the decline comes with a reason (which team's figure or which total does not agree with the books) and the recalculation starts from that reason. Scenario "A team's profit participation is calculated under the rules in force": the issued profit participation lands in Team budget & P&L. Source lines added. |
| bss2-020, mgmt2-006 | `ontologies/business-support/tools/operations/profit-participation-calculation.yaml` | Event `mgmt:event/calculated-allocation-confirmation/calculated-allocation-confirmed` (consumed by `issue-profit-participation`): its fact is the confirmed outcome only. New consumed event `mgmt:event/calculated-allocation-confirmation/calculated-allocation-declined`, operation `propose-profit-participation`, on the cross-domain contract `mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules`. `issue-profit-participation` `open_note`: the event id is settled (no longer "to mirror"); the approver role is named as the open role question bss2-019. `open_questions`: the decisions added. |
| mgmt2-005, mgmt2-006 | `ontologies/business-support/tools/operations/profit-participation-calculation.yaml` | `propose-profit-participation`: new input "A decline of the calculated allocation, with its reason" from `mgmt:subdomain/accounting-financial-reporting`, `required: conditional`, no personal data. Verbs, approvals and error codes unchanged. |
| mgmt2-004, mgmt2-005, mgmt2-006, bss2-020 | `ontologies/business-support/knowledge-catalog/contracts/profit-participation-calculation.md` | Inputs: the confirmation row names the confirmed event (confirmed outcome only); new input row "Decline of the calculated allocation, with its reason" on the declined event. Precondition 5 states the three tests of the confirmation (mgmt2-004), pointing to the Management contract as governing. Error row `bss.declined.allocation-not-confirmed-by-accounting`: the reason is kept with the calculation and the recalculation starts from the decline event. Source lines added. |
| mgmt2-004, mgmt2-005, mgmt2-006, bss2-020, bss2-021 | `ontologies/business-support/knowledge-catalog/capabilities/profit-participation-calculation.md` | Exception "does not confirm": the decline carries its reason and arrives on its own event. Open question 3: the events, the three tests and the landing of the issued participation are stated. Source lines added. |
| bss2-021 | `ontologies/business-support/knowledge-catalog/contracts/profit-participation-calculation.md` | Output "The team's profit participation": the issued profit participation itself lands in Team budget & P&L, read by Profit participation allocation (and Pricing & subscriptions). |
| bss2-021 | `ontologies/business-support/knowledge-catalog/contracts/product-economics-profit-participation-to-profit-participation-allocation-profit-participation.md` | The stale sentence "Both maps' rows still end in Profit participation allocation" is replaced by the decision: the issued participation itself lands in Team budget & P&L; the edge to `pt:subdomain/team-budget-pl` stays; the Business Support row already says so; the Product Team row (line 272) is for the cartographer. Exposed row updated. Source line added. |
| bss2-023 | `ontologies/business-support/knowledge-catalog/capabilities/funding-and-phasing-options.md` | Exceptions: "No fitting alternative" and "More funding" move to settled (advice says no option fits and names what is missing, never a refusal; the team decides by consensus; the advice names the separate funding request to Product portfolio management, Product Team Finance 9, `pt-finance`'s clause). Open questions 5 and 6 closed by the decision. Source lines added (bss2-023; Product Team Finance 9). |
| bss2-023 | `ontologies/business-support/knowledge-catalog/contracts/funding-and-phasing-options.md` | Output "A funding case for the Management Team" (Open) replaced by two outputs: "That no option fits, and what is missing" and "The route for more funding, named". New guarantee 7. Error rows for `bss.undecided.funding-beyond-budget-route` and `bss.undecided.no-fitting-alternative` become "None: not an error", replaced by guarantee 7. Open question 4 closed. Source lines added. |
| bss2-023 | `ontologies/business-support/knowledge-catalog/specifications/funding-and-phasing-options.feature` | New scenario "When no alternative fits, the advice says so and names what is missing" (guarantee 7). Header comment no longer lists "an alternative that needs more funding" as unwritten. Source lines added. |
| bss2-023 | `ontologies/business-support/tools/operations/funding-and-phasing-options.yaml` | `propose-alternatives`: `bss.undecided.funding-beyond-budget-route` removed from errors. `issue-alternatives`: two outputs added (no option fits and what is missing; the route for more funding, named), guarantee 7 added, both `undecided` codes removed (errors now empty), `when_not_to_use` and `open_note` reworded; stays `open: true` (the record is still open). `open_questions`: the funding route line rewritten. |
| mgmt2-007 | `ontologies/business-support/knowledge-catalog/capabilities/budget-planning-advice.md` | "Used by": adds `mgmt:journey/yearly-pay-rate-adjustment`, stage 2 (the edge is in the Management graph; the stage's gap stays). Source line added. Contract and specification unchanged (they describe no journey stage this changes). |

## Graph changes needed

| Item | Team graph | Change (exact ids) |
| --- | --- | --- |
| bss2-018 | business-support | Add edge `bss:journey/profit-participation-calculation` `uses` `mgmt:capability/calculated-allocation-confirmation`, props `stage: 4`, `basis: "ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-018)"`. |
| bss2-018 | business-support | Remove the `gap` of stage 4 ("Return of the calculated allocations to the Management Team") of `bss:journey/profit-participation-calculation` ("Whether the Management Team confirms the figures before they are issued is not stated ..."), stale under bss2-018. |
| bss2-018 | business-support | Add edge `bss:capability/profit-participation-calculation` `requires` `mgmt:capability/calculated-allocation-confirmation`, props `basis: "ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-018); bss:catalog/contract/profit-participation-calculation, precondition 5"`, `note: "Issue runs only after Accounting & financial reporting has confirmed the returned allocation against the books."` |
| bss2-018 | management | Remove edge `mgmt:capability/calculated-allocation-confirmation` `relates_to` `bss:capability/profit-participation-calculation` (basis mgmt-077), replaced by the `requires` edge above (Board answer 2). `mgmt-finance-investor-relations` may already list this; apply once. |
| mgmt2-007 | management | Add edge `mgmt:journey/yearly-pay-rate-adjustment` `uses` `bss:capability/budget-planning-advice`, props `stage: 2`, `basis: "ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-007)"`. The stage's existing `gap` stays. `mgmt-human-resources` may also list this; apply once. |
| bss2-021 | business-support | None. The edge `bss:capability/profit-participation-calculation` `relates_to` `pt:subdomain/team-budget-pl` stays (checked, present). |

## Error codes needed

| Item | Team `errors.md` | Code | Change |
| --- | --- | --- | --- |
| bss2-023 | business-support | `bss.undecided.no-fitting-alternative` | Retire under the first-register mgmt-099 rule: no contract or tool design uses it now. Keep the row, mark it retired, deciding record open register 2 bss2-023, replacement: none (not an error; `bss:catalog/contract/funding-and-phasing-options` guarantee 7). |
| bss2-023 | business-support | `bss.undecided.funding-beyond-budget-route` | Retire under the same rule: no contract or tool design uses it now. Keep the row, mark it retired, deciding records Product Team decisions Finance 9 and open register 2 bss2-023, replacement: none (the advice names the team's separate funding request to Product portfolio management; guarantee 7). |
| bss2-023 | business-support | both codes above | Competency questions citing them (`ontologies/business-support/domain-models/competency-questions.md`, lines 405 and 406) are to be flagged for retest. |

No new code is needed: the decline event reuses `bss.declined.allocation-not-confirmed-by-accounting`, already defined.

## Context-map links implied

| Item | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| bss2-021 | Business Support, Product economics & profit participation (`bss:subdomain/product-economics-profit-participation`) | Product Team, Team budget & P&L (`pt:subdomain/team-budget-pl`) | Reword the existing Product Team row (Product Team context map, line 272, "team P&L explained (Profit participation allocation and Pricing & subscriptions read it there)", and its `.dot` edge, `context-map-teams.dot` line 142, label "team P&L explained") to include the issued profit participation, matching the Business Support row (line 179, "team P&L explained, profit participation, to Team budget & P&L ..."), which already says so. No new row; counts unchanged. | Unchanged (out to the team). For `context-map-cartographer`. |
| mgmt2-006 | Management, Accounting & financial reporting (`mgmt:subdomain/accounting-financial-reporting`) | Business Support, Product economics & profit participation | The row "profit rules ⇄ allocations" (Business Support) and "Profit participation rules out; calculated allocations back" (Management) also carries the confirmation and the decline with its reason, on two events. Row wording for `context-map-cartographer` (FINAL-SET mgmt2-006 knock-on); no new row. | Unchanged. |

## Domain map

None.

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| mgmt2-005, mgmt2-006 | `mgmt-finance-investor-relations` | `ontologies/management/tools/operations/calculated-allocation-confirmation.yaml` | `decline-calculated-allocation`: the reason as input and output; emits `mgmt:event/calculated-allocation-confirmation/calculated-allocation-declined` (consumed by `bss:operation/profit-participation-calculation/propose-profit-participation`); the confirmed event's fact becomes the confirmed outcome only; remove the open question on a decline event id. The Business Support side already consumes both ids. |
| mgmt2-006 | `mgmt-finance-investor-relations` | `ontologies/management/knowledge-catalog/contracts/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules.md` | Put the decline event, with its reason, on the cross-domain contract (FINAL-SET knock-on). |
| bss2-018, mgmt2-003 | `mgmt-finance-investor-relations` | `ontologies/management/knowledge-catalog/contracts/calculated-allocation-confirmation.md` | Related capabilities: the proposed reverse `relates_to` to `bss:capability/profit-participation-calculation` is replaced by the Business Support `requires` edge (Board answer 2). |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| bss2-023 | Retiring `bss.undecided.funding-beyond-budget-route` rests on the clause of bss2-023 that the advice names the separate funding request to Product portfolio management (Product Team decisions, Finance 9), applied to an alternative that needs more funding as well as to the no-fit case. A point to confirm if the steward reads the clause as covering only the no-fit case. |
| bss2-019 | R: the approver role of `issue-profit-participation` stays open under Management open question 13; the tool design names it as open. |
| bss2-022 | P: envelope and funding for products not yet profitable; `bss.undecided.funding-for-not-yet-profitable-product` stays in use. |
| bss2-021 | The Product Team row (line 272) quoted in the cross-domain contract's "Context-map link realized" section keeps its present wording until the cartographer rewords it. |
