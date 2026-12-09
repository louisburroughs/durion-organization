---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/leftovers/apply/mgmt-risk-compliance
status: draft
owner: Management Team (Governance)
---

# Leftovers L3: notes of mgmt-risk-compliance

## Changed

| Point | File | What changed |
|---|---|---|
| L3 | `ontologies/management/knowledge-catalog/capabilities/enterprise-risk-register.md` | Source line added; the "no link recorded" gap no longer names a Product Team's financial risk; "Used by" now says a team vendor's risk and the periodic financial risk arrive inside the team's one approved report from `pt:capability/team-risk-reporting` (event-driven reports keep their routes; cycle and content stay policy content); open question 5 corrected |
| L3 | `ontologies/management/knowledge-catalog/contracts/enterprise-risk-register.md` | Source line added; the team-report input row names the Product Team's assembler and inputs; the Related capabilities row for `pt:capability/financial-risk-reporting` replaced by `pt:capability/team-risk-reporting` (precedes, as Business Support's) |
| L3 | `ontologies/management/knowledge-catalog/specifications/enterprise-risk-register.feature` | Source line added; new scenario: vendor risk and financial risk reach the register only inside the approved team report, no per-vendor result |
| L3 | `ontologies/management/tools/operations/enterprise-risk-register.yaml` | Note on the team-report input names the Product Team capability |

## Graph changes needed

| Point | Team graph | Change |
|---|---|---|
| L3 | Management (`mgmt:capability/enterprise-risk-register`) | Edge `pt:capability/team-risk-reporting` `precedes` `mgmt:capability/enterprise-risk-register`, props `basis: "mgmt:catalog/contract/enterprise-risk-register related capabilities; leftovers L3"`, `note` as `bss:capability/team-risk-reporting`'s edge; put in the Product Team graph with the node (pt-management gives the node) |
| L3 | Product Team | Remove the typed edge `pt:capability/financial-risk-reporting` `precedes` `mgmt:capability/enterprise-risk-register` (if it exists); add `pt:capability/financial-risk-reporting` `precedes` `pt:capability/team-risk-reporting`. The node itself is pt-management's to specify |

## Error codes needed

None.

## Context-map links implied

| Point | From | To | Message | Pattern |
|---|---|---|---|---|
| L3 | Product Team, Project management | Management Team, Enterprise risk | The team's one approved risk report per cycle, with team vendor risk and periodic financial risk inside | Management row (Team Management to Enterprise risk) is unchanged; the Product Team's map names Project management as sender and drops the row from Purchasing & outside services to the Management Team (now an internal input) |

## Domain map

| Point | Team | Change |
|---|---|---|
| L3 | Management | None needed. Open question 7 (which Product Team role reports) may cite L3 for the sender |
| L3 | Product Team | The Project management row should mention risk reporting (pt-management's domain; named in OUTCOME L3) |

## Other domains' files

| Point | Agent | File | What it needs |
|---|---|---|---|
| L3 | pt-management | `pt:capability/team-risk-reporting` entry, specification, contract, tool design | Written on the Business Support model; its entry should say event-driven reports (customer data loss, emergency referral) keep their own routes to Enterprise risk, and the report's cycle and content are Enterprise risk's policy content |
| L3 | pt-finance | `pt:capability/financial-risk-reporting` entry, specification, contract, tool design | Ends at the team report, not "ready for Enterprise risk"; periodic financial risk only |
| L3 | pt-finance / pt-management | `pt:capability/team-vendor-exit-planning`, `team-vendor-management` | Their risk result goes to the team report, not to Enterprise risk |
| L3 | bss-procurement-advisory | Purchasing-related entries | No route from Purchasing & outside services to Enterprise risk beside the team report |

## Open points

None. The per-cycle report timing and content, and what follows a report that does not come, stay Enterprise risk policy content (already open question 3 of the register entry).
