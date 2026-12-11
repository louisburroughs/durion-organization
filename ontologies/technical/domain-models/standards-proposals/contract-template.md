---
id: tech:standards-proposal/contract-template
status: approved
owner: Technical Team (Architecture & Standards)
contributors: [Technical Team (Knowledge Engineering)]
sources:
  - ontologies/_templates/contract.md
  - ontologies/management/domain-models/reviews/open-register-4/README.md (tech4-025, mgmt4-059)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-023, tech5-020, tech5-052)
  - ontologies/management/domain-models/reviews/open-register-5/ROUND-2-OUTCOME.md (section 2.1, mgmt5-023; section 5)
---

# Standards proposal: the contract template

**What is proposed.** Approve the contract template in [`ontologies/_templates/contract.md`](../../../_templates/contract.md) unchanged, as the standard form for every capability contract and cross-domain contract in every team's knowledge catalog.

**Why.** Every catalog already uses it. It keeps personal data out of a contract: inputs and outputs are named by kind of fact, and each table has a "Personal data" column. That meets Business Support's security condition for contracts ("no personal data in error messages, none in any graph node or `props`").

**Checks before the decision.** Business Support's security check: passed. Compliance's check: passed, with no condition (fifth open register, mgmt5-023).

**Decision.** Standards (Management Team, Shared Operations) decides, with the CTO agent's agreement. The agent teams agreed option (a), approve unchanged, by consent on 11 December 2026 (fifth open register, mgmt5-023). This file's status becomes `approved` only once Standards' decision is recorded in the Management domain map's "Decisions from review" (`mgmt-shared-operations`, tech5-052).

**Approved.** Standards' decision is recorded in `ontologies/management/domain-models/domain-map.md`, Decisions from review (11 December 2026; mgmt5-023, mgmt5-024, mgmt5-025, X1), and the template and schema edits are made (tech5-052).

**When approved.** Remove the `TEMPLATE STATUS: Proposed` comment from `ontologies/_templates/contract.md`; nothing else in the template changes.
