---
id: mgmt:domain-model/review/open-register-2/apply/mgmt-shared-operations
status: draft
owner: Management Team (Shared Operations)
---

# Open register 2 apply: notes of mgmt-shared-operations

Items carried: FINAL-SET items that name me first, mgmt2-053, mgmt2-098 and pt2-005; mgmt2-054, which changes a Standards capability; mgmt2-052, whose knock-on names me. The W row is mgmt2-051 (`register-management.md`). I checked mgmt2-014, mgmt2-015, bss2-011, bss2-052 and bss2-056 (I am a second owner on each). None of them changes a file my domain owns. tech2-005 (a duplicate of mgmt2-052) and tech2-006 (`tech-experimentation-innovation` first, a Management steward graph row) are not mine. Every file is under `ontologies/management/` unless a path says otherwise. Every changed entry keeps `status: draft` and has the source line `- ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (<item id>)`. For the W row I used `register-management.md (mgmt2-051)` instead, because a W row is not in FINAL-SET. I did not answer the P, R or E items. I found "Governance team" in none of the files I changed. No shell was available, so I ran no checks.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| mgmt2-054 | `knowledge-catalog/capabilities/standards-exception-and-non-conformance-handling.md` | Sources. "Ends when" now covers the review at lapse. New settled exceptions: no exception is open-ended; each records its conditions (or "none beyond the stated scope"), an end date and a review at lapse; at lapse it ends unless renewed or turned into a change to the standard; Enterprise risk's entry is closed or reassessed with it. The maximum length and review interval stay open as policy content. Open question 3 now states the decision |
| mgmt2-054 | `knowledge-catalog/contracts/standards-exception-and-non-conformance-handling.md` | Sources. The decision output names its conditions, end date and review. New output "The outcome of the review at lapse" goes to Product engineering and Enterprise risk (no row yet, open question 4). New guarantees 12 and 13. The error row for `mgmt.undecided.exception-register-and-review` is reworded to the narrowed meaning. Open question 3 updated |
| mgmt2-054 | `knowledge-catalog/specifications/standards-exception-and-non-conformance-handling.feature` | Sources and the "Not covered" line updated. Two scenarios added: "A granted exception records its conditions, an end date and a review at lapse" and "At lapse an exception ends unless renewed" |
| mgmt2-054 | `tools/operations/standards-exception-and-non-conformance-handling.yaml` | `approve-exception` gets guarantees 11 and 12 and a reworded note. New command `record-exception-lapse-review` (verb record; `ai_agent: none`; caller `mgmt:role/standards-steward`; outputs to `pt:subdomain/product-engineering` and `mgmt:subdomain/enterprise-risk`; guarantees 11 to 13; existing codes only) |
| mgmt2-053, mgmt2-098 | `knowledge-catalog/capabilities/technical-standards-approval.md` | Sources. Open question 12 now states what is put to Standards: (1) the contract template unchanged, (2) the error scheme unchanged, (3) the 11 node types and 11 edge types, without the `props` conventions. Each takes Management Team consensus with the CTO's agreement after the Data Management & Security and Compliance checks, and none is taken here. The branch property names (`branches`, `variants`, `replaces`, `adds`, `omits`) stay a Technical Team proposal with no guide 9 rule; they reach Standards only with the `props` conventions or the graph-types decision |
| mgmt2-053, mgmt2-098 | `knowledge-catalog/specifications/technical-standards-approval.feature` | Sources. New scenario "The graph-types decision covers the node and edge types only" |
| mgmt2-051 | `knowledge-catalog/contracts/shared-vendor-contract-ownership.md` | Source. New inputs: the exit decision (Consensus decisions & escalation), and that every product has switched or has an agreed fallback (Shared services management). New output "That the contract has ended". New error row `mgmt.not-ready.products-not-switched-to-replacement`. Open question 6 updated |
| mgmt2-051 | `tools/operations/shared-vendor-contract-ownership.yaml` | New command `record-shared-vendor-contract-end` (verb record; `with_person`; caller `mgmt:role/corporate-buyer`; guarantees 8 and 12), written from guarantees 8 and 12. Open question reworded |
| mgmt2-051 | `knowledge-catalog/contracts/renewal-and-licence-tracking.md` | Source. New inputs: the release of a leaver's licence, and that the legal hold check has cleared. The output "The tracking brought up to date" now also covers a release |
| mgmt2-051 | `tools/operations/renewal-and-licence-tracking.yaml` | New command `record-licence-release` (verb record; `unattended`, deterministic; guarantees 5 and 7; codes `mgmt.not-found.licence-not-tracked` and `mgmt.not-ready.legal-hold-check-not-cleared`), written from guarantee 7. Notes updated |
| mgmt2-051 | `knowledge-catalog/contracts/joiner-and-leaver-setup.md` | Source. New output "That a leaver's accounts are closed" |
| mgmt2-051 | `tools/operations/joiner-and-leaver-setup.yaml` | New command `record-leaver-account-closure` (verb record; `with_person`; guarantees 6 and 11; codes `mgmt.not-ready.no-leaver-signal` and `mgmt.not-ready.legal-hold-check-not-cleared`), written from guarantees 6 and 11 and the error row the contract already had. Open question reworded |

## Graph changes needed

