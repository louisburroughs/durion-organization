---
id: mgmt:catalog/policy/hiring-within-corporate-procedures
status: accepted
steward: mgmt:role/people-and-pay-framework-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/hiring-procedures, mgmt:capability/new-hire-intake, mgmt:subdomain/talent-acquisition, mgmt:capability/common-operating-budget-planning]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - mgmt:rag/organizational-operating-model
  - bss:rag/research-note-selection-and-applicant-records
  - mgmt:catalog/contract/common-operating-budget-planning
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-024)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (3)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-19)
---

# Hiring within corporate procedures

Every team selects and hires its own members **within corporate personnel and budget procedures**. The hiring procedures and the role and pay frameworks that teams hire within are kept in Talent acquisition. Hiring decisions stay with the teams, and Business Support equips them.

1. **The team decides.** Selecting and hiring a member is delegated to the team. For a Product Team this is stated in the operating model and in the Product Team domain map; the Management Team's own Membership & hiring subdomain has the same wording.[^1]
2. **The procedures are corporate.** The hiring procedures, and the role and pay frameworks, that teams hire within sit in Talent acquisition (Human Resources).[^2]
3. **The procedures are a published constraint, and the only approval is on published conditions.** The interface to Product Teams carries the hiring procedures and the published conditions of employment out, and the hires the team has selected back.[^3] The Management Team approves each hire at intake against those conditions only and does not otherwise substitute its judgment for the team's: see [hire approval on published conditions only](hire-approval-on-published-conditions.md).
4. **Hiring must be lawful.** Compliance supplies the employment rules to Talent acquisition.[^4]
5. **Taking on.** Talent acquisition takes on the people a team has selected.[^2]
6. **A team's budget-check result binds the vacancy.** The vacancy is opened only on a result of "fits" from the team's own budget check (`mgmt:capability/common-operating-budget-planning`). A revised draft budget never opens the vacancy for the hire that gave "does not fit"; a later check gives "fits" only in a new hiring journey restarted from the need, against the agreed budget in force at the time of that check. It holds in every team's hiring journey (`mgmt:journey/common-member-hiring`). The check stays the team's own and gives a result only: nobody approves or confirms it.[^5]
7. **What the budget procedures say.** A team checks a hire against its own agreed operating budget, counting the full cost (published base pay, employer taxes and benefits) for the rest of the budget period. There is no corporate approval; if the hire does not fit, the vacancy is not opened.[^6]

The team's side of this rule (that a team selects its own members) belongs to the Product Team: see [`team-selects-its-own-members`](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md).

## Classification

`application-policy`: a choice about how hiring is organized, changeable by decision. It is not an invariant.

## Evidence

Outside evidence gathered on 4 December 2026 (how-to step 17), at US federal and Canadian federal level only. Evidence is not policy: nothing below is a rule for Durion until a catalog entry states it.

- [`bss:rag/research-note-selection-and-applicant-records`](../../../business-support/rag/sources/research-notes/selection-and-applicant-records.md): research note on selection of candidates and applicant records, with its sources listed in the Business Support RAG manifest.

Still missing: the US states and Canadian provinces involved, so no state, provincial or local rule is covered.

## Open questions

- **The procedures themselves are not yet defined.** The operating model lists "hiring and transfer procedures" under "To define", and the Product Team domain map keeps it as open question 3. This entry states only that teams hire within them, not what they require.
- What happens when a team's selected hire does not fit the procedures, the team budget or a published role and rate is not recorded.
- Whether opening a vacancy needs any Management Team step beyond following the procedures is not recorded. (Point 6 settles only that the team's own budget-check result binds the opening; no Management Team step is added by it.)
- Point 6: where each budget-check result is recorded, how long a result of "fits" stands, and where it is noticed that a vacancy was opened without one are not decided. Board answer 5 records one **Proposal**, not a decision: the budget planning capability records each result with its date and the agreed-budget version, a "fits" result stands until the vacancy is opened or that budget changes, and the consensus to open the vacancy cites it. How long a "fits" result stands is for Product Team Finance to say.
- Outside evidence was missing; part is now gathered (see Evidence). Original note: outside evidence is missing for point 4: the US federal and state employment rules that the procedures must carry (see the phase 5 notes).

[^1]: `mgmt:rag/organizational-operating-model`, section 08, table "Delegated to the Product Team": "Select and hire team members within corporate personnel and budget procedures." (evidence, working draft). `ontologies/product-team/domain-models/domain-map.md`, delegated/reserved table. `ontologies/management/domain-models/domain-map.md`, Team Management, Membership & hiring row.
[^2]: `ontologies/management/domain-models/domain-map.md`, Human Resources: introduction ("Hiring decisions stay with the teams, and Business Support equips them") and Talent acquisition row.
[^3]: `ontologies/management/domain-models/context-map.md`, team interfaces, Product Teams and Talent acquisition; Business Support Team and Talent acquisition ("Hiring decisions stay with the team that hires"; wording of the fifth open register, X12).
[^4]: `ontologies/management/domain-models/context-map.md`, link Compliance to Talent acquisition, "Employment rules: Hiring must be lawful".
[^6]: `ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md`, P-19 (bss3-067; recommended by `bss-financial-advisory`), The Board, 10 December 2026. It states only what was already decided; it adds no approval.
[^5]: `ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md` (pt2-024) and `BOARD-ANSWERS.md`, answer 5 (10 December 2026); merged here as a numbered point of this application policy, changeable by decision and not an invariant, by `CONFIRMATIONS.md`, Confirmation 3 (10 December 2026), which removes the separate invariant entry `mgmt:catalog/invariant/budget-check-result-binds-the-vacancy`. `ontologies/management/knowledge-catalog/contracts/common-operating-budget-planning.md`, guarantees 3 and 7; Management domain map, Decisions from review, 5 December 2026.
