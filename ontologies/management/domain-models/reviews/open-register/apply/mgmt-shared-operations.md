---
id: mgmt:domain-model/review/open-register/apply/mgmt-shared-operations
status: draft
owner: Management Team (Governance)
---

# Open register apply: notes of mgmt-shared-operations

Items carried: T items mgmt-055, 060, 068, 072, 073, 074, 075, 076, 081, 082, 098, 099 (as the vocabulary rule), tech-073, tech-078, tech-081, pt-083, pt-085, bss-041 (same as mgmt-073); W rows mgmt-039, 043, 052, 053. Also touched where an answer changes a file this domain owns: mgmt-056 and mgmt-065 (corporate purchasing's inputs). Not answered: P, R and E items (mgmt-100, mgmt-106 and mgmt-117 stay open). Files are under `ontologies/management/` unless stated. Every changed entry keeps `status: draft` and has the source line `- ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (<item id>)`. No shell was available: no check was run.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| mgmt-055, mgmt-060, mgmt-072, mgmt-073 | `knowledge-catalog/capabilities/supplier-risk-and-exit-planning.md` | Sources; exception for a vendor that passes the checks but will not sign ("returned: terms not agreed", recorded by `record-vendor-return`, same row as a failed check, recommendation stands as "returned"); "failed check is the only reason" now "failed check or terms not agreed"; open question 13 closed; open question 2 states the appetite row and the stage 4 consensus use; new open question 14 (two vendor-check links, advice not a gate) |
| mgmt-055, mgmt-060, mgmt-073 | `knowledge-catalog/contracts/supplier-risk-and-exit-planning.md` | Sources; guarantees 11 (terms not agreed, `record-vendor-return`, no new event) and 12 (two check links as advice); guarantee 5 reworded; open question 8 closed |
| mgmt-055, mgmt-060 | `knowledge-catalog/specifications/supplier-risk-and-exit-planning.feature` | Sources; new scenario "A vendor that passes the checks but will not sign on acceptable terms is returned as terms not agreed"; return-reasons line reworded |
| mgmt-060 | `tools/operations/supplier-risk-and-exit-planning.yaml` | New operation `record-vendor-return` (verb record; `ai-led-human-approved`, approval before effect by `mgmt:role/corporate-buyer`; output to `tech:subdomain/component-sourcing-build-or-buy` on the existing row; no new event; preconditions 1, 2, guarantees 5, 11; existing error codes only) |
| mgmt-055, pt-085, tech-073 | `knowledge-catalog/capabilities/shared-vendor-contract-ownership.md` | Sources; exceptions for terms not agreed and for a team's own or separate contract with a shared vendor (orders under the shared contract through Procurement; no approval gate; adoption recorded in the Technical register); "Used by" stage numbers of `tech:journey/shared-vendor-reselection` noted as moving |
| mgmt-055, pt-085 | `knowledge-catalog/contracts/shared-vendor-contract-ownership.md` | Sources; guarantees 13 (terms not agreed) and 14 (orders under the shared contract) |
| mgmt-055, pt-085 | `knowledge-catalog/specifications/shared-vendor-contract-ownership.feature` | Sources; two scenarios: terms not agreed; a team orders under the shared contract |
| mgmt-073, bss-041 | `knowledge-catalog/contracts/vendor-sourcing-and-selection.md` | Source; vendor-checks input names Security policy & risk and Privacy & data protection (two links as advice before the buying choice) instead of "open which subdomain" |
| mgmt-068 | `knowledge-catalog/capabilities/standards-exception-and-non-conformance-handling.md`, `contracts/...md`, `specifications/...feature` | Sources; open question 3 states the decision (the exceptions register is this capability's record; Enterprise risk holds only the risk entry); contract guarantee 11; new scenario. Conditions, end dates and review stay open |
| mgmt-098 | `knowledge-catalog/capabilities/technical-standards-approval.md`, `specifications/technical-standards-approval.feature` | Sources; open question 12 and a scenario: the three Technical Team proposals (contract template, error scheme, graph types) are three separate decisions by consensus with the CTO's agreement after the check; the recommendation is not a decision; each stays a proposal until decided |
| mgmt-081 | `knowledge-catalog/capabilities/company-software-administration.md`, `contracts/company-software-administration.md`, `tools/operations/company-software-administration.yaml` | Sources; mode pair confirmed (deterministic, secondary ai-led-human-approved); open question 1 closed; approval blocks removed from `propose-software-setup` and `record-software-setup`; approve and decline operations kept only for software outside the bundle and payroll, finance or billing access |
| mgmt-082 | `knowledge-catalog/capabilities/workplace-user-support.md`, `contracts/workplace-user-support.md`, `tools/operations/workplace-user-support.yaml` | Sources; secondary modes `ai-assisted` and `ai-led-human-approved` confirmed; rule kept for reversible, inward effects; new operation `approve-irreversible-or-outward-effect` (verb approve, approval before effect, caller never an AI agent); notes on `record-support-resolution` reworded |
| mgmt-075 | `knowledge-catalog/capabilities/service-performance-review.md`, `contracts/service-performance-review.md`, `specifications/service-performance-review.feature` | Sources; improvements go as proposals to Business Support's Service catalog & service levels and to the Technical subdomain that provides the reviewed service; adoption or decline comes back and is recorded; new scenario |
| mgmt-076, tech-081 | `knowledge-catalog/capabilities/service-agreement-management.md`, `contracts/service-agreement-management.md` | Sources; open question 8 and contract open question 5 closed: the Technical party is `tech:subdomain/packaging-dissemination` through `tech:capability/technical-service-offering`; the agreement names the providing subdomain; link to the new contract |
| mgmt-076, tech-081 | `knowledge-catalog/contracts/shared-services-management-to-packaging-dissemination-service-agreements.md` (new) | One cross-domain contract for the Technical service-agreements row, naming `tech:capability/technical-service-offering` as the Technical side; `status: draft` |
| mgmt-074, mgmt-056, mgmt-065 | `knowledge-catalog/capabilities/corporate-purchasing.md`, `contracts/corporate-purchasing.md` | Sources; one receipt-confirmation row to Payables from Workplace technology & support, Organizational well-being, Disputes & claims and Governance (a later subdomain is added); needs now include Capital planning (financing counsel via `financing-counsel-instruction`) and Compliance (outside investigator via `controller-fraud-outside-investigation`), engaged on Procurement's Suppliers row |
| pt-083 | `knowledge-catalog/contracts/sourcing-strategy-and-spend-overview.md` | Source; agreement of `pt-finance` recorded: spend overview built from Payables' records, no reporting duty on the team, guarantee 10 of `product-purchasing` stands |
| tech-078 | `knowledge-catalog/capabilities/mandatory-cross-team-change-coordination.md`, `contracts/...md` | Sources; late tooling reaches Shared services management on the same row as a late method; stage number of the Technical journey noted as moving |
| mgmt-039, mgmt-099 | `tools/operations/regulatory-requirements-translation.yaml` | `mgmt.undecided.translation-before-obligation-publication` replaced by the existing `mgmt.not-ready.obligations-version-not-approved` (what the contract already uses), so the code is no longer used by any contract or tool design |
| mgmt-052 | `/home/user/durion-organization/guidelines/product-ontology/README.md` | Standards row reworded: an Established rule binds only after one Standards decision, by Management Team consensus with the CTO's agreement, recorded with its reasons; the Established or Proposed tag of each rule is unchanged |

## Graph changes needed

| Item | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| tech-073 | Technical | In `tech:journey/shared-vendor-reselection`, insert a new stage 3 before "Contracting with the replacement vendor": name "Decision to exit the vendor, by Management Team consensus after Enterprise risk checks the continuity plan", roles `mgmt:role/corporate-buyer`, `mgmt:role/chief-technology-officer`, `mgmt:role/management-consensus-facilitator`. Renumber the `uses` edges with `props.stage` 3 and above by one: `mgmt:capability/shared-vendor-contract-ownership` and `bss:capability/contract-drafting` 3 to 4; `tech:capability/component-maintenance-and-release` and `tech:capability/standard-billing-integration` 4 to 5; `mgmt:capability/mandatory-cross-team-change-coordination`, `tech:capability/cross-team-migration-method` and `tech:capability/mandatory-change-tooling` 5 to 6; `pt:capability/release-deployment` and `pt:capability/mandatory-change-planning` 6 to 7. `tech-experimentation-innovation` adds `tech:capability/technology-transfer-experiments` at the renumbered stage 5 "Integration to the new vendor's service". The decision names no capability used at the new stage; none is added |
| mgmt-053 | Technical | Add `tech:capability/shared-vendor-selection` `precedes` `mgmt:capability/vendor-sourcing-and-selection` (the register says draw it or drop it; my reading is to draw it, because the Technical Team recommends and binds on technical fit and Procurement then confirms the checks and contracts: DSS "Open point 4", "L4"). Needs agreement from `tech-architecture-standards` |
| tech-072 (b) | Management | `mgmt:journey/certification-and-external-audit`: add a stage between 4 and 5 named "Advice on the technical effect of a standards exception" using `tech:capability/standards-exception-advice` (my agreement given; the roles are an R row; owner `tech-architecture-standards`) |
| mgmt-072 | Management | None: `mgmt:journey/supplier-exit` stage 4 already `uses` `mgmt:capability/consensus-decision-making` (graph, stage 4), and `mandatory-cross-team-change-coordination` already `requires` consensus decision-making; no edge between the two capabilities is drawn |
| mgmt-081 | Management | None: `mgmt:capability/company-software-administration` already has mode `deterministic` and `mode_secondary: [ai-led-human-approved]` |
| mgmt-082 | Management | None: `mgmt:capability/workplace-user-support` already has mode `ai-autonomous` and `mode_secondary: [ai-assisted, ai-led-human-approved]` |

## Error codes needed

| Item | Team | Code | Meaning |
| --- | --- | --- | --- |
| mgmt-039, mgmt-099 | Management | `mgmt.undecided.translation-before-obligation-publication` | Retire by the mgmt-099 rule (no contract or tool design uses it now): keep the row, mark it retired, cite mgmt-099 and Risk & Compliance 12, replacement `mgmt.not-ready.obligations-version-not-approved`; flag the competency question that cites it (`domain-models/competency-questions.md`) for retest |
| mgmt-039, mgmt-099 | Management | `mgmt.undecided.certification-decision-owner` | Retire (decided Risk & Compliance 9: the Management Team decides which certification to seek, on Standards' proposal); no replacement code; flag its competency question for retest |
| mgmt-039, mgmt-099 | Management | `mgmt.undecided.certification-body-contact-point` | Retire (decided Risk & Compliance 9: Standards deals with the certification body; Compliance is not the single point of contact); no replacement code; flag its competency question for retest |
| mgmt-039, mgmt-099 | Management | `mgmt.undecided.standards-publication-boundary-with-technical-team` | Retire (decided Architecture & Standards 5); no replacement code; still cited in `ontologies/technical/domain-models/competency-questions.md` and a Technical review note, which are historical and do not block; flag for retest. Needs a final `grep` by the steward (my files no longer use it) |
| mgmt-068 | Management | `mgmt.undecided.exception-register-and-review` | Narrow the meaning: the register of exceptions is decided (it is the record kept by `standards-exception-and-non-conformance-handling`); only conditions, an end date and a review of an exception are undecided |

No new code is needed: `record-vendor-return` and `approve-irreversible-or-outward-effect` use codes already defined (`mgmt.not-ready.vendor-checks-not-passed`, `mgmt.not-permitted.product-team-own-vendor`, `mgmt.not-permitted.shared-vendor-not-evaluated-by-technical-team`, `mgmt.not-ready.person-confirmation-needed`, `mgmt.not-found.support-request-not-found`). A vendor returned for terms not agreed is not an error.

## Context-map links implied

| Item | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| mgmt-073, bss-041 | Business Support, Security policy & risk | Management, Procurement | Vendor security check result before the buying choice (advice, not an approval gate); replaces the one row from "Business Support Team" (Management map row 334) | Service |
| mgmt-073, bss-041 | Business Support, Privacy & data protection | Management, Procurement | Vendor privacy check result before the buying choice (advice, not an approval gate); second replacing row | Service |
| mgmt-074 | Management, Workplace technology & support; Organizational well-being; Disputes & claims; Governance | Management, Payables | One row: "Confirmation of receipt before an invoice is payable"; a subdomain that later raises purchases is added to the row | Agreed message |
| mgmt-075 | Management, Shared services management | Business Support, Service catalog & service levels; Technical Team, the subdomain that provides the reviewed service | Name the subdomains on the existing two-way "Service review reports and proposed improvements" rows (Management map lines 336 and 370); add the same row to the Business Support map (it does not yet name it) | Two-way, own row |
| mgmt-076, tech-081 | Management, Shared services management | Technical Team, Packaging & dissemination (through `tech:capability/technical-service-offering`) | Name the Technical party on "Service agreements for research, tools and methods"; one cross-domain contract written (see Changed) | Open host service, two-way |
| mgmt-055, mgmt-060 | Management, Procurement | Technical Team, Component sourcing (build or buy) | Reword the existing return row (Management line 365 and its `.dot` label, Technical line 236) to "failed check, or terms not agreed, and why"; no new row | Existing row, reworded |
| pt-085 | Management, Procurement | Product Team, Purchasing & outside services | Reword the existing rows (Management lines 244 and 365 area): a team orders under a shared vendor's contract through Procurement and holds no separate contract for what it covers; no approval gate added | Existing row, reworded |
| bss-059 | Business Support, Records management & retention | Management, Workplace technology & support; Procurement | Hold-notice routing to these two holders (Corporate records keeping only if Governance confirms); a list of holders per team, not one link per record. Management part of the Board's Option C | Agreed message |

## Domain map

| Item | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| mgmt-055 | Management | Open question 11 (L4: a vendor that passes the checks but will not sign): closed by FINAL-SET mgmt-055 and mgmt-060 ("returned: terms not agreed", same row, `record-vendor-return`) |
| mgmt-068 | Management | The point that no register of exceptions exists (Shared Operations 3): closed by mgmt-068 (the record kept by `standards-exception-and-non-conformance-handling`); conditions, end dates and review stay open |
| mgmt-098 | Management | The open point on the Technical Team's proposals to Standards (contract template, error scheme, graph types): state mgmt-098 (three separate decisions by consensus with the CTO's agreement after the check; each stays a proposal until decided) |
| mgmt-099 | Management | Add as a vocabulary rule for all four error vocabularies (open point): an error code is retired when no contract or tool design uses it; mentions in competency questions and review notes are historical; the row is kept, marked retired, with the deciding record and the replacement; the competency question is flagged for retest |

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| mgmt-055, mgmt-060 | `tech-architecture-standards` | Entry, contract and specification of `tech:capability/shared-vendor-selection` and `build-or-buy-evaluation`; `ontologies/technical/knowledge-catalog/contracts/component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on.md` | The re-recommendation path receives a return for "terms not agreed" as well as a failed check, no new event and no new Technical operation; the earlier recommendation stands as "returned" until build-or-buy evaluation confirms or changes it |
| tech-073 | `tech-experimentation-innovation` | `tech:journey/shared-vendor-reselection`, stage "Integration to the new vendor's service" | Use of `tech:capability/technology-transfer-experiments` at the renumbered stage 5 |
| mgmt-076, tech-081 | `tech-experimentation-innovation` | `tech:catalog/contract/technical-service-offering` | Already cites tech-081; keep it naming itself as the Technical side of the new Management cross-domain contract |
| pt-085 | `pt-finance` | `pt:capability/team-vendor-management`, `product-purchasing` | Orders under a shared contract through Procurement add no approval gate; guarantee 10 of `product-purchasing` stands (pt-083) |
| mgmt-074 | `mgmt-finance-investor-relations` | Procurement to Payables purchases-for-payment contract; Payables | The receipt-confirmation row from the four requesting subdomains |
| mgmt-073, bss-041 | `bss-data-management-security` | Vendor security assessment and privacy check entries | Results go to Procurement from Security policy & risk and from Privacy & data protection as advice, not an approval gate |
| mgmt-075 | `bss-service-management` | Business Support context map and Service catalog & service levels entries | Add the two-way "Service review reports and proposed improvements" row with the subdomains named |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| mgmt-082 | `scripts/validate_tools.py` does not read `mode_secondary`: it will flag `approve-irreversible-or-outward-effect` under the ai-autonomous rule (an AI-autonomous command must be unattended with review after effect). The rule needs to allow a secondary mode's operations; that is a Technical steward change, not made here |
| mgmt-081 | Approval of changes to payroll, finance or billing access is Business Support's Identity & access management's; no role id for that approver is named, so the approve and decline operations keep `mgmt:role/workplace-technology-administrator` as approver. What the standard bundle holds is open |
| mgmt-060, mgmt-082 | Two new operations need `permissions.yaml`, `access-capabilities.yaml` and `lexicon.yaml` regenerated (`generate_tools.py`; the stage 2 steward), and the index of the new cross-domain contract regenerated |
| mgmt-043 | Only the operations the open-register decisions name were added (`record-vendor-return`, `approve-irreversible-or-outward-effect`); no other operation a Shared Operations contract requires is named in the register, so none was invented |
| mgmt-053 | The register leaves it to draw the edge or drop it; the Technical graph is the Technical steward's and `tech-architecture-standards` must agree |
| mgmt-098 | The three approvals are the Management Team's consensus decisions, not made here: each stays a proposal |
| mgmt-068 | Whether an exception has conditions or an end date, and a review when it lapses, is not decided |
| tech-072 (b) | The journey stage and its roles (an R row) are not mine; I give my agreement only, no file of mine changed |
