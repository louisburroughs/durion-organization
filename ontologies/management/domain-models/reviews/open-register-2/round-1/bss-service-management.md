---
id: mgmt:domain-model/review/open-register-2/round-1/bss-service-management
status: draft
owner: Business Support Team
---

# Round 1: bss-service-management

| Id | Response (Answer / Already settled / Not a team question / Stand aside) | The answer, the decision, or the kind | Reason and sources |
| --- | --- | --- | --- |
| bss2-054 | Answer | Option A: no stage of `bss:journey/new-service-introduction` is split; stage 5 "Check of the service against the service standards" stays before stage 6 "Agreement of the service in the service agreements", and nothing else changes. | Service Management 5 (`ontologies/business-support/domain-models/decisions-steward-survey.md`) fixes only the order (check precedes agreement), and that order is already in the graph; the decision names no stage to split, so a split would add stages nobody decided (`open-register/apply/bss-service-management.md`, Graph changes bss-099 and Open points; `open-register/LEFT-OPEN.md`, Open points bss-service-management). |
| bss2-056 | Answer | The Technical party to the "service catalog" row (Business Support context map, Technical Team table, first row) is `tech:subdomain/packaging-dissemination`, through `tech:capability/technical-service-offering` as the single contact point; Business Support's side is `bss:subdomain/service-catalog-service-levels`. Name both in the row, matching the Technical context map's existing "Packaging & dissemination / service catalog / Two-way" row. | Follows The Board's choice B for the service-agreements row (mgmt-076 and tech-081: `open-register/BOARD-ANSWERS.md`, Question 4; `open-register/FINAL-SET.md` rows mgmt-076 and tech-081), so the Technical Team has one contact point for both rows; the Technical context map already names Packaging & dissemination for this row (`ontologies/technical/domain-models/context-map.md`, line 185). The condition that the agreement names the providing subdomain for each service carries over (`mgmt-shared-operations`). Needs agreement from `tech-experimentation-innovation`, `tech-architecture-standards` and `mgmt-shared-operations`. |
| pt2-030 | Stand aside | Leave to `pt-go-to-market`, with the Management agent for Revenue collection & billing operations. | The three points (how billing's acceptance is carried back, what else makes sales ready, how a launch that does not sell is recognised) sit in `pt:capability/sales-readiness-confirmation` (`ontologies/product-team/knowledge-catalog/contracts/sales-readiness-confirmation.md`, Open questions 1, 3, 4) and in a Product Team to Management hand-over; neither Service catalog & service levels nor Service usage & demand reporting is a party (`open-register/FINAL-SET.md`, pt-109). The role point in the source (which role confirms) is a role question and is not answered here. |

## Cross-team conflicts

None.
