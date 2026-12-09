---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/apply/bss-procurement-advisory
status: draft
owner: bss-procurement-advisory
---

# Open points applied: bss-procurement-advisory (P2, P4)

Source: `ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md` (points 2 and 4).

## Changed

| Point | File | What changed |
| --- | --- | --- |
| P2 | `ontologies/business-support/knowledge-catalog/capabilities/vendor-dependency-advice.md` | Source line added. Exception for a vendor every product depends on now names `mgmt:capability/supplier-risk-and-exit-planning` as the producer. New exception: for a team's own vendor no Procurement result is needed, nobody outside the team approves the team's result, and on request the capability gives supplier-risk guidance and a checklist as advice. |
| P2 | `ontologies/business-support/knowledge-catalog/contracts/vendor-dependency-advice.md` | Source line added. New guarantee 9 (team's own vendor: no Procurement result; guidance and checklist on request; the team keeps its result). |
| P2 | `ontologies/business-support/knowledge-catalog/specifications/vendor-dependency-advice.feature` | New scenario "A team asks for supplier-risk guidance on its own vendor". |
| P2 | `ontologies/business-support/knowledge-catalog/capabilities/vendor-performance-review-guidance.md` | Source line added. New exception: the review touching a team's own vendor's supplier risk gets optional guidance and checklist on request; the team keeps its result. |
| P4 | None | No file of mine describes Procurement's step among vendors the Technical Team has recommended; my guidance does not call a team's own vendor choice a selection or confirmation by Procurement. |

## Graph changes needed

None.

## Error codes needed

None. (`bss.not-permitted.shared-vendor-dependency-stays-with-procurement` stays as defined.)

## Context-map links implied

| Point | From | To | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| P2 | Business Support, Vendor management advice | Product Team, Purchasing & outside services | supplier-risk guidance and checklist, on request | Already covered by the row "sourcing and vendor advice" in substance; the row names Sourcing & purchasing advice only (existing open question in both capability entries). No new row proposed. |

## Domain map

| Point | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| P2 | Business Support | Procurement row in `ontologies/business-support/domain-models/domain-map.md` (line 113): add that the supplier risk condition applies to the corporation's own purchases and vendors every product depends on (result produced in Procurement), and that Procurement Advisory gives a team supplier-risk guidance and a checklist on request; the team makes and keeps its own result. |
| P2 | Business Support | Close in `ontologies/business-support/domain-models/competency-questions.md`, question `bss-vendor-exit-02`: a team vendor's risk reaches Enterprise risk through the team's own risk report. (Not in my editable set; for the steward.) |
| P4 | Business Support | No old position stated in the Business Support domain map. Nothing to change. |

## Other domains' files

| Point | Agent | File | What it needs |
| --- | --- | --- | --- |
| P2 | mgmt-shared-operations | Management context map and `signature-routing` entry, specification and contract | Reword "a team vendor's risk back" (per OUTCOME.md); Signature routing checks only that the results that apply to the route are on record, without judging them. |
| P2 | pt-finance | Product Team entries for Team vendor management and Team vendor exit planning | The team makes and keeps its own supplier risk result with optional Procurement Advisory guidance; the team's own risk report carries a team vendor's risk to Enterprise risk. |
| P4 | mgmt-shared-operations | Procurement entries for vendors every product depends on | Procurement confirms the checks (supplier risk assessment and exit plan), contracts with the vendor, holds the contract and signs; "selects" stays the verb for the corporation's own purchases only. |
| P4 | tech-architecture-standards | Build-or-buy and vendor recommendation entries | The Technical Team recommends the vendor and its choice binds on technical fit; a vendor that fails the checks returns to it. |

## Open points

None. (My round-1 verb "contracts with" was not adopted; the decided wording is "confirms the checks, contracts with the vendor, holds the contract and signs". I can live with it, as in round 2, and nothing in my files uses the verb.)
