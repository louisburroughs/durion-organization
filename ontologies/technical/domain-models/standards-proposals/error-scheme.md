---
id: tech:standards-proposal/error-scheme
status: approved
owner: Technical Team (Architecture & Standards)
contributors: [Technical Team (Knowledge Engineering)]
sources:
  - ontologies/_templates/errors.md
  - ontologies/management/domain-models/reviews/open-register-4/README.md (tech4-025, mgmt4-059)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-024, X1, tech5-020, tech5-052)
  - ontologies/management/domain-models/reviews/open-register-5/ROUND-2-OUTCOME.md (section 2.1, mgmt5-024; section 5)
---

# Standards proposal: the error scheme

**What is proposed.** Approve the error scheme in [`ontologies/_templates/errors.md`](../../../_templates/errors.md) with one change. The scheme is: one error vocabulary per team (`knowledge-catalog/contracts/errors.md`); codes of the form `<prefix>.<class>.<condition-slug>`; the same seven classes for every team (`not-ready`, `declined`, `not-permitted`, `not-found`, `withdrawn`, `provider-unavailable`, `undecided`).

**The change.** Add this line to the template comment in `ontologies/_templates/errors.md`:

> The Meaning and What the caller does next columns, and any message a tool returns with a code, name the condition by kind of fact; they never hold personal data, a person's name or a record's value.

(`bss-data-management-security`'s wording, which this domain preferred; fifth open register, mgmt5-024, option B.)

**Why.** The template already says a code names "the business condition, never a person or a value", but says nothing about the text columns or tool messages. The line meets Business Support's first security condition (no personal data in error messages) without changing a code.

**Decision.** Standards (Management Team, Shared Operations) decides, with the CTO agent's agreement. The agent teams agreed option B by consent on 11 December 2026 (mgmt5-024; X1). This file's status becomes `approved` only once Standards' decision is recorded in the Management domain map's "Decisions from review".

**Approved.** Standards' decision is recorded in `ontologies/management/domain-models/domain-map.md`, Decisions from review (11 December 2026; mgmt5-023, mgmt5-024, mgmt5-025, X1), and the template and schema edits are made (tech5-052).

**When approved.** Add the line and remove the `TEMPLATE STATUS: Proposed` comment from `ontologies/_templates/errors.md`.
