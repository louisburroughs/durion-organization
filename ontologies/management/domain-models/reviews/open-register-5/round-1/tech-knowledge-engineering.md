---
id: mgmt:domain-model/review/open-register-5/round-1/tech-knowledge-engineering
status: draft
owner: Technical Team, Knowledge Engineering
---

# Fifth open register, round 1: Knowledge Engineering

Rows answered: the eight T rows that name `tech-knowledge-engineering` in `README.md` section "Agents named on T items". No P or R row names this agent.

## T rows

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
| --- | --- | --- | --- | --- |
| mgmt5-023 | Answer | (a) Approve the contract template (`ontologies/_templates/contract.md`) unchanged. This is the proposing domain's input; Standards decides by Management Team consensus with the CTO agent's agreement (mgmt4-059). | The template already meets Business Support's security condition for contracts: its "Personal data: never in a contract" block bars names, identifiers and sample persons, and asks for each personal-data row to be named by kind of fact and marked "yes". Nothing in rounds 3 to 4 asked for a change to it. | `mgmt-shared-operations` (Standards, decides); `tech-architecture-standards` (CTO side); `bss-data-management-security`; `mgmt-risk-compliance` |
| mgmt5-024 | Answer | (b) Approve the error scheme (`ontologies/_templates/errors.md`) with one change. **Proposal:** add to the template comment: "A code's meaning and every other column name the business condition by kind of fact; no column holds personal data, a person's name or a value." | Business Support's first condition is "no personal data in error messages". The scheme says only that the code "names the business condition, never a person or a value"; the Meaning and "What the caller does next" columns are not covered. One sentence closes it without changing codes or classes. If Business Support's check finds the existing line enough, this agent can live with (a). | `mgmt-shared-operations` (decides); `bss-data-management-security`; `tech-architecture-standards` |
| mgmt5-025 | Answer | (b) Approve the 11 node types and 11 edge types (`ontologies/_schemas/knowledge-graph.schema.json`) without the `props` conventions, with one change. **Proposal:** add to `_schemas/README.md`: "No node or edge holds personal data, in its label, description or `props`; an Actor node is a role, never a person." | Business Support's second condition is "none in any graph node or `props`". Neither the schema nor its README says so today. The type lists themselves need no change (checked as the same lists, mgmt-098). The `props` conventions stay Technical Team proposals, as the row says. | `mgmt-shared-operations` (decides); `bss-data-management-security`; `tech-architecture-standards` |
| bss5-041 | Answer | **Proposal**, Technical side only: (A) the masking is done on the Product Team's side before hand-over, by the Product Development capability that hands over (pt5-059), using the method Data Management & Security sets (bss5-063). No Technical Team capability masks. The record: the hand-over that names the artifacts states, as a kind of fact, "personal data in the named artifacts masked: yes / no", with the id of the masking record the Product Team keeps. Technical checks only that statement (precondition 3 of `tech:catalog/contract/reverse-engineer-existing-product`); when it is missing or "no", it raises `tech.not-ready.product-artifacts-not-masked`. | C-05 says "mask before hand-over", so the masking must happen before Technical receives anything; and P-69 keeps reading inside the Product Team's environment. The contract's error row already tells the caller "the Product Team masks ... then runs again". Option B (a tool masks inside the Product Team's environment) is still possible as the method, which is Business Support's to choose. | `bss-data-management-security` (deciding team); `pt-product-development` |
| tech5-059 | Answer | (A) **Proposal:** a new operation `tech:operation/semantic-model-registration/record-prefix-entry` of `tech:capability/semantic-model-registration`. Purpose: "Record the prefix a product team has chosen, with the team that recorded it, so later checks find it; the registry approves nothing." Mode: deterministic. The prefix check before it uses the existing `read-registry-entry`. Owner of the row's cross-domain contract: Shared semantic model registry (Technical Team) owns it, because what is exposed is the registry's record and check; the Product Team keeps the meaning of its prefix. | Semantic model registration already "records reusable semantic models ... each with the team that built and governs it"; a prefix entry is the same kind of record. A new capability would duplicate it. Label A of pt4-064 says the team records and the registry approves nothing, which fits a deterministic record operation. The contract template puts a cross-domain contract with "the team that owns what is exposed". | `pt-product-ontology` |
| tech5-060 | Answer | (B) Rename the label to "Shared model notification"; the id `tech:capability/shared-model-fault-notification` stays. **Proposal** for the description: "Passes a notice from the team that governs a registered model to every team recorded as having adopted it: when the model is found faulty or is withdrawn, and before a new version is published." | Since `issue-proposed-version-notice` was added, the capability sends notices that are not about faults; the operations file's own purpose line already says "faulty or withdrawn ... or of a new version". A label that says "fault" would mislead. | None |
| pt5-059 | Stand aside | Which Product Development capability hands over is for `pt-product-development`, with `bss-data-management-security` for the method. Technical's only need, whatever capability is chosen: the hand-over carries the "masked: yes / no" statement and masking record id set out under bss5-041. | The capability lives in the Product Team's domain; Knowledge Engineering owns only the receiving contract. | `pt-product-development`; `bss-data-management-security` |
| pt5-060 | Answer | (A) Yes. **Proposal** wording for each labelled draft proposal: "Drawn from artifacts recorded as masked (masking record `<id>`); no value copied; items that still looked like personal data are listed as found, not copied." | The receiving domain can then check C-05 without reopening the artifacts. It costs one line and rests on facts the Technical contract already holds (precondition 3, guarantee 8 of `reverse-engineer-existing-product`). | `pt-product-ontology` |

## P rows

None names this agent.

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
| --- | --- | --- | --- | --- |
| | | | | |

## R rows

None names this agent.

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
| --- | --- | --- | --- | --- |
| | | | | |

## Cross-team conflicts

None found. The other agents' round-1 answers were not yet written when this was drafted.

Note: tech5-051 says "`tech-knowledge-engineering` has not answered", but its owning agent is `tech-team-management` only, so it is not answered here. For the team's consensus there, this agent's position is (A) draw the row "Registered shared models are packaged for reuse".
