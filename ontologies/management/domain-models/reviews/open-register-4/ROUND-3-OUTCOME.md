---
id: mgmt:review/open-register-4-round-3-outcome
status: draft
owner: Management Team
---

# Fourth open register: round 3 outcome

Collated from [`ROUND-3.md`](ROUND-3.md) and the nine files in [`round-3/`](round-3/) (`bss-coaching-advice`, `bss-data-management-security`, `bss-financial-advisory`, `bss-service-management`, `bss-team-management`, `mgmt-finance-investor-relations`, `mgmt-strategy-governance`, `pt-management`, `tech-team-management`). Round 3 had six items. **Four are settled by consent, one is partly settled and waits on other agents, and one was not asked.** Two of the settled items change a stage's roles or a capability's owner, so The Board confirms them (they are questions C-07 and C-08 in [`CHOICES.md`](CHOICES.md)). Every wording is a proposal until The Board's answer is recorded.

## Settled

| Id | Settled answer | Agents consenting |
| --- | --- | --- |
| bss4-057 | **Consent.** Add to the Business Support-wide total of confidential-service use: "The line is published only when it covers two or more teams with fewer than 5 members. Otherwise it is merged into the next period's line." The counts come from service request counts only, never from coaching records. `bss-service-management` withdrew its round-2 "not a team question (P)" on the one-team case: P-15 already says a group under 5 is "merged or withheld", so choosing "merged" is the report's own design. `bss-data-management-security`'s objection is lifted if this wording is added. **C15 stays parked** in the Business Support domain map's open questions: whether P-15's "reason sent to Enterprise risk" also applies to the merged line needs a row from Service usage & demand reporting to Enterprise risk, and only The Board can say it applies. Knock-on: the outcome of the `team-usage-reporting` specification (when the line is published) and the matching guarantee in its contract. | `bss-service-management`, `bss-data-management-security`, `bss-coaching-advice` |
| bss4-062 | **Consent; goes to The Board to confirm** (C-07; a stage-role change). At stage 7 of `bss:journey/tmlu-commitment-dispute` the sender is the escalating team's own Consensus facilitator (E-3): `pt:role/consensus-facilitator` for a Product Team member, `bss:role/bss-consensus-steward` for a Business Support member (K-02), `tech:role/consensus-facilitator` for a Technical Team member. A Management Team member's matter goes by that team's own route (E-1) through `mgmt:role/management-consensus-facilitator`. `bss:role/consensus-facilitator` **stays on the stage as a non-sender**, only because it owns escalation readiness guidance and the process history (the steps already taken, never the content of coaching), given at the team's request. It does not send, does not record the decision, carries no messages between the sides (K-01), and nothing it gives is a condition of sending (`bss-coaching-advice`'s added sentence, with `bss-team-management`'s). Reason: stage 7 uses `bss:capability/escalation-readiness-guidance` and `bss:capability/escalation-process-history`, both owned by that role. `bss-coaching-advice` and `pt-management` could also live with "comes off" if those two capabilities keep a Coaching & Advice role or a gap note. | `bss-coaching-advice`, `bss-team-management`, `pt-management` |
| bss4-064 | **Terms named** by the four sending domains, from existing glossary entries only (details below). Each is a `relates_to` edge from the contract node to an existing term. Nothing is guessed. | `bss-coaching-advice`, `bss-service-management`, `bss-financial-advisory`, `bss-data-management-security` |
| C39 | **Consent; The Board confirms** (C-08; it changes a capability's owner). `mgmt-finance-investor-relations` can live with `mgmt-strategy-governance`'s wording, and withdrew its round-2 argument that the domain map was the later statement, because P-56 is a recorded decision. The consensus text is `mgmt-strategy-governance`'s round-3 wording: "Capital planning sets the funding envelope for the whole portfolio: the capital available for ventures and any conditions on its use (cash, treasury and financing conditions). Product portfolio management sets each venture's envelope (its amount, time box and milestones) within that portfolio envelope, at the investment decision. A venture envelope that would go beyond the portfolio envelope or its conditions goes back to Capital planning before the investment decision is made. The venture envelope then travels from Product portfolio management as the precondition of first-member choice and the first budget." Capital planning still holds cash flow, treasury and payment runs, so it moves the money once Product portfolio management has set the envelope. No figure is set (pt4-077 is a P question, P-36). | `mgmt-finance-investor-relations`, `mgmt-strategy-governance` |

### bss4-064: terms for the ten new contract nodes

Sources: `bss-coaching-advice` (four contracts), `bss-service-management` (three), `bss-financial-advisory` (two), `bss-data-management-security` (one), as named in `open-register-3/apply-3/steward-bss.md` section 3.

**Coaching & Advice (`bss-coaching-advice`), contracts sent from Consensus facilitation & escalation support:**

| Contract | Terms |
| --- | --- |
| `bss:contract/consensus-facilitation-escalation-support-to-consensus-decisions-escalation-consensus-facilitation` (to a Product Team) | `bss:term/consensus-facilitation`, `bss:term/facilitated-discussion`, `bss:term/confidentiality-wall` |
| `bss:contract/consensus-facilitation-escalation-support-to-tech-consensus-decisions-escalation-consensus-facilitation` (to the Technical Team) | `bss:term/consensus-facilitation`, `bss:term/facilitated-discussion`, `bss:term/confidentiality-wall` |
| `bss:contract/consensus-facilitation-escalation-support-to-bss-consensus-decisions-escalation-consensus-facilitation` (Business Support's own) | `bss:term/consensus-facilitation`, `bss:term/facilitated-discussion`, `bss:term/confidentiality-wall`, `bss:term/neutral-go-between` (K-01), `bss:term/steps-already-taken` |
| `bss:contract/consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching` (the Management Team's own deadlocks) | `bss:term/confidentiality-wall`, `bss:term/steps-already-taken`, `bss:term/process-history` (not `consensus-facilitation` or `facilitated-discussion`: this contract is coaching, not facilitation of a team discussion) |

"Help has ended" and "Deadlock (of the Management Team)" have no glossary entry, so none fits for them; they stay reported for the glossary.

**Service Management (`bss-service-management`):**

| Contract | Terms |
| --- | --- |
| `bss:contract/service-usage-demand-reporting-to-team-budget-profit-share-allocation-usage-reports` (Business Support's own budget) | `bss:term/service-usage`, `bss:term/usage-report` |
| `bss:contract/service-usage-demand-reporting-to-tech-team-budget-profit-share-allocation-usage-reports` (Technical Team) | `bss:term/service-usage`, `bss:term/usage-report` (no Technical glossary term fits the receiving side; whether to add one is for `tech-team-management`) |
| `bss:contract/service-usage-demand-reporting-to-mgmt-team-budget-usage-reports` (Management Team) | `bss:term/service-usage`, `bss:term/usage-report` |

`bss-service-management` also gave an optional Proposal: link the own-team contract to `bss:term/operating-budget-business-support-team` and the Management contract to `mgmt:term/operating-budget-of-a-team` (needs `mgmt-team-management`'s agreement), as the existing Product Team contract does with `pt:term/operating-budget`. If adopted, the term is added to each contract's "Shared meaning" table in the same apply. If not, nothing is left open.

**Financial Advisory (`bss-financial-advisory`):** both contracts take `relates_to` (`role: "shared-meaning"`) edges to `bss:term/team-pricing-limit`, `bss:term/advice-as-opposed-to-approval`, `bss:term/pricing-option` and `bss:term/pricing-question`:

- `bss:contract/pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice`
- `bss:contract/pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice`

"Effect of a pricing option" has no glossary entry, so no edge (it stays the contracts' open question 3 and the pricing-advice entry's open question 9).

**Data Management & Security (`bss-data-management-security`):** `bss:contract/security-policy-risk-to-purchasing-outside-services-vendor-check` takes edges to `bss:term/vendor-security-requirements`, `bss:term/vendor-assessment-result`, `bss:term/vendor-s-evidence`, `bss:term/vendor` and `bss:term/advice-as-opposed-to-approval`. Not `bss:term/vendor-check-result` (its definition covers Vendor management advice explaining the result, not this hand-over). The contract's "Vendor check" row stays "Open; in no glossary". `vendor` has no definition yet; it is Procurement Advisory's to define, and the edge only points to it.

## Partly settled

| Id | What has consent | What waits |
| --- | --- | --- |
| tech4-074 | **Consent between the two agents who answered.** `tech-architecture-standards`' four points (for its own pairs) are accepted by `tech-team-management` as written: (1) Architecture & Standards to Product Teams: open host service, a new table row (reusable components, patterns, ADR practice and design systems published once and adopted by choice; the adoption record and standard requests coming back are the teams' use of that service, not a second pattern). (2) Experimentation & Innovation and Architecture & Standards: covered by the existing customer-supplier row (line 134); no new row. (3) Architecture & Standards to Delivery Practices & Tooling: covered by the existing row (line 133); no new row. (4) Management Team (Workplace technology & support) to Architecture & Standards: add "and the Management Team, for corporate adoption" to row 1; the existing customer-supplier row (line 136) is unchanged. `tech-team-management` **stands aside** on the three pairs that touch Architecture & Standards and are not among those four points (AI & Agent Engineering with Architecture & Standards, lines 85 to 88 and 92; Knowledge Engineering with Architecture & Standards, lines 89 and 96; Delivery Practices & Tooling with Architecture & Standards, lines 76 and 90): they belong to `tech-architecture-standards` with the domain at the other end. | `tech-team-management`'s **Proposals for the other pairs (1 to 6)**; each is agreed once the domains named agree, and no other agent has answered yet (see below). |

`tech-team-management`'s Proposals (pairs that do not touch Architecture & Standards; `context-map-cartographer` draws each pair once the domains named agree):

| Pair | Proposed pattern and row | Needs agreement from |
| --- | --- | --- |
| 1. Talent Development and Team Management | Partnership, new row: "Admission, first-TMLU inputs, TMLU closed on transfer, training cost against the budget; readiness findings out, advancement decided by consensus back." | `tech-talent-development` |
| 2. Experimentation & Innovation and AI & Agent Engineering | Partnership, new row: "Experiment findings and sandboxes into agent tooling; tooling back for validation and packaging (D-11)." `tech-team-management` stands aside if customer-supplier is preferred. | `tech-experimentation-innovation`, `tech-ai-agent-engineering` |
| 3. Knowledge Engineering to Experimentation & Innovation | Customer-supplier, new row: "Registered shared models are packaged for reuse." (An older row, line 67, never drawn.) | `tech-knowledge-engineering`, `tech-experimentation-innovation` |
| 4. AI & Agent Engineering to Delivery Practices & Tooling | Covered by the existing customer-supplier row (line 133); no new row. | none |
| 5. Team Management and the Management Team | Customer-supplier, new row: "Selected hires, resignations, allocations and risk reports out; employment, payroll, TMLU procedures and the Management Team's decision on an escalated matter back (binding, except on a hiring decision, where it is input)." Not Conformist: in this table that pattern is kept for approved standards only (line 137, principle 2). Adds a Business Support node and a Team Management node to `domain-coupling.dot`, so the image `alt` text changes ("with Product Teams, the Management Team and Business Support"). | `mgmt-human-resources`, `mgmt-strategy-governance` |
| 6. Business Support to Team Management | Open host service, new row: "Facilitation, screening, training and financial advice, used by the team as a customer; advice only." Business Support's security and privacy policies stay the binding exception and come in on rows outside Team Management. | `bss-coaching-advice`, `bss-people-enablement`, `bss-financial-advisory` |

If the Management agents prefer another pattern for pair 5, only the diagram changes; park it in the Technical domain map's open questions. No journey stage, capability owner or specification outcome changes.

## Not done

| Id | Why |
| --- | --- |
| pt4-068 | Not put to round 3. Its named owner, `context-map-cartographer`, draws only what is decided, and `pt-management` and `mgmt-strategy-governance` stand aside; no owner answers. Listed as not done in `LEFT-OPEN-4.md`. |

## Still open

- Team items: tech4-074 pairs 1 to 6 wait on the agents named above; pt4-068 is not done.
- For The Board: C-07 (bss4-062 stage-7 roles) and C-08 (C39), with the P, R, E and other C questions in `CHOICES.md`.

## Apply notes

Work points the agents named in round 3. They are work, not new decisions.

| Item | Note | Named by |
| --- | --- | --- |
| bss4-057 | Add the sentence to the `team-usage-reporting` specification and the matching guarantee in its contract. The counts come from service request counts only. Keep C15 parked in the Business Support domain map's open questions. | `bss-service-management`, `bss-coaching-advice` |
| bss4-062 | Stage 7: list the escalating team's own Consensus facilitator as the sender and keep `bss:role/consensus-facilitator` with the stage note "Gives escalation readiness guidance and the process history (steps taken, never their content); does not send the matter and carries no messages between sides (E-3, K-01)." This is a stage-role change: apply it only after The Board confirms. | `bss-coaching-advice`, `bss-team-management`, `pt-management` |
| bss4-064, Coaching & Advice | The glossary entry "Consensus facilitation" still reads as hiring only ("given first when a team cannot reach consensus on a hiring decision"; "for Business Support's own agent to confirm"); widen it to every matter a team cannot settle by consensus. In the first two contracts, the "Shared meaning" row "Consensus facilitation \| none yet" then points to the glossary entry. | `bss-coaching-advice` |
| bss4-064, Financial Advisory | Both pricing-advice contracts say *Pricing option* is "in no glossary", but `bss:term/pricing-option` exists (glossary line 191); the cell should read "Business Support". The *Team pricing limit* glossary entry (line 192) still says "whether it applies to a proposed product is not recorded", while Financial Advisory decision 10 records that it is applied as it would apply; bring the glossary into line. The receiving side's `documented_by` edges (from `pt:subdomain/pricing-subscriptions` and `pt:subdomain/new-product-ontology-proposals`, and any Product Team terms) belong in the Product Team graph and are `pt-go-to-market`'s and `pt-product-evolution`'s to name. | `bss-financial-advisory` |
| bss4-064, Data Management & Security | List the five term ids in the contract's "Shared meaning" table. `vendor` needs a definition from Procurement Advisory. | `bss-data-management-security` |
| bss4-064, Service Management | If the optional operating-budget terms are adopted, add them to the "Shared meaning" tables in the same apply; the Management one needs `mgmt-team-management`. | `bss-service-management` |
| bss4-064, glossary gaps | "Help has ended" and "Deadlock (of the Management Team)" have no glossary entry; report them to `knowledge-steward`. | `bss-coaching-advice` |
| tech4-074 | `context-map-cartographer` checks the pairs against the tables before editing `domain-coupling.dot`, and edits it with its table; pairs 5 and 6 add two nodes and change the `alt` text. | `tech-team-management`, `tech-architecture-standards` |
| C39 | After The Board confirms, change the Management capability that sets the envelope (Capital planning for the portfolio envelope; Product portfolio management for each venture's), and confirm it together with pt4-077. | `mgmt-finance-investor-relations`, `mgmt-strategy-governance` |
| From round 1 | In `ontologies/business-support/rag/manifest.yaml`, the licence field of `bss:rag/usc-42-2000e-7` says "Government of Canada" for a US Code section, which looks wrong (research librarian, for `knowledge-steward`). | `research-librarian` |
