---
id: mgmt:domain-model/review/open-register-2/apply/bss-service-management
status: draft
owner: Business Support Team
---

# Second open register: apply notes, bss-service-management

Items read: bss2-054 and bss2-056 (FINAL-SET.md, named first), W rows bss2-055 and bss2-064 (`register-business-support.md`, named first). Not mine to apply: bss2-046, bss2-071, bss2-072 (P and R, left open); pt2-030 (I stood aside). No other FINAL-SET item changes a file of Service catalog & service levels or Service usage & demand reporting. None of my files says "Governance team" or carries founder-hiring wording.

## Changed

| Item | File | Change |
| --- | --- | --- |
| bss2-056 | `ontologies/business-support/knowledge-catalog/capabilities/service-catalog-publication.md` | Exceptions, "A Technical Team service": "which Technical Team subdomain is the party is not recorded" replaced by the decision (Packaging & dissemination through `tech:capability/technical-service-offering`, the single contact point; Business Support's side Service catalog & service levels). Open question 7: the Technical-party clause marked closed. Source line added. |
| bss2-056 | `ontologies/business-support/knowledge-catalog/contracts/service-catalog-publication.md` | Input "The change to the service" and output "The published service catalog" name Packaging & dissemination through `tech:capability/technical-service-offering`. Open question 1: the party is closed; what is still open is only that no cross-domain contract exists for the Technical "service catalog" row. Links: points to the service-agreements contract `mgmt:catalog/contract/shared-services-management-to-packaging-dissemination-service-agreements`. Source line added. |
| bss2-056 | `ontologies/business-support/knowledge-catalog/specifications/service-catalog-publication.feature` | The header no longer lists the Technical party as undecided. Source line added. No scenario changed. |
| bss2-056 | `ontologies/business-support/tools/operations/service-catalog-publication.yaml` | `propose-catalog-change`: the input note and the `open_note` name the party. The operation stays `open: true` because the Technical row's cross-domain contract is still missing. The Shared Operations 10 line in `open_questions` names the party. Verbs, approvals and error codes are unchanged. |
| bss2-054 | `ontologies/business-support/knowledge-catalog/capabilities/service-catalog-publication.md` | The stage citations now match the graph, whose stages are unchanged: `new-service-introduction` publication is stage 8, not 7 ("Used by", and the gap quoted in open question 4). Source line added. |
| bss2-054 | `ontologies/business-support/knowledge-catalog/capabilities/service-level-definition.md` | The gap quoted in open question 5 is cited as stage 8, not 7. Source line added. |
| bss2-054 | `ontologies/business-support/knowledge-catalog/capabilities/delegated-limits-publication.md` | The gap quoted in open question 7 is cited as stage 8, not 7. Source line added. |
| bss2-055 | none | Checked only. The graph already carries Service Management 1, 2 and 6 as wording on the existing stages: the stage 5 gap of `bss:journey/capacity-shortfall-response` (a provider that does not deliver returns the matter to stage 3), the stage 4 gap (spend confirmed in `operating-budget-management`) and the stage 2 gap of `bss:journey/service-change-or-retirement` (the agreement stays in force, escalation to Governance, stage 3 only after the matter is settled). No stage is renamed or added. |
| bss2-064 | none | No file of my domain cites the code. The code is in fact `pt.undecided.promised-service-levels-to-customer-support-not-agreed`, not `bss.`. It is defined in the Product Team's `errors.md` and cited only by `pt:catalog/contract/support-service-design` and `ontologies/product-team/tools/operations/support-service-design.yaml`. pt2-023 retires it with no replacement (see Other domains' files). |

## Graph changes needed

| Item | Team graph | Change (exact ids) |
| --- | --- | --- |
| bss2-054 | business-support | None. `bss:journey/new-service-introduction` keeps its 8 stages; stage 5 (`uses` `mgmt:capability/service-standards-alignment`) stays before stage 6 (`uses` `mgmt:capability/service-agreement-management`). This is already in the graph. |
| bss2-055 | business-support | None. The wording is already on stages 2, 4 and 5 of `bss:journey/capacity-shortfall-response` and on stage 2 of `bss:journey/service-change-or-retirement` (confirmed). |

## Error codes needed

None.

## Context-map links implied

| Item | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| bss2-056 | Business Support, Service catalog & service levels (`bss:subdomain/service-catalog-service-levels`) | Technical, Packaging & dissemination (`tech:subdomain/packaging-dissemination`), through `tech:capability/technical-service-offering` | Reword the existing row, not a new one (Business Support context map, Technical Team table, first row, "Service catalog & service levels / service catalog / Two-way", line 234, and its `.dot` edge). The row names both subdomains and Technical service offering as the single contact point, matching the Technical map's "Packaging & dissemination / service catalog / Two-way" row (line 185). The Management row from Shared services management stays as the route by which agreed services are listed. The counts are unchanged. | Two-way (unchanged). For `context-map-cartographer`. |

## Domain map

None.

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| bss2-064 / pt2-023 | `pt-customer-experience` | `ontologies/product-team/knowledge-catalog/contracts/support-service-design.md` (error row, line 85, and the open question it cites); `ontologies/product-team/tools/operations/support-service-design.yaml` (line 85) | Remove the code `pt.undecided.promised-service-levels-to-customer-support-not-agreed` and the "agreement of `pt-go-to-market` not recorded" statements (pt2-023). |
| bss2-064 / pt2-023 | Product Team steward | `ontologies/product-team/knowledge-catalog/contracts/errors.md` (line 1147) | Mark the code retired with no replacement under the first-register mgmt-099 rule once no contract or tool design cites it. Flag any competency question that cites it for retest. The register row's `bss.` prefix is a misnaming: there is no Business Support code to retire. |
| bss2-054 | `bss-team-management` | `ontologies/business-support/knowledge-catalog/capabilities/team-capacity-planning.md` (line 78), `responsibility-allocation.md` (lines 48 and 91) | Cite `bss:journey/new-service-introduction` "Capacity for the new service" as stage 7, not 6, to match the graph. |
| bss2-054 | Business Support steward | `ontologies/business-support/knowledge-catalog/contracts/errors.md` (line 130) | Cite `new-service-introduction` publication as stage 8, not 7. |
| bss2-054 | `mgmt-shared-operations` | `ontologies/management/knowledge-catalog/capabilities/service-agreement-management.md` (line 93) | Cite the agreement stage of `bss:journey/new-service-introduction` as stage 6, not 5 (stage 5 is the standards check, which `service-standards-alignment` already cites correctly). |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| bss2-056 | No cross-domain contract is written for the Technical Team's "service catalog" row. The decision names the party but does not ask for one, so `propose-catalog-change` stays `open`. |
| bss2-056 | `service-level-definition` (entry open question 11, contract open question 8, tool design input note) still asks which Technical Team subdomain *drafts* a Technical service's levels. bss2-056 settles only the party to the catalog row. The condition of mgmt-076 ("the agreement names the subdomain that provides each service") may answer this, but no decision says so. Left unchanged as a point to confirm. |
| bss2-046, bss2-071, bss2-072 | P and R items (outside-buying limits for Business Support; roles in a shortfall; the accountable role for service level performance reporting). Left open under Management open question 13. |
