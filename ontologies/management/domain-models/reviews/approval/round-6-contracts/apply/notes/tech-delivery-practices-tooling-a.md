# Round 6 apply notes: tech-delivery-practices-tooling-a

## Progress

- done: tech:catalog/contract/agent-action-observability, 23 marked proposed, 2 changes (sources and Rules enforced: EP-AI-06, EP-AI-14, EP-OPS-11; which term each enforces stays open, row :67)
- done: tech:catalog/contract/api-documentation-contract-tooling-to-mcp-tool-generation-openapi-yaml-permissions-yaml, 8 marked proposed, 3 changes (Links, two Glossary cells)
- done: tech:catalog/contract/api-documentation-contract-tooling-to-security-operations-incident-response-security-relevant-finding, 2 marked proposed, 3 changes (both context-map bullets, Owner, open question 1)
- done: tech:catalog/contract/api-documentation-standards, 19 marked proposed, 6 changes (precondition 3 source, guarantees closing paragraph, sources, Rules enforced, Links, open questions 3 and 4)
- done: tech:catalog/contract/backup-and-recovery-practice, 19 marked proposed, 2 changes (sources and Rules enforced: EP-OPS-11; which term enforces it stays open, row :87)
- done: tech:catalog/contract/capacity-planning-practice, 14 marked proposed, 2 changes (sources and Rules enforced: EP-OPS-12; which term enforces it stays open, row :102)
- done: tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks, 7 marked proposed (rows :103 and :104 narrowed by CHANGES R2-10 to "whether the 'MCP generators' row also carries it"; :105 and :106 as partial cells), 6 changes (Required row 2, Links Product Team, both context-map bullets, two Glossary cells, `sources` mgmt5-026)
- done: tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-shared-services-management-late-tooling-notice, 2 marked proposed (the "When" cell; "What gives way", owned by Shared services management, mgmt-shared-operations-b:190 and :112 merged), 3 changes (two Glossary cells, open question 1)
- done: tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-shared-services-management-tooling-for-a-mandatory-change, 5 marked proposed, 8 changes (both context-map bullets, the "Until the cartographer" sentence, both `sources` quotes, Exposed "What counts as evidence", open question 1, four Glossary cells and one note). Error row `tech.not-permitted.mandatory-change-run-by-technical-team`: "Arranges cover in the Management Team" misstates the Management side (mgmt-shared-operations-b:194); fix open, so the text is left and the row marked *Proposed.*
- done: tech:catalog/contract/component-inventory-tooling, 5 marked proposed, 1 change (Links, cross-domain contract)
- done: tech:catalog/contract/contract-compatibility-checking, 5 marked proposed, 6 changes (guarantees closing paragraph, sources, Rules enforced, Links, open questions 4, 7 and 8). Error row `tech.undecided.breaking-change-versioning-not-defined` (row :129, kind 2): versioning is settled by EP-ARC-07, only announcing is open; whether to narrow its "When" wording to announcing or retire the code is open, so the text is left and the row marked *Proposed.* (see error-code notes)
- done: tech:catalog/contract/dependency-watch-tooling, 10 marked proposed, 5 changes (Outputs finding row, Related capabilities `triggers` row, open question 3, sources, Rules enforced: EP-OPS-13 to EP-OPS-15; which terms enforce them stays open, row :146)
- done: tech:catalog/contract/documentation-and-permissions-checks, 14 marked proposed, 6 changes (guarantee 1 source, sources, Rules enforced, Links Rules, Links cross-domain contract, open question 5)

## Error codes (errors.md, not edited here)

- `tech.undecided.breaking-change-versioning-not-defined` (Technical errors.md): EP-ARC-07 now settles how a breaking change is versioned (a new version beside the old one); only announcing is open. Narrow its meaning to announcing, or retire it: open, for the steward. Source: tech-delivery-practices-tooling-a:129 (contract-compatibility-checking, Error behaviour).
- `tech.not-found.api-documentation-standards-not-found` (api-documentation-standards, Error behaviour): EP-OPS-06 is an approved standard, so a version always exists; the row's "Documents to guide 5 meanwhile; asks for the standards to be drafted" is out of date. Left as written and marked *Proposed.*; whether to reword or retire the code is open. Source: tech-delivery-practices-tooling-a:58.

## Glossary terms (not edited here)

- Technical glossary: "Security-relevant finding" has no entry; the contract names it a proposed Technical term whose tests are P-14 (open register 3). Source: tech-delivery-practices-tooling-a:42.
- Technical glossary, "Completion evidence (of a mandatory change)" (line 157, draft): its text "What it consists of and how it reaches Shared services management are not defined" predates Delivery Practices & Tooling 6 (the tooling's check result, or the team's own declared proof, from the team to Shared services management). Source: tech-delivery-practices-tooling-a:116.
- "What gives way" (C-16's three outcomes) is in no glossary; Shared services management owns its meaning (late-tooling-notice contract, Owner), so it belongs in the Management glossary. Source: mgmt-shared-operations-b:190; tech-delivery-practices-tooling-a:112.
- Management glossary, "Mandatory cross-team change": still says "Who declares it ... not recorded", which Shared Operations 4 and conflict 13 settle; Management's to reword. Source: mgmt-shared-operations-b:189.

## Other (exact text open)

- `api-documentation-contract-tooling-to-mcp-tool-generation-openapi-yaml-permissions-yaml`, Required rows: tech-ai-agent-engineering-b:157 says "Open: not recorded" overstates it (AI & Agent Engineering 4; `mcp-tool-catalog-generation`, guarantees 1 and 2: each operation needs complete documentation and a `permissions.yaml` entry or is left out and reported; each tool takes its description from the API documentation and its permission from `permissions.yaml`); only the file format is unrecorded. Exact text open, so both rows are left as written and marked *Proposed.*
- `ci-cd-practices-pipeline-tooling-to-shared-services-management-tooling-for-a-mandatory-change`, Error behaviour, `tech.not-permitted.mandatory-change-run-by-technical-team`: "Arranges cover in the Management Team" has no record behind it; the work is each Product Team's (mgmt-shared-operations-b:194). Fix open; row marked *Proposed.*
- Rows asking which term enforces a newly added engineering principle (agent-action-observability, backup-and-recovery-practice, capacity-planning-practice, contract-compatibility-checking, dependency-watch-tooling): open; the rules are listed in Rules enforced without a term.
