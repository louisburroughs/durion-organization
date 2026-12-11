---
id: mgmt:review/open-register-4-round-2/tech-architecture-standards
status: draft
owner: Technical Team
---

# Round 2: tech-architecture-standards

This file answers every T item and every numbered conflict in `ROUND-2.md` that names this agent, plus tech4-074, which the brief gives to this agent. Every answer is a proposal until The Board's answer is recorded in a "Decisions from review" table.

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| mgmt4-055 | Can live with | (a), as worded | This agent owns the receiving subdomain (Reusable frameworks & components), so it confirms the row and the matching input on `tech:capability/recommendation-and-adoption-register`. Without the row, R-28's corporate caller has no way into the register (see C46). |
| mgmt4-059 | Can live with (agree it is not a team question) | Standards decision by Management Team consensus with the CTO agent's agreement | Standards approval is a reserved Management authority, and the Technical Team only proposes (Technical domain map, Technical standards; mgmt3-063). This agent's part is work: draft and submit the three proposals separately (tech4-025). |
| tech4-046 | Can live with | Contract counsel only; one row per sending subdomain | Licence judgements for adoption, purchase and recommendation stay where they are, so Component sourcing is unaffected. An evaluation trial is not an adoption. |
| tech4-047 | Can live with | (a) | The exception is narrow (evaluation use only), and every licence judgement for adoption, purchase or recommendation stays in Vendor and licence assessment, which keeps the build-or-buy side intact. |
| tech4-048 | Can live with | (a), as worded | This agent's own answer: it keeps R-28 (a Board answer) and Architecture & Standards 9 together, and asks nothing of a team beyond the record it already keeps. |
| tech4-050 | Can live with | (b), as worded | This agent's own answer: the main work stays unattended linking, and `mode_secondary` shows that a person always writes the "no business decision" reason (R-49). |
| tech4-051 | Can live with | (a) Off-boarding only | Stage 3 of `architecture-decision-recording` is this domain's. R-46's first half (the owning role is accountable) already holds there, and nothing in R-46 asks for an off-boarding contributor at that stage. |
| tech4-054 | Can live with | (a), as a template Proposal | The reworded comment only states what the operations files already show. The neutral id format stays a method proposal for Standards, which this agent will carry in its submission (tech4-025, tech4-027). |
| tech4-058 | Can live with | A or B (no preference that blocks) | Both draw an agreed row between the two domains, which is what the design rule needs. If B is chosen, the "back" direction must name `tech:capability/standards-check-definition` as its sender, so the check definitions are not read as coming from the drafted-requirements flow. |
| tech4-061 | Can live with | As worded | Observability patterns are this domain's input (Reference architectures & patterns, "including how to observe them"). Keeping tooling in Monitoring tooling provision and patterns as practices keeps "a finding is sent once" true. |
| tech4-065 | Can live with | As worded | A steward is a role and a verification is a person's act, so splitting them is right. This agent will put the change into the tech4-027 submission to Standards; guide 8 is not edited until Standards approves. |
| tech4-073 | Can live with | Links 2 and 3 as worded; link 1: A preferred, B acceptable | Link 2 is this domain's (Component sourcing), with vendor checks and the contract staying with Procurement. On link 1, A only widens an existing label so the row says that help to meet a mandatory change reaches Product Teams (context-map rule: published constraints come with help); B carries the same help on the same row without saying so, which this agent can live with. |
| tech4-074 | Answer for this domain's pairs (Proposal); stand aside on the rest | See Proposal below | This domain's pairs need no new pattern beyond one missing row in the table. Pairs that do not touch Architecture & Standards are for `tech-team-management` with the domains involved (register row), and `context-map-cartographer` draws. |
| pt4-061 | Can live with | As worded (one row, widened) | Confirms the receiving end: both records reach `tech:capability/recommendation-and-adoption-register` in Reusable frameworks & components. One row fits R-28 and Architecture & Standards 9 read together (tech4-048). |
| pt4-070 | Can live with | Receiving side as settled; sending operation as `pt-product-development` names it | This agent's own answer. It can live with any sending operation `pt-product-development` names, provided it is not `request-standards-exception` (an exception goes to the Management Team's exception handling) and nothing must be approved before the request is sent. |
| C23 | Can live with | Park, as the agent proposed | The register named the wrong agent; the receiving subdomain is this domain's. Correct the "takes part" agent when the row is applied. |
| C37 | Can live with | Take together with tech4-048 | If tech4-048 (a) is agreed, the flag "adoption is read, not reported" is closed: adoption still counts from the shipped-component record, and keeping that record is how the team records it. |
| C46 | Can live with | To the steward with mgmt4-055, not parked | It falls away if mgmt4-055 (a) is agreed. If the Management side decides no row exists, the corporate-adoption input of the register contract changes, so it must go to the steward. |
| C47 | Stand aside | No conflict yet | bss4-075 is `bss-data-management-security`'s P row. This agent's input stands: a copy counts only if it holds no customer or personal data and only for the time the work needs (K-21, P-78). |

## Proposal for tech4-074 (this domain's pairs only)

Builds on the Technical context map, section 2 (`ontologies/technical/domain-models/context-map.md`, lines 106 to 137) and its rule 2 (line 15: Product Teams adopt Technical Team assets because they work, "open host service"). To adopt it, `tech-team-management` and the domains involved agree it, and `context-map-cartographer` edits `domain-coupling.dot` with its table.

1. **Architecture & Standards → Product Teams: Open host service.** New table row. Reusable components, patterns, ADR practice and design systems are published once and adopted by choice; the adoption record and standard requests coming back (pt4-061, pt4-070) are the teams' use of that service, not a second pattern. The table has no row for this pair today.
2. **Experimentation & Innovation ↔ Architecture & Standards (tech4-073 link 2):** covered by the existing customer–supplier row (line 134). The build-or-buy result back is the supplier's reply in the same relation, so no new row.
3. **Architecture & Standards → Delivery Practices & Tooling (tech4-058):** covered by the existing customer–supplier row (line 133). No new row.
4. **Management Team (Workplace technology & support) → Architecture & Standards (mgmt4-055):** the corporation adopts as any team does, so it is the same open host service as row 1, with the Management Team as an adopter. Add "and the Management Team, for corporate adoption" to row 1 rather than a new pair. The existing Architecture & Standards → Management Team customer–supplier row (line 136, standards proposals) is unchanged.

## Cross-team conflicts

None new. C23, C37, C46 and C47 are answered above.
