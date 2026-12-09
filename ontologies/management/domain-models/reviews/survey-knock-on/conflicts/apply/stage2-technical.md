---
status: draft
agent: knowledge-steward (technical)
---

# Stage 2, Technical Team: result

| Notes file | Conflict | Section | Row (short) | Applied / already done / not applied: reason |
|---|---|---|---|---|
| tech-architecture-standards | 22 | Graph | Reword `tech:capability/shared-vendor-selection` description from "selects" to "recommends" | Applied (description only; label and id unchanged) |
| tech-architecture-standards | 21 | Graph | Management graph, none | Already done (nothing to change; not this team's graph) |
| tech-architecture-standards | 22 | Error codes | Optional: widen meaning of `tech.declined.selection-holds-no-contract-and-runs-no-change` | Not applied: optional, no exact wording given |
| tech-architecture-standards | 22 | Domain map | Selection of shared vendors: recommends, choice binds on technical fit | Applied (the "does the Technical Team hold a shared vendor's contract" row said "keeps selecting the vendor"; reworded) |
| tech-architecture-standards | 21 | Domain map | Standards decides every proposal in one decision; review steps before it | Applied (added to the "Who approves technical standards?" row) |
| tech-architecture-standards | 22 | Other domains | Procurement files (mgmt, bss) | Not applied: not in the Technical folder |
| tech-architecture-standards | 14, 21 | Other domains | pt release-deployment; mgmt Standards files | Not applied: not in the Technical folder |
| tech-experimentation-innovation | 17 | Other domains | Graduate-intake stage 4 conditional use (graph) | Applied under the Talent Development row below |
| tech-knowledge-engineering | 18, 19 | Graph | Rows for the product-team graph | Not applied: not this team's graph |
| tech-knowledge-engineering | 18, 19 | Other domains | pt-product-ontology files | Not applied: not in the Technical folder |
| tech-talent-development | 7 | Graph | Name an admission capability in Membership & hiring | Not applied: which capability is open (also open point in tech-team-management) |
| tech-talent-development | 7 | Graph | Keep admission stage in `tech:journey/graduate-intake` stage 2 | Already done (nothing to change) |
| tech-talent-development | 17 | Graph | `tech:journey/graduate-intake` stage 4: conditional note, replace the gap | Applied (the gap is replaced by a stage `note` with the decision's wording) |
| tech-talent-development | 7 | Context map | Admission row | Not applied: not my file (cartographer) |
| tech-talent-development | 7 | Domain map | Placement row: admission by consensus, no comparison | Applied (added to the placement row: "Is placement in the team part of hiring..."); declined-placement return stated as open |
| tech-talent-development | 7 | Domain map | Retire `tech.undecided.placement-or-own-selection` | Not applied: the Management contract `talent-acquisition-to-onboarding-capability-assessment-placed-people` still cites it in an error table; the code stays defined (as in the survey knock-on README rule for codes still cited) |
| tech-talent-development | 7 | Other domains | member-selection and the three specifications ("the Management Team has proposed a person's placement") | member-selection: already done by tech-team-management. The three `.feature` files (responsibility-allocation, tmlu-negotiation, commitment-matching): not applied, the row is conditional on the owner agreeing and no agreement is recorded |
| tech-talent-development | 17 | Other domains | Research partnership coordination entry keeps the condition | Already done (entry already states it) |
| tech-team-management | 7 | Graph | Retire nothing; name admission capability if decided | Not applied: not decided |
| tech-team-management | 7 | Graph | Reword admission stage in `tech:journey/graduate-and-developing-employee-placement` as "admission to the team"; stop using `tech:capability/member-selection` at it | Applied (stage renamed "Admission to the team"; the stage 3 `uses` edge to member-selection removed, consensus-decision-making stays) |
| tech-team-management | 7 | Graph | Same for `tech:journey/new-hire-onboarding-and-assessment` | Not applied: that journey has no admission stage and no member-selection edge |
| tech-team-management | 20 | Graph | `tech:journey/first-tmlu-agreement`: "Agreement of those affected" | Already done |
| tech-team-management | 7 | Error codes | Retire `tech.undecided.placement-or-own-selection` | Not applied: same reason as above |
| tech-team-management | 20 | Error codes | `bss.undecided.tmlu-negotiation-without-agreement` wording | Not applied: Business Support's file |
| tech-team-management | 7 | Domain map | "placement proposed, then admission by consensus; no selection" | Applied in the decision's words ("placed by the role holder"), not "proposed", because the recorded decision says the role holder decides the placement |
| tech-team-management | 9, 20, 7 | Other domains | pt-management, bss-coaching-advice, mgmt-human-resources, tech-talent-development files | Not applied: other folders (or Technical files already changed by their owners) |

Counts (rows above): applied 7, already done 5, not applied 12 (some rows combine two decisions).

Files changed: `ontologies/technical/knowledge-graph/graph.yaml`, `ontologies/technical/domain-models/domain-map.md`. No catalog entry changed, so no source line was added.

## Check errors left in Technical files

None. `validate_graphs.py`: 0 errors, 0 warnings. `validate_catalog.py` and `validate_tools.py` show nothing for Technical files.

Noted, not fixed (generated, no generator run): `ontologies/technical/domain-models/journey-map.md` line 1847 still shows "Admission to membership" with Member selection at stage 3, and the Technical capability map description of shared vendor selection; both need regenerating. Catalog entries and review notes that cite "Admission to membership" were left as they are.
