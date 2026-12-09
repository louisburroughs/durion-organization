---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/leftovers/apply/stage2-product-team
status: draft
owner: knowledge-steward (product-team)
---

# Leftovers, stage 2: product-team (L3)

Run: `validate_graphs.py` (clean: 0 errors, 0 warnings). No generator was run. L3 adds `pt:capability/team-risk-reporting`.

| Notes file | Conflict | Section | Row (short) | Applied / already done / not applied: reason |
|---|---|---|---|---|
| pt-management | L3 | Graph | Add node `pt:capability/team-risk-reporting` (candidate, ai-led-human-approved, in-house) | Applied |
| pt-management | L3 | Graph | `part_of` project-management; `relates_to` enterprise-risk, team-budget-pl, purchasing-outside-services, product-succession-continuity, consensus-decisions-escalation (with roles) | Applied |
| pt-management | L3 | Graph | `owned_by` `pt:role/work-coordinator` | Applied |
| pt-management | L3 | Graph | Roles team-finance-steward, team-purchasing-coordinator, consensus-facilitator `relates_to` the capability | Applied |
| pt-management | L3 | Graph | `governed_by` consensus-not-voting and team-manages-its-own-key-person-dependency | Applied |
| pt-management | L3 | Graph | `documented_by` specification and contract; two `Document` nodes | Applied (nodes `pt:specification/team-risk-reporting`, `pt:contract/team-risk-reporting` added) |
| pt-management, mgmt-risk-compliance | L3 | Graph | `precedes` `mgmt:capability/enterprise-risk-register` | Applied once (same row in both notes) |
| pt-management | L3 | Graph | `requires` `pt:capability/consensus-decision-making` | Applied |
| pt-management, pt-finance, mgmt-risk-compliance | L3 | Graph | `precedes` the capability from financial-risk-reporting, team-vendor-management, team-vendor-exit-planning | Applied once each |
| pt-management | L3 | Graph | `pt:capability/key-dependency-tracking` `precedes` the capability | Not applied: L3 does not decide it (owner `pt-evolution`; the note itself says to list it for their agreement). Marked open in the new entry (open question 6) and contract (open question 6). Open |
| pt-management, mgmt-risk-compliance | L3 | Graph | Remove `financial-risk-reporting` `precedes` `mgmt:capability/enterprise-risk-register` | Applied (asked by both; OUTCOME says the financial risk no longer goes on its own) |
| pt-finance | L3 | Graph | Reword notes / keep or remove `financial-risk-reporting` `relates_to` `mgmt:subdomain/enterprise-risk` | Not applied: no row names an exact change; left to The Board's steward choice. The edge still says "destination of the team's financial risk" |
| pt-management, pt-finance, mgmt-risk-compliance | L3 | Graph (management) | `mgmt:journey/enterprise-risk-reporting-cycle` stage 1 `uses` the capability | Not applied: Management graph, the management steward's file; whether it replaces the `uses` of financial-risk-reporting is for `mgmt-risk-compliance` |
| pt-management | L3 | Error codes | 8 `pt.*` codes of team-risk-reporting | Applied to `contracts/errors.md` (all draft) |
| pt-management | L3 | Domain map | Project management row mentions risk reporting | Applied; no Decisions from review row changed |
| pt-management | L3 | Other domains' files | `key-dependency-tracking` entry and contract say they feed Team risk reporting | Not applied: not in OUTCOME for L3; only if `pt-evolution` confirms |
| pt-management | L3 | Other domains' files | release-deployment, production-ai-agent-oversight, customer-data-loss-handling, emergency-referral-and-response keep their routes | Already done / no change proposed |
| pt-management | L3 | Open points | `pt:journey/team-vendor-exit` stage 5 and `pt:journey/financial-risk-reporting` stage 4 describe the old route | Not applied: OUTCOME names neither journey; steward decision |

## Open points

- Typed edge `pt:capability/key-dependency-tracking` `precedes` `pt:capability/team-risk-reporting` is open (proposed by pt-management's notes, not decided by L3). The entry and contract list it as an open question; no edge exists.

## Check errors left in product-team files

- `validate_tools.py`: `pt:permission/team-risk-reporting/*` (5 permissions) are missing from `tools/permissions.yaml` and `access-capabilities.yaml`; `generate_tools.py` was not run, as instructed.
- `generate_catalog_index.py --check` was not run; the new entry, specification and contract need `index.md` regenerating.
- `validate_catalog.py`: no error in product-team files. Two errors in Technical files (`tech.not-ready.vendor-selection-returned-checks-failed` not defined) are the technical steward's.
