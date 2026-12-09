---
id: mgmt:domain-model/review/survey-knock-on/conflicts/apply/pt-go-to-market
status: draft
owner: Management Team (Governance)
---

# Applying conflicts 3, 8, 10, 15 and 24: pt-go-to-market

Decisions are in `../OUTCOME.md` (confirmed by The Board on 9 December 2026). All files named under Changed are in `ontologies/product-team/`. Conflicts 3, 8 and 24 needed no change to a file this domain owns (see Open points).

## Changed

| Conflict | File | What changed |
|---|---|---|
| 10 | `knowledge-catalog/capabilities/contract-signature-routing.md` | The capability `requires` and calls the one delegated-limit check in `bss:capability/signature-routing` and has no check of its own. Within the limit a Contract support role on Governance's list of delegated signatories signs, and Sales receives the signed result. Above the limit the capability sends the contract to Governance. Open questions 2 and 3 marked settled by conflict 10. Source line added. |
| 10 | `knowledge-catalog/specifications/contract-signature-routing.feature` | The within-limit scenario names the Contract support signatory and Sales receiving the result. The scenario "check made here" is replaced by "the one check is Signature routing's, which this capability calls". The header's not-covered note no longer lists the role holder. Source line added. |
| 10 | `knowledge-catalog/contracts/contract-signature-routing.md` | The limit input becomes the result of the one check. Precondition 2 and guarantees 1 and 2 reworded. The signer and the output to the within-limit signatory changed. The related-capabilities row is now `requires` Signature routing (it was `precedes` from it). Open questions 1 and 3 marked settled. Source line added. |
| 10 | `tools/operations/contract-signature-routing.yaml` | `check-contract-against-signature-limit` calls the one check and takes its result as input. `request-delegated-signature` passes the contract to Contract support. The notes on the signer and on `record-signature-result` are reworded. The operation ids, mode and provider are unchanged. |
| 15 | `knowledge-catalog/capabilities/billing-service-configuration.md` | Added an exception that states the approved offering (price, plan, self-service first fee). A first fee the customer starts within it runs unattended. A person confirms any irreversible or outward effect beyond it. SO 15 is named. The cap is optional and none is set. Open question 7 added. Source line added. |
| 15 | `knowledge-catalog/specifications/billing-service-configuration.feature` | Two scenarios added: a first fee within the offering runs unattended, and an effect beyond it is confirmed by a person. Source line added. |
| 15 | `knowledge-catalog/capabilities/subscription-order-handling.md` | The unattended self-service order and first fee is limited to the approved offering and names SO 15. A person confirms effects beyond it. Source line added. |
| 15 | `knowledge-catalog/specifications/subscription-order-handling.feature` | The self-service first-fee scenario gains "a person confirms any irreversible or outward effect beyond the approved offering". Source line added. |
| 15 | `knowledge-catalog/contracts/subscription-order-handling.md` | Open-item 10 states the offering limit and the person's confirmation beyond it. Source line added. |

## Graph changes needed

| Conflict | Team graph | Change (add/remove edge or node, exact ids) |
|---|---|---|
| 10 | Business Support (or wherever the edge sits) | Remove the typed edge `bss:capability/signature-routing` `precedes` `pt:capability/contract-signature-routing`. |
| 10 | Product Team | Add the typed edge `pt:capability/contract-signature-routing` `requires` `bss:capability/signature-routing`. |

## Error codes needed

None.

## Context-map links implied

| Conflict | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
|---|---|---|---|---|
| 10 | Product Team, Sales & customer contracts | Business Support, Contract support | Reword the existing row "contract drafts for deals" (Product Team context map, Business Support table) in both teams' maps and diagrams to add: the one delegated-limit check called from Sales, and the signed result returned to Sales. No new row. | Customer-supplier (service) |

## Domain map

| Conflict | Team | Open question closed, or text that now states an old position |
|---|---|---|
| 3 | Product Team | Decisions row Go-to-Market 19 ("nothing is kept of a mediation check") is read as "no content or reasons are kept". That a check was made, its result and "not the applicable step" stay with Coaching & Advice as process history. The other clauses of GTM 19 are unchanged. |
| 10 | Product Team | Decisions row Go-to-Market 1 ("Sales & customer contracts ... checks the delegated limit, signs within it ... Signature routing only checks the draft") is superseded on the check and the signer. The Sales & customer contracts row's "contracts within delegated limits are signed under that authority" needs the signer named: a Contract support role on Governance's list. |
| 10 | Product Team | Open question 1 of the capability entry (the limit's value) stays open. The role question for the within-limit signer is closed by The Board's answer. |
| 24 | Product Team | Decisions row Go-to-Market 19 and the Go-to-Market wording: "usability material stays in Product design & UX's store" becomes "the product research repository, held by Product design & UX, with consent, restricted access, only aggregates leaving it, retention under Records management & retention's schedule". |

## Other domains' files

| Conflict | Agent | File | What it needs |
|---|---|---|---|
| 3 | bss-coaching-advice | Its specifications and contract for the mediation suitability check | Keep, as process history only, that a check was made, on which team and date, and its result including "not the applicable step". No person, content or reasons. Shown on escalation only. |
| 8 | mgmt-team-management | `mgmt:capability/team-decision-recording` | Keep and narrow it. Add the edge from `consensus-decision-making`. My `requires` edges to `pt:capability/team-decision-record` stand. |
| 10 | bss-legal, bss-service-management | `bss:capability/signature-routing` (entry, specification, contract, tool design) | It is the one check, called by `pt:capability/contract-signature-routing`. It routes and never approves. Its limit-check output reaches Sales. Its role `bss:role/delegated-contract-signatory` still shows the old signer. |
| 10 | mgmt-strategy-governance | Governance's list of delegated signatories | Name the Contract support signing role. Whether a signing capability exists is Governance's call. |
| 10 | pt-finance | `pt:capability/outside-service-contracting` | It `requires` `bss:capability/signature-routing` and has no limit check of its own (the same wording applies to it). |
| 15 | mgmt-finance-investor-relations | `mgmt:capability/billing-service-configuration` and `mgmt:capability/billing-operations` | Name SO 15 in the notes. State whether a card charge with no person present is an "outward" effect. |
| 24 | pt-product-development | `pt:capability/usability-testing` and `research-privacy-safeguards` (entries, contracts) | Name the product research repository once, held by Product design & UX (`research-privacy-safeguards` names the store once). |
| 24 | bss-data-management-security | Retention schedule for usability material | Retention is set under Records management & retention's schedule. |

## Open points

| Conflict | Why it could not be carried through |
|---|---|
| 3 | No file of this domain states the mediation clause. The only GTM 19 citations in my catalog are the data-quality report (`analytics-data-preparation`), and they stay unchanged. The record belongs to Coaching & Advice. I stood aside on its specifications. |
| 8 | No change in my domain. The `requires` edges from the launch and product-brand capabilities to `pt:capability/team-decision-record` stay. The fate of `mgmt:capability/team-decision-recording` is for Management. |
| 10 | The delegated signature limit has no value, so every routing still stops at `bss.undecided.delegated-limit-values`. Whether a signing capability exists is Governance's call. The row for the above-limit request is still not in the context map, and whether it needs the team's consensus is not recorded. `bss:role/delegated-contract-signatory` and the journey's stage roles still show the old position. |
| 15 | No cap figure exists, so none is written. Whether a card charge with no person present is outward is for `mgmt-finance-investor-relations`. |
| 24 | No Business Analytics entry or specification mentions usability material, so none changed. I made no change to a Product Design & UX file. |
