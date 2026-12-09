---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/leftovers/apply/stage2-management
status: draft
owner: Management Team (Governance)
---

# Stage 2, Management Team knowledge steward: leftovers L1 to L5

Source: `leftovers/OUTCOME.md`. No generator was run. Nothing was committed. The `apply/*.md` notes files were not edited.

| Notes file | Point | Section | Row (short) | Applied / already done / not applied: reason |
|---|---|---|---|---|
| mgmt-human-resources | L1 | Graph | Edge `mgmt:capability/technical-team-placement` `relates_to` `tech:capability/placed-person-admission` (`relates_to` as the notes propose; the decision does not say `triggers`) | Applied (graph.yaml, after `tech:domain/talent-development` edge). The target node now exists in the Technical graph. |
| mgmt-human-resources | L2 | Graph | None | Nothing to do |
| mgmt-human-resources | L2 | Error codes | `mgmt.not-ready.repeat-ask-without-stated-change` | Applied (`knowledge-catalog/contracts/errors.md`; raised by `mgmt:catalog/contract/technical-team-placement`) |
| mgmt-human-resources | L1, L2 | Domain map | Close the declined-placement source and repeat-ask text; keep retention and any limit open | Applied: Talent acquisition row names Placed person admission as the source and states the L2 repeat-ask rule; open question 11 keeps retention (Records management & retention) and any limit or waiting period (Technical Team policy) open. The Decisions from review rows were not changed. |
| mgmt-human-resources | L1, L2 | Other domains' files | Technical entry, specification, contract and tool design for the new capability | Not mine (Technical Team steward; the owner wrote them) |
| mgmt-human-resources | L1 | Open points | `relates_to` or `triggers` for the edge; stage in `tech:journey/developing-employee-placement` | `relates_to` used as proposed; the journey stage is the Technical steward's (listed as open) |
| mgmt-risk-compliance | L3 | Graph | Edge `pt:capability/team-risk-reporting` `precedes` `mgmt:capability/enterprise-risk-register` | Not applied here: the notes say it belongs in the Product Team graph with the node (Product Team steward) |
| mgmt-risk-compliance | L3 | Graph | Remove `pt:capability/financial-risk-reporting` `precedes` `mgmt:capability/enterprise-risk-register`; add `financial-risk-reporting` `precedes` `team-risk-reporting` | Not mine: Product Team graph |
| mgmt-risk-compliance | L3 | Domain map | Open question 7 may cite L3 for the sender | Not applied: the notes say "may"; which Product Team role reports stays parked (open question 7) |
| mgmt-risk-compliance | L3 | Domain map | Product Team Project management row | Not mine (Product Team domain map) |
| mgmt-risk-compliance | L3 | Error codes | None | Nothing to do |
| pt-management | L3 | Graph | `mgmt:journey/enterprise-risk-reporting-cycle` stage 1: add `uses` `pt:capability/team-risk-reporting` beside the existing user | Applied (edge after the `financial-risk-reporting` `uses`, `stage: 1`). Whether it replaces the `uses` of `pt:capability/financial-risk-reporting` is not decided, so that edge was kept. |
| pt-finance | L3 | Graph | Same journey stage: no change proposed | Nothing to do; see open list |
| pt-management | L3 | Graph | Node, edges and role edges of `pt:capability/team-risk-reporting`; `key-dependency-tracking` `precedes` edge | Product Team graph: not mine. The `pt:capability/key-dependency-tracking` input edge is not decided by L3 and was not added; it is open (below). |
| pt-management | L3 | Error codes | Eight `pt.*` codes | Not mine (Product Team `errors.md`) |
| pt-management | L3 | Context map | Project management sends the team's report; Purchasing & outside services row becomes an internal input | Cartographer's (`stage2-context-maps.md`) |
| bss-legal | L5 | Graph | `mgmt:journey/capital-raise` stage 5 roles: Investor relations officer, CEO, Corporate buyer, and `bss:role/regulatory-advisor` (contract counsel removed) | Applied. The same row is in mgmt-finance-investor-relations and mgmt-shared-operations. |
| bss-legal | L5 | Graph | Reword the stage 5 `gap` | Not applied: bss-legal, mgmt-shared-operations and mgmt-finance-investor-relations describe the gap differently (reword, revise, keep with an optional trim), and the decision does not give wording. The existing gap text is unchanged and still true. |
| mgmt-finance-investor-relations | L5 | Graph | `mgmt:journey/credit-facility-lifecycle` stage "Arrangement with the lender" still names `bss:role/contract-counsel` | Not applied, as the notes say: the decision names only the capital raise's stage 5 |
| mgmt-finance-investor-relations | L5 | Domain map | Close the instructing-link and Contract counsel questions; keep role, widening and Governance overlap open; add `bss.undecided.transaction-contract-support-scope` | Applied: Procurement row states the two-way link and the engagement on the Suppliers row; open question 11 keeps the three points open and names `bss.undecided.transaction-contract-support-scope`. |
| mgmt-finance-investor-relations | L5 | Context map | Replace the one-way External legal counsel row with three two-way rows | Cartographer's |
| mgmt-finance-investor-relations | L5 | Other domains' files | Procurement's Suppliers row and `corporate-purchasing` entry: confirm they do not describe the matter instruction | Already done: `corporate-purchasing.md` states the engagement stays on the Suppliers row and instruction runs on the instructing subdomain's own link |
| mgmt-shared-operations | L4 | Domain map | Add open question: vendor passes but will not sign on acceptable terms | Applied (open question 11) |
| mgmt-shared-operations | L4 | Domain map | Text stating the old position ("returns to selection"; Procurement may return a vendor it would rather replace) | Applied to the one place found (Decisions-adjacent row on the vendor every product depends on, line 121 of the Who-holds-the-contract row): now states the return with the failed check and why and the 'returned: checks failed' standing. No row of Decisions from review was changed. No other old-position text found. |
| mgmt-shared-operations | L4 | Error codes | Optionally add to `mgmt.not-ready.vendor-checks-not-passed` that a vendor every product depends on returns to the Technical Team with the failed check and why | Applied (meaning only; code unchanged) |
| mgmt-shared-operations | L4 | Context map | Reword the Procurement to Component sourcing row; strike "a different vendor Procurement wants" | Cartographer's |
| mgmt-shared-operations | L5 | Graph | Same stage 5 roles row | Applied once (see bss-legal row) |
| mgmt-shared-operations | L5 | Domain map | Close who instructs as far as stated; keep three points open | Applied once (see above) |
| mgmt-shared-operations | L4 | Open points | No tool operation for the return | Not applied: no operation, verb or event exists and none may be invented; open (below) |
| tech-architecture-standards | L4 | Domain map | Park "passes the checks but will not sign" in the Management domain map | Applied once (open question 11) |
| tech-architecture-standards | L4 | Error codes | `tech.not-ready.vendor-selection-returned-checks-failed`; retire or keep `tech.undecided.selected-vendor-fails-later-check`; `tech.withdrawn...` meaning | Technical errors.md: not mine (the catalog check reports the first code undefined in `technical`) |
| tech-team-management | L1 | Graph, error codes, domain map | New node, edges, three `tech.*` codes, Technical domain map | Not mine (Technical Team steward). Its edge `placed-person-admission` `triggers` `mgmt:capability/technical-team-placement` is in the Technical graph; my edge is `relates_to` as Human Resources proposed. |
| tech-talent-development | L1, L2 | all | Technical graph edges, stage 3 use, graduate-intake and onboarding entries | Not mine |
| bss-procurement-advisory | L4 | all | Business Support entries; Management and Technical context-map rewording | Business Support / cartographer's; no Management graph or error rows |
| pt-finance | L3 | Graph | Review edges `financial-risk-reporting` `relates_to` `mgmt:subdomain/enterprise-risk` and `precedes` the register | Product Team graph; not mine |