| Item | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| pt2-005 | Product Team | Remove the edge `pt:journey/team-vendor-exit` `uses` `mgmt:capability/supplier-risk-and-exit-planning` (`props.stage: 5`). Change `props.hands_to` of `pt:journey/team-vendor-exit` from "Management: supplier risk and exit planning" to "Management: Enterprise risk, through pt:capability/team-risk-reporting". Stage 5 is already named "Input to the team's risk report", with roles `pt:role/team-purchasing-coordinator` and `pt:role/work-coordinator`, and the edge `uses` `pt:capability/team-risk-reporting` at stage 5 already exists, so neither needs changing |
| mgmt2-052 | Technical | Do not draw `tech:capability/shared-vendor-selection` `precedes` `mgmt:capability/vendor-sourcing-and-selection`. My first-register apply note for that edge (`open-register/apply/mgmt-shared-operations.md`, mgmt-053) is dropped. None of my files cited it |
| mgmt2-014, mgmt2-015 | Management | Nothing from this domain. `mgmt-human-resources` carries stage 6 and `hands_to` of `mgmt:journey/termination`. `mgmt:journey/workplace-leaver-recovery` stays as it is: stage 5 is the hold check, and its `hands_from` "Human Resources: separation of a team member" already covers both Human Resources journeys |

## Error codes needed

| Item | Team | Code | Meaning |
| --- | --- | --- | --- |
| mgmt2-051 | Management | `mgmt.not-ready.products-not-switched-to-replacement` | New. The old contract of a replaced shared vendor is to end while a product has neither switched to the new vendor nor an agreed fallback. The contract stays held (guarantee 12). The caller waits until every product has switched or has an agreed fallback. Used by `mgmt:catalog/contract/shared-vendor-contract-ownership` and `record-shared-vendor-contract-end`. Retry: after change. Source: Technical decisions-steward-survey.md, Architecture & Standards 15 |
| mgmt2-054 | Management | `mgmt.undecided.exception-register-and-review` | Narrow the meaning to: the maximum length of an exception and its review interval are not set by policy. Conditions, an end date and a review at lapse are decided (mgmt2-054). Do not retire it: `approve-exception` and `record-exception-lapse-review` still use it |

## Context-map links implied

None.

## Domain map

| Item | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| mgmt2-053 | Management | Open question 9 (parked Technical Team proposals to Standards): after the mgmt-098 sentence, add what is put to Standards (mgmt2-053). (1) approve the contract template unchanged; (2) approve the error scheme unchanged; (3) approve the 11 node and 11 edge types without the `props` conventions (mode, abstract journeys and deviations, branches), which stay Technical Team proposals. These are proposals toward Standards' decisions; none is decided |

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| mgmt2-054 | `mgmt-risk-compliance` | `knowledge-catalog/capabilities/enterprise-risk-register.md`, `contracts/enterprise-risk-register.md`, `specifications/enterprise-risk-register.feature` (rows on "an exception to an approved standard") | The risk entry for a standards exception is closed or reassessed when the exception lapses. The trigger is the outcome of the review at lapse from Standards (`record-exception-lapse-review`) |
| pt2-005 | `pt-product-development` | `ontologies/product-team/knowledge-catalog/contracts/customer-environment-and-data-migration.md` (Related capabilities row `precedes` `mgmt:capability/supplier-risk-and-exit-planning`) and the Product Team graph edge with the same ids | The basis "Stage 4 before stage 5" falls away once stage 5 of `pt:journey/team-vendor-exit` no longer uses supplier risk and exit planning (and pt2-051 replaces this capability at stage 4). The decision does not name this edge, so it is for the owner to confirm removing it (see Open points) |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| mgmt2-054 | The maximum length of an exception and the review interval are policy content (P) and stay open |
| mgmt2-054 | Whether renewing an exception needs the Technical Team's advice again is not recorded, so `record-exception-lapse-review` sets no such condition |
| mgmt2-054 | The outcome at lapse goes to Enterprise risk, but no context-map row from Standards to Enterprise risk exists yet (entry, open question 4, already open). No row is drawn from this item |
| mgmt2-053 | The three approvals are the Management Team's own consensus decisions, with the CTO's agreement and the two checks. None is taken here; each stays a proposal |
| mgmt2-051 | The four new operations (`record-exception-lapse-review`, `record-shared-vendor-contract-end`, `record-licence-release`, `record-leaver-account-closure`) need `permissions.yaml`, `access-capabilities.yaml` and `lexicon.yaml` regenerated (`generate_tools.py`, stage 2 steward). `validate_tools.py` reports `mgmt.not-ready.products-not-switched-to-replacement` until it is defined |
| mgmt2-051 | Operations that need a choice were not added and should become separate T items: (a) the Technical Team's report that it cannot be ready for a mandatory change (`mandatory-cross-team-change-coordination`, guarantee 10) has no context-map row; (b) who may ask for and who authorises a use of break-glass access is not set; (c) exiting or escalating with a corporate vendor has no rule; (d) handing contract facts to Disputes & claims has no row; (e) recovering a leaver's device, and a device that is not returned, have no contract and no decision; (f) first service agreements and renewals, and re-alignment when a service standard changes, are outside the contracts as written |
| mgmt2-051 | `record-leaver-account-closure`: the graph's secondary mode has a role holder confirm that a leaver's access is closed. Whether that confirmation is an approval before effect is not recorded, so no approval is designed |
| pt2-005 | The edge `pt:capability/customer-environment-and-data-migration` `precedes` `mgmt:capability/supplier-risk-and-exit-planning` rests on the old stage order. Removing it is not named by the decision and is for `pt-product-development` to confirm. The roles on stage 5 remain a role question (R) |
| mgmt2-014, mgmt2-015 | `workplace-asset-register` (entry, specification, tool design) still cites "`mgmt:journey/voluntary-separation`, stage 5, Recovery of devices and removal of access". The journey's stage 6 is now "Removal of access, then recovery of devices". The stage number is stale from earlier work, not from this register, so I did not change it |
