---
id: mgmt:review/open-register-5-round-2/tech-architecture-standards
status: draft
owner: Technical Team
---

# Round 2: tech-architecture-standards

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| mgmt5-023 | Can live with | (a) Approve the contract template unchanged | The template already keeps personal data out of a contract (the "Personal data: never in a contract" block and column), so it meets Business Support's conditions for contracts. Standards approves the proposal drafted under tech5-020; the `TEMPLATE STATUS: Proposed` comment comes off only after approval. |
| mgmt5-024 | Can live with | B, in `bss-data-management-security`'s wording | Its wording ("The Meaning and What the caller does next columns, and any message a tool returns with a code, name the condition by kind of fact; they never hold personal data, a person's name or a record's value") says what my round-1 line said and also covers tool messages. I prefer it to my own; `tech-knowledge-engineering`'s wording is also acceptable. |
| mgmt5-025 | Can live with | B (also A) | I move to B. My round-1 reason was that the rule is stated only in `CLAUDE.md` and not in `ontologies/_schemas/README.md`; B puts it in the README, which closes that gap better than a line in the proposal file. The type lists stay unchanged either way. |
| mgmt5-026 | Can live with | The tools go directly from the Technical Team to the Product Teams | It follows tech4-073 link 1 A, which sent the method the same way, and the row widened is Delivery Practices & Tooling's, not this domain's. A replacement component that Component sourcing chooses for a mandatory change reaches teams through the existing Reusable frameworks & components rows, so nothing here changes. |
| mgmt5-032 | Can live with | (a) Confirm the use; no template extension | Sender and receiver are both in Shared services management, so no other domain needs to agree a contract. This matches the rule this domain proposed in round 1: a row inside one team is covered by the capability contracts at its ends. |
| mgmt5-040 | Can live with | `mgmt:capability/workplace-technology-planning`, from `approve-system-requirements` | This was my first choice under tech5-033, and `mgmt-shared-operations` owns the choice. It lets mgmt5-080 go ahead. |
| tech5-031 | Can live with | A (write a contract for the back direction only), drafted by this domain as sender | I move from B. `tech-delivery-practices-tooling` shows that the same sender, `standards-check-definition`, already sends check definitions to CI/CD practices & pipeline tooling under a written contract (`technical-standards-to-ci-cd-practices-pipeline-tooling-standards-checks.md`), and the two receivers depend on the definitions in the same way. I could also live with B. |
| tech5-032 | Can live with | A (write the contract) | I move from B. The method's timing depends on this request and its answer (tech5-068), and the Technical catalog already has contracts inside the team, so writing the guarantees down is reasonable. One condition: the contract must not set the timing itself, because that is tech5-068, a P item for The Board. Vendor checks and the purchase contract stay with Procurement (tech4-073). |
| tech5-033 | Can live with | A: write both cross-domain contracts; the sending capability for (1) is `workplace-technology-planning` (mgmt5-040) | Both rows cross teams and feed the one recommendation and adoption register (R-28), so each side needs a contract. The alternative sender, `company-software-administration`, falls away now that mgmt5-040 has named one. Order stays mgmt5-080, then pt5-027. |
| tech5-052 | Can live with | The candidate wording (one file per proposal in `ontologies/technical/domain-models/standards-proposals/<slug>.md`) | `standards-proposal-drafting` is in this domain, and one file per proposal keeps each approval separate (mgmt4-059). The folder is new, so the steward or the main session still confirms it; `mgmt-shared-operations` records the decision for Standards. |
| tech5-056 | Can live with | The candidate wording: (1) Partnership, (2) Customer–supplier, (3) no new row, add to the Why | Each pair reads off rows already on the Technical context map. I could also live with the alternative for (1), Customer–supplier from AI & Agent Engineering, if `tech-ai-agent-engineering` prefers it. `context-map-cartographer` draws once the pairs are agreed. |
| X1 | Can live with | B on both mgmt5-024 and mgmt5-025 | With my move on mgmt5-025, every agent except `mgmt-risk-compliance` now holds B. Compliance said its check passes with no condition, and B adds only a personal-data line that Business Support's conditions ask for, so B should not cost Compliance anything. |
| X22 | Can live with | `workplace-technology-planning` | No split: my proposal and `mgmt-shared-operations`' answer name the same capability. The entry can close. |

## Cross-team conflicts

None. X1 is no longer a split on this domain's side. Whether it closes depends on `mgmt-risk-compliance` accepting B.
