---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/apply/pt-finance
status: draft
owner: pt-finance
---

# Open points applied: pt-finance (point P2)

## Changed

| Point | File | What changed |
| --- | --- | --- |
| 2 | `ontologies/product-team/knowledge-catalog/capabilities/outside-service-contracting.md` | Source line added; new Exceptions bullet: supplier risk covers shared vendors and the corporation's purchases (result from Procurement), a team's own vendor within limits needs none, Procurement Advisory guidance on request, risk reaches Enterprise risk through the team's report |
| 2 | `ontologies/product-team/knowledge-catalog/specifications/outside-service-contracting.feature` | Header note; two scenarios added (team vendor needs no Procurement result; team makes and keeps its own result) |
| 2 | `ontologies/product-team/knowledge-catalog/contracts/outside-service-contracting.md` | Source line added; guarantee 10 added |
| 2 | `ontologies/product-team/tools/operations/outside-service-contracting.yaml` | Decision recorded in `open_questions`; no operation or permission added |
| 2 | `ontologies/product-team/knowledge-catalog/capabilities/team-vendor-exit-planning.md` | Source line added; Enterprise risk bullet states the decision |
| 2 | `ontologies/product-team/knowledge-catalog/specifications/team-vendor-exit-planning.feature` | Header: "how supplier risk reaches Enterprise risk" removed from the undecided list and the decision noted |

## Graph changes needed

None.

## Error codes needed

None.

## Context-map links implied

| Point | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| 2 | Product Team, Purchasing & outside services | Management Team, Enterprise risk | The team's own risk report, carrying a team vendor's risk (already in the graph as "destination of supplier risk the team reports"; no row in the Product Team context map) | Customer-supplier (published report) |

Scope notes needed (no new link): the Product Team rows for the signature-limit check ("limit check") and the vendor-screening request carry "results that apply to the route, checked as on record, not judged" and "a team's own vendor needs no Procurement result", in both teams' maps. The Management map's line "a team vendor's risk back" is rewritten by `mgmt-shared-operations`.

## Domain map

| Point | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| 2 | Product Team | None. The Finance section already says the team manages its own vendors within its limits; the decision adds no domain-map text. |

## Other domains' files

| Point | Agent | File | What it needs |
| --- | --- | --- | --- |
| 2 | `bss-procurement-advisory` | its sourcing and vendor advice entries | Supplier-risk guidance and checklist given on request; the team makes and keeps its own result |
| 2 | `mgmt-shared-operations` | `mgmt:capability/supplier-risk-and-exit-planning` entry, specification and contract | Result produced in Procurement for the corporation's purchases and the vendors every product depends on, not for a team's own vendor |
| 2 | `bss-legal` (Signature routing) | `bss:capability/signature-routing` entry and specification | Checks only that the results that apply to the route are on record, without judging them |
| 2 | `mgmt-risk-compliance` | Enterprise risk entry | Receives a team vendor's risk through the team's own risk report |

## Open points

| Point | Why it could not be carried through |
| --- | --- |
| 2 | The team's own risk report has no context-map row and no capability in the Product Team graph that produces it; I add none (no invention). Where it is made (Purchasing & outside services or the team's risk handling) needs The Board or the owning agents. |