## Check results in the Management team's files

- `python3 scripts/validate_graphs.py`: clean (4 graph files, 0 errors, 0 warnings).
- `python3 scripts/validate_catalog.py`: no error in Management files. Two errors remain, both in the Technical Team's files: `tech.not-ready.vendor-selection-returned-checks-failed` is used in `contracts/shared-vendor-selection.md` and the cross-domain `component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on.md` and not yet defined in the Technical `errors.md` (the Technical steward's row).
- `python3 scripts/validate_tools.py`: 16 errors, none naming a Management file (checked by filtering; they are the Technical Team's and Product Team's).
- The generated views were not regenerated (no generator run): the Management `journey-map.md` and `capability-map.md` are now out of date for `mgmt:journey/capital-raise` stage 5, the new `uses` edge and the new edge on placement; the catalog `index.md` files and `scripts/generate_capability_maps.py --check` need the generators run later.

## Left open

1. The input edge `pt:capability/key-dependency-tracking` `precedes` `pt:capability/team-risk-reporting` (pt-management's notes) is not added: L3 does not decide it. It would need `pt-evolution`'s confirmation. It is in the Product Team graph in any case, not mine; recorded here so it is not lost.
2. Whether `pt:capability/team-risk-reporting` replaces `pt:capability/financial-risk-reporting` as the Product Team's use at stage 1 of `mgmt:journey/enterprise-risk-reporting-cycle`: undecided (`mgmt-risk-compliance`). Both are in the stage now. The stage's role list was not changed (no note names a role).
3. Wording of the `gap` on stage 5 of `mgmt:journey/capital-raise` (three different proposals).
4. `mgmt:journey/credit-facility-lifecycle`'s lender-arrangement stage still names `bss:role/contract-counsel`.
5. Tool operation for the return of a shared vendor to the Technical Team (no operation, verb or event).
6. Domain map: open question 7 (Product Team role that sends the report) was not edited to cite L3.
7. `mgmt:journey/technical-team-placement` and the Technical journey's use of the new capability at stage 3: the Technical steward's.
8. Everything listed in open question 11 of the domain map (retention of decline records, limit or waiting period, vendor that will not sign, instructing role for Capital planning and Existing investor relations, widening `outside-counsel-instruction`, Governance's transaction row, `bss.undecided.transaction-contract-support-scope`).
