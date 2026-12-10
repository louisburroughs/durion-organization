---
id: mgmt:review/open-register-2-confirm-apply-2-bss-legal
status: draft
owner: bss-legal
---

# Apply 2, step 1: bss-legal (Legal: Contract support, Regulatory & compliance advisory, Intellectual property support)

Sources read: [`../APPLY-2.md`](../APPLY-2.md), [`../BOARD-ANSWERS.md`](../BOARD-ANSWERS.md), [`../ROUND-3-OUTCOME.md`](../ROUND-3-OUTCOME.md) (no Legal item), [`../ROUND-2-OUTCOME.md`](../ROUND-2-OUTCOME.md), [`../CHOICES.md`](../CHOICES.md) (C-26). Items that touch Legal's capabilities: Q-105, Q-106, Q-107 (W-53), Q-129 (W-17, W-60; Legal's part only), Q-097 (W-14; wording only), Q-084 (W-18), Q-052 (already applied on the Product Team side), Q-046 (no change), and C-26 item 3 (Q-064), which waits for this agent. Nothing was committed.

## C-26 item 3 (Q-064): Legal's position

**Can live with it.** Redraw `pt:capability/customer-environment-and-data-migration` `parallel_with` `bss:capability/contract-ending-and-transfer-support` as `pt:capability/vendor-data-recovery` `requires` `bss:capability/contract-ending-and-transfer-support`.

Why:

- The old edge rests on a stage that no longer uses `customer-environment-and-data-migration` (pt2-051), so it is wrong as drawn; leaving it would be worse than either redraw or removal.
- `requires` states what is already decided and written on both sides: Legal 11 ("what the vendor contract obliges on data return passes to the capability that recovers the data"), bss-037 (the Legal 11 row runs from Contract ending and transfer support to Product Team DevOps), guarantee 7 and the output "What a vendor contract obliges on data return" of `bss:catalog/contract/contract-ending-and-transfer-support`, and precondition 1 ("needed: always") of `pt:catalog/contract/vendor-data-recovery`. The edge adds no new dependency.
- It does not turn Legal into a gate. Contract ending and transfer support starts only on the team's own request for support (Legal 11; precondition 1 of Legal's contract), approves nothing about the recovery and decides nothing for the team (guarantee 3 of Legal's contract; guarantee 4 of the recovery contract). Legal 6 (advice on request, never a fixed step) is met: what the recovery waits for is the fact of what the contract obliges, which Legal 11 puts on this path, not an approval.

Condition, wording only (needs agreement from `pt-product-development`, whose graph holds the edge): the edge's props say so, for example

```yaml
  - from: pt:capability/vendor-data-recovery
    to: bss:capability/contract-ending-and-transfer-support
    type: requires
    props:
      basis: "Legal 11; open register bss-037; open register 2 pt2-051; second confirmation cycle C-26 item 3 (Q-064)"
      condition: "Only the data-return terms of the ending vendor contract, passed on the Legal 11 row after the team asked Contract ending and transfer support for support"
      note: "Precondition 1 of vendor-data-recovery holds only because Contract ending and transfer support passed what the vendor contract obliges on data return (its guarantee 7). It approves nothing about the recovery; replaces customer-environment-and-data-migration parallel_with contract-ending-and-transfer-support."
```

What would change Legal's mind: a reading of the edge, or a later change to either contract, that has Contract ending and transfer support approve or sign off the recovery, or that lets a team's exit stop for want of Legal's approval rather than for want of the contract's terms.

Because the item is held until this agreement is recorded, Legal has **not** changed its own files for it (see Open points 1).

## Changed

| Item | File | Change |
| --- | --- | --- |
| Q-107 (W-53) | `ontologies/business-support/knowledge-catalog/contracts/ip-assignment-preparation.md` | Input "That a handed-over assignment was declined" now names the two-way row "IP assignments and registrations for approval; the decision back"; error row `bss.undecided.ip-assignment-decision-return-message` removed; open question 3 closed (the Management event still to be named by Governance). |
| Q-107 | `ontologies/business-support/tools/operations/ip-assignment-preparation.yaml` | `propose-prepared-ip-assignment`: code removed from `errors`; input note reworded; open question on the decision back reworded. |
| Q-107 | `ontologies/business-support/knowledge-catalog/capabilities/ip-assignment-preparation.md` | Open questions 4 and 11 closed. |
| Q-107 | `ontologies/business-support/knowledge-catalog/contracts/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval.md` | **Widened to registrations and the decision back, id kept** (version 0.2.0): `carries`, title, Exposed (adds the prepared registration application and the decision back), Required, Permitted interactions, error table (adds `bss.not-ready.ip-registration-application-not-approved` and `bss.not-ready.ip-registration-not-approved-by-management`, both existing codes; drops `bss.undecided.ip-assignment-decision-return-message`), an Events table, links, sources and open questions. |
| Q-107 | `ontologies/business-support/tools/operations/ip-registration-preparation.yaml` | New `events` entry: `bss:event/ip-registration-preparation/prepared-ip-registration-for-approval`, `emits`, emitted by `approve-prepared-ip-registration-application`, under the widened contract, counterpart `mgmt:subdomain/product-portfolio-management`. Open note and open questions reworded. |
| Q-107 | `ontologies/business-support/knowledge-catalog/contracts/ip-registration-preparation.md` | Links: relies on the widened cross-domain contract and names the event; open question 1 reworded. |
| Q-107 | `ontologies/business-support/knowledge-catalog/contracts/ip-recording.md` | Output "The record kept for the IP owner" reads on the one-IP-record row, no report message; error row `bss.undecided.ip-record-report-to-owner` removed; open question 6 closed for that half. |
| Q-107 | `ontologies/business-support/tools/operations/ip-recording.yaml` | `read-ip-record-entry`: code removed from `errors`; open question on events reworded. |
| Q-129 | `ontologies/business-support/knowledge-catalog/contracts/ip-recording.md`, `.../tools/operations/ip-recording.yaml` | The bundle's notice travels the two-way Catalog stewardship & change control row (as widened by Q-129); `bss.undecided.ip-asset-notice-route` kept, narrowed in the contract's "When" to assets other than a product's ontology bundle; open question 2 reworded. |
| Q-106 | `ontologies/business-support/knowledge-catalog/contracts/legal-awareness-training.md` | Output "Training delivered" is a count of participants per team and session, held in Regulatory & compliance advisory, no names, not personal data; new guarantee 7; error row `bss.undecided.training-participant-record` removed; open question 6 closed (evidence part left open); source added. |
| Q-106 | `ontologies/business-support/knowledge-catalog/specifications/legal-awareness-training.feature` | New scenario "Only a count of participants per team and session is recorded"; header sources and "not covered" note updated. |
| Q-106 | `ontologies/business-support/tools/operations/legal-awareness-training.yaml` | `record-training-delivered`: input "The number of participants per team for the session" added; guarantee 7 added; code removed from `errors`; `when_not_to_use` and open note reworded. |
| Q-106 | `ontologies/business-support/knowledge-catalog/capabilities/legal-awareness-training.md` | Open question 7 closed. |
| Q-105 | `ontologies/business-support/knowledge-catalog/contracts/outside-counsel-engagement.md` | Precondition 5 no longer limited to a capacity shortfall: Business Support buys outside counsel for its own legal work from its own team budget, against the published outside-buying limit, through the purchase stage; Procurement Advisory advises on request only. Inputs "The outside-buying limit" and "The completed purchase" needed for every engagement. Guarantee 4 adds that a matter that becomes a claim passes to Disputes & claims, and the "one counsel relationship" reading. Error row `bss.undecided.outside-counsel-buying-and-budget` removed; open question 2 closed; sources added. |
| Q-105 | `ontologies/business-support/knowledge-catalog/specifications/outside-counsel-engagement.feature` | Two new scenarios: "Outside a capacity shortfall Business Support buys outside counsel for its own legal work the same way" and "A matter that becomes a claim passes to Disputes & claims"; header updated. |
| Q-105 | `ontologies/business-support/tools/operations/outside-counsel-engagement.yaml` | `hand-over-counsel-brief`: limit and purchase inputs `required: always`; code removed from `errors`; `when_not_to_use`, open note and open question reworded. |
| Q-105 | `ontologies/business-support/knowledge-catalog/capabilities/outside-counsel-engagement.md` | Settled points and open question 2 reworded; "who buys" replaced by role question bss-014. |
| Q-097 | `ontologies/business-support/knowledge-catalog/capabilities/legal-obligation-tracking.md` | Open question 4 reworded: no row from Regulatory & compliance advisory is needed (Legal 14); Marketing methods & training reads the register on its own row (Q-097); no second channel. |

No new capability, no new command (C-06) and no mode change touches Legal. The checks were not run from this pass (no shell in this step); the steward's run covers them.

## Graph changes needed

1. **C-26 item 3 (Q-064), once this agreement is recorded** (Product Team graph, `ontologies/product-team/knowledge-graph/graph.yaml`, about line 27185): remove `pt:capability/customer-environment-and-data-migration` `parallel_with` `bss:capability/contract-ending-and-transfer-support`; add `pt:capability/vendor-data-recovery` `requires` `bss:capability/contract-ending-and-transfer-support` with the props above.
2. Nothing else. The `bss:journey/outside-counsel-engagement` stage 2 carries no gap text in the graph, so Q-105 needs no journey change. The new scenarios add no graph node (the specifications' `Document` nodes already exist).

## Error codes needed (Business Support `errors.md`)

| Action | Code | Meaning or note | Source |
| --- | --- | --- | --- |
| Retire, no replacement | `bss.undecided.ip-assignment-decision-return-message` | The decision comes back on the two-way row and the widened cross-domain contract. No contract or tool design cites it after this pass. | Q-107 |
| Retire, no replacement | `bss.undecided.ip-record-report-to-owner` | The one IP record is read where it is kept (Legal 16); no report message. No contract or tool design cites it after this pass. | Q-107 |
| Retire, no replacement | `bss.undecided.training-participant-record` | A count per team and session, no names (Legal's own decision for `legal-awareness-training`). No contract or tool design cites it after this pass. | Q-106 |
| Retire, no replacement | `bss.undecided.outside-counsel-buying-and-budget` | Business Support buys from its own budget against the published outside-buying limit, in or out of a shortfall; which role buys is role question bss-014. No contract or tool design cites it after this pass. | Q-105 |
| Narrow | `bss.undecided.ip-asset-notice-route` | "Notice of a new asset other than a product's ontology bundle is to reach Intellectual property support from another team, and no rule or context-map row carries it." The bundle's notice travels the Catalog stewardship & change control row (Q-129). Still raised by `ip-recording`. | Q-129 |
| Widen "Raised by" | `bss.not-ready.ip-registration-application-not-approved`, `bss.not-ready.ip-registration-not-approved-by-management` | Add the cross-domain contract `intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval`. | Q-107 |

The competency questions in `ontologies/business-support/domain-models/competency-questions.md` that cite these codes (about lines 877, 886, 1214, 2912 to 3014) are not Legal's to edit; flag them for a retest.

## Context-map links implied

No new row from this pass beyond those already in ROUND-2-OUTCOME section 3 a. The rows there that touch Legal, for `context-map-cartographer`:

- W-17 (Q-129): widen "Intellectual property support | The approved inventory from Catalog stewardship & change control, for recording the bundle as Durion IP by notice | Two-way" (Business Support `context-map.md` line 270) with "licence advice for the bundle, on the team's request", and add the Product Team mirror (Catalog stewardship & change control to Intellectual property support). Legal's contract `ip-recording.md` now cites the widened row.
- W-18 (Q-084): Technology research & experiments (Technical Team) to Contract support (Business Support), the research agreement for drafting as a partner contract; in the Business Support mirror Legal can live with either Technical wording, including "or that none was made".
- Q-107: the rows are already drawn (Business Support line 331; Management line 342); no change.

## Other domains' files

| Owner | File | Change |
| --- | --- | --- |
| `mgmt-strategy-governance` | `ontologies/management/tools/operations/ip-ownership-and-assignment-approval.yaml` | Add a `consumes` entry for `bss:event/ip-registration-preparation/prepared-ip-registration-for-approval` (contract `bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval`, counterpart `bss:subdomain/intellectual-property-support`) on the new registration approval or decline operation Q-107 names (`approve-ip-registration` / `decline-ip-registration`, ids Governance's). Name an `emits` event for the decision back (approved or declined, assignment or registration) under the same contract, counterpart `bss:subdomain/intellectual-property-support`; Legal will then add the `consumes` entries on `propose-prepared-ip-assignment` and `hand-over-ip-registration-filing`. Reword the open note of `read-ip-assignment-decision` and open question 1 ("no context-map row carries the decision back"; the row is drawn and the contract widened). |
| `mgmt-strategy-governance` | `ontologies/management/knowledge-catalog/contracts/ip-ownership-and-assignment-approval.md` | The open question that no row carries the decision back is closed by Q-107. |
| `pt-product-development` | `ontologies/product-team/knowledge-catalog/contracts/vendor-data-recovery.md` | When C-26 item 3 is applied: the Related capabilities row `vendor-data-recovery` `requires` `bss:capability/contract-ending-and-transfer-support` changes from held to drawn. |
| Business Support steward | `ontologies/business-support/knowledge-catalog/glossary.md` | Add "Prepared IP registration application" (an application to register a recorded IP asset, prepared by the third-party expert service and approved by the IP recorder before it is put forward for Product portfolio management's decision; nothing is filed by it). |

## Open points

1. **C-26 item 3:** once The Board or the steward records Legal's agreement above, Legal adds to `ontologies/business-support/knowledge-catalog/contracts/contract-ending-and-transfer-support.md` a Related capabilities row (`pt:capability/vendor-data-recovery` `requires` `bss:capability/contract-ending-and-transfer-support`, guarantee 7) and widens the table's scope note, which today lists only edges of `mgmt:journey/product-sale-or-spin-off`. Not done now, because the item is held.
2. **Q-107:** the Management event for the decision back is Governance's to name; until it is, Legal's two operations take the decision as an input fact with no `consumes` entry, and the tool check may warn on the new emitted event if Governance's consumer is not written in this apply.
3. **Q-106 (E):** which US states (and Canadian provinces) require a named record of who completed legally required training is evidence not in the RAG; where such an employer's record sits is for `mgmt-human-resources` and `bss-data-management-security`.
4. **Q-105 (R):** which role buys outside counsel stays role question bss-014; the outside-buying limit has no value (`bss.undecided.delegated-limit-values`).
5. **Q-084:** no source names an exact change to `contract-drafting` for a research agreement (a partner contract already sits there). Once W-18 is drawn, the contract's inputs could name Technology research & experiments as a requester; listed, not chosen.
6. **Q-052:** `bss:event/compliant-path-design/compliant-alternatives-given` still has no consumer; it goes to the operation of the asking subdomain and is the Product Team's to add (`compliant-path-design.yaml` open question unchanged).
7. **Q-046:** the stage 6 gap of `bss:journey/compliant-path-design` (referral of a legal question only Compliance can settle) stays open as it is.
