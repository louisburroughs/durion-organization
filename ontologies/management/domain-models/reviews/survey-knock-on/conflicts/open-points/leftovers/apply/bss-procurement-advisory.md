---
status: draft
owner: bss-procurement-advisory
---

# Leftovers apply notes: bss-procurement-advisory (L4)

Decision: `leftovers/OUTCOME.md`, L4. Procurement Advisory advises only and does not own the return or the "returned: checks failed" status (Technical Team's Build-or-buy evaluation); the change in my domain is a pointer, as proposed in round 1.

## Changed

| Point | File | Change |
|---|---|---|
| L4 | `ontologies/business-support/knowledge-catalog/contracts/vendor-dependency-advice.md` | Guarantee 6: states that a vendor every product depends on that fails Procurement's checks returns to the Technical Team (rule not restated; points to `tech:catalog/contract/shared-vendor-selection`), that it does not reach a team's own vendor (guarantee 9), and that the team is pointed to the Technical Team and Procurement. Source line for L4 added. |
| L4 | `ontologies/business-support/knowledge-catalog/capabilities/vendor-dependency-advice.md` | Exceptions, "The vendor is one every product depends on": same pointer. Source line for L4 added. |

No change to specifications (the scenario "A vendor every product depends on is not advised on as a team vendor" still holds), `tools/operations/*.yaml` or other entries: none of mine states "a different vendor Procurement wants".

## Graph changes needed

None.

## Error codes needed

None.

## Context-map links implied

| Point | Row | Change |
|---|---|---|
| L4 | Management `domain-models/context-map.md` (about line 365) and Technical `domain-models/context-map.md` (about line 236), the Procurement to Technical Team row on a vendor failing the checks | Strike "or a different vendor Procurement wants"; wording per OUTCOME.md L4. Not a Business Support row; listed for the cartographer. |

## Domain map

None. (Business Support domain map already lists L4 as recorded for this team, row at line 165.)

## Other domains' files

| Point | File | Change |
|---|---|---|
| L4 | `ontologies/technical/knowledge-catalog/contracts/shared-vendor-selection.md` (guarantee 8 and open question 3; errors `tech.withdrawn.vendor-selection-withdrawn`, `tech.undecided.selected-vendor-fails-later-check`) | Strike "or a different vendor Procurement wants"; state the 'returned: checks failed' status and the confirm-or-change step; its specification's Given and a re-evaluation scenario. For `tech-architecture-standards`. |
| L4 | Management contract for `mgmt:capability/supplier-risk-and-exit-planning` and the shared-vendor hand-over | The return carries the vendor, the failed check (including the vendor security and privacy check), the reason, and that nothing was contracted. For `mgmt-shared-operations`. |

## Open points

| Point | Open point |
|---|---|
| L4 | A vendor that passes the checks but will not sign on acceptable terms: parked as an open question in the Management domain map (not in my domain). |
