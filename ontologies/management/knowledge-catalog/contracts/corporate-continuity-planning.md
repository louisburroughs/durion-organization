---
id: mgmt:catalog/contract/corporate-continuity-planning
status: accepted
steward: mgmt:role/continuity-and-emergency-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/corporate-continuity-planning
graph_nodes: [mgmt:capability/corporate-continuity-planning]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 5)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 5)
  - mgmt:catalog/capability/corporate-continuity-planning
  - mgmt:catalog/specification/corporate-continuity-planning
  - mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk
  - pt:catalog/policy/team-manages-its-own-key-person-dependency
  - mgmt:catalog/contract/capital-planning-to-enterprise-risk-financial-exposure
  - mgmt:catalog/contract/supplier-risk-and-exit-planning
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-056)
  - ontologies/management/domain-models/reviews/open-register-4/ROUND-2-OUTCOME.md (mgmt4-056, row 1 option A)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-033)
  - ontologies/management/domain-models/reviews/open-register-5/README.md (pt5-030)
  - pt:catalog/contract/sre-to-enterprise-risk-recovery-results
---

# Corporate continuity planning: capability contract

Promises the corporation that its own continuity plan for loss of people, funding, systems or a critical supplier is drafted from the inputs gathered, stands only once the accountable role holder has approved it, and decides nothing that belongs elsewhere: no vendor exit, no emergency declaration, no product's backup and recovery requirements. Written for `mgmt:journey/supplier-exit`, stage 2. What the plan must hold is not recorded, so the contract promises how a plan comes to stand, not its content.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The accepted supplier risk assessment, and the exit plan where one exists | The assessed risk of losing a vendor the corporation or every product depends on | Procurement (Shared Operations); supplier risk and exit planning, on the row "Enterprise risk and Procurement (both ways)", which carries the accepted supplier risk assessment back and the continuity-plan check before an exit (Shared Operations 5 and 8) | no | in `mgmt:journey/supplier-exit`, always; otherwise when supplier risk has changed |
| The financial exposure | Funding gaps and commitments the cash forecast shows, in Finance's terms | Capital planning (context-map row "Financial exposure"; cross-domain contract `capital-planning-to-enterprise-risk-financial-exposure`) | no | when the plan is prepared or revised |
| The approved product backup and recovery requirements | Which requirements Standards has approved | Standards (Shared Operations), from `mgmt:capability/backup-and-recovery-requirements-approval`, on a separate row Standards to Enterprise risk, "Approved backup and recovery requirements, for the corporate continuity plan" (fourth open register, mgmt4-056, row 1, option A) | no | when the plan is prepared or revised |
| The emergency access arrangements | Which critical accounts are held for emergency access (never the credentials) | Workplace technology & support (Shared Operations), on the row Workplace technology & support to Enterprise risk, "Which critical accounts are held for emergency access (never the credentials), for continuity planning" (fourth open register, mgmt4-056, row 2) | no | when the plan is prepared or revised |
| The Management Team's own key-person dependency | Which responsibilities in the Management Team depend on one person, by role | The Management Team's one approved risk report for the cycle, assembled by `mgmt:capability/team-risk-reporting` in its Project management (residual key-person dependency, from key-person dependency management, journey stage 1), through the enterprise risk register (guarantee 8; The Board, second confirmation cycle, C-14) | no: responsibilities only (steward survey Risk & Compliance 7) | when the plan is prepared or revised |
| Risk scenarios and supplier exposure | The risks the plan addresses, from the enterprise risk register | Enterprise risk officer (same subdomain) | no | always |
| A Product Team's recovery results | Whether a product's recovery met the approved requirements | Product Teams, SRE (`pt:subdomain/sre`; `pt:journey/backup-and-recovery-assurance`, stage 8), on the row SRE to Enterprise risk, "Results of the team's recovery tests (restore and failover), for the continuity plan; never a gate on the team", in both teams' maps (fourth open register, mgmt4-056, row 3); carried by `pt:catalog/contract/sre-to-enterprise-risk-recovery-results` as the event `pt:event/recovery-exercising/recovery-results-reported` (fifth open register, pt5-030) | no | when reported |
| What exercises of the plan showed | Findings of an exercise | Continuity plan exercising (same subdomain) | no | when an exercise has been held |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The draft plan or revision | A proposed corporate continuity plan | Continuity and emergency coordinator, for approval | no |
| The corporate continuity plan | The approved plan, which stands until a later approved revision replaces it | Enterprise risk (held); continuity plan exercising and emergency declaration and coordination (same subdomain). *Proposed:* Open: whether and how it reaches other domains and teams (entry, open questions 4 and 5) | no |
| *Proposed.* The decline of a draft | That the draft does not stand, and why | Continuity and emergency coordinator; Enterprise risk officer | no |

## Preconditions

1. Inputs on the corporation's critical people, systems, suppliers and cash have been gathered (*Keeping the corporate continuity plan ready*, stage 1; specification, "An approved plan stands as the corporation's continuity plan", Given).
2. In `mgmt:journey/supplier-exit`: Procurement has an accepted supplier risk assessment for the vendor (`mgmt:capability/supplier-risk-and-exit-planning`, guarantee of acceptance; specification, "The loss of a critical vendor is put to the plan without deciding the exit", Given).
3. *Proposed.* For reading the plan: a plan has been approved.

## Guarantees

1. *Proposed.* A drafted plan or revision stands as the corporation's continuity plan only once the accountable role holder has approved it ("An approved plan stands as the corporation's continuity plan"; graph mode reason).
2. *Proposed.* A draft not approved, or declined, does not stand; the plan last approved, if any, still stands ("No draft stands as the plan before it is approved").
3. In the supplier-exit journey, the loss of the assessed vendor is among the disruptions the plan is checked for, and the plan decides neither the exit nor a replacement ("The loss of a critical vendor is put to the plan without deciding the exit"; recorded gap, `mgmt:journey/supplier-exit`, stage 4).
4. No product's backup and recovery requirements are set in the corporate plan; they follow the standards path ("A product's own backup and recovery requirements are not set in the corporate plan"; policy, point 2).
5. No company-wide view of key-person dependency is held in the plan ("The corporate plan does not take over a team's key-person dependency"; `pt:catalog/policy/team-manages-its-own-key-person-dependency`, point 2).
6. Preparing or approving the plan declares no emergency; declaring sits in emergency declaration and coordination (graph: separate capability; entry, Where it sits). No scenario: an ordering fact, not a behaviour.
7. *Proposed.* Nothing is invented where the plan's content, its review interval or its approver is not recorded: the work stops on the open question (entry, open questions 1 and 2).
8. Continuity input names responsibilities only, never a person; a team's continuity input and its residual key-person dependency reach the plan only in that team's approved risk report for the cycle, through the enterprise risk register (steward survey Risk & Compliance 5 and 7). No scenario yet.
9. Before the Management Team decides by consensus to exit a vendor every product depends on, Enterprise risk has checked the continuity plan for the loss of that vendor; the check informs the decision and makes none (steward survey Shared Operations 5; guarantee 3). No scenario: the decision is Consensus decision-making's.

## Error behaviour

All codes are *new*, proposed in this run's notes, except the reused supplier risk code.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The plan is asked for, or relied on, and none has been approved | `mgmt.not-ready.continuity-plan-not-approved` | Nothing is returned as the plan (guarantee 2) | Takes the draft to approval |
| *Proposed.* The accountable role holder declines a draft | `mgmt.declined.continuity-plan-declined` | The draft does not stand; the plan last approved still stands | Changes the draft and proposes again |
| *Proposed.* No plan, approved or drafted, exists | `mgmt.not-found.continuity-plan-not-found` | Nothing is returned as a plan | Has a plan drafted |
| *Proposed.* A draft is to be approved and who approves the plan is not set | `mgmt.undecided.continuity-plan-approver-not-set` | The approving role is the accountable role until it is set; the use is flagged | Stops and raises the open question (entry, open question 1) |
| *Proposed.* What the plan must hold, or how often it is reviewed, is needed | `mgmt.undecided.continuity-plan-content-not-defined` | Nothing is assumed as a required content or interval (guarantee 7) | Stops and raises the open question (entry, open question 2) |
| The plan is taken as a decision to exit a vendor, a declaration of emergency or a product's requirements | `mgmt.not-permitted.continuity-plan-is-not-a-decision` | Nothing is decided by the plan (guarantees 3, 4 and 6) | Takes the matter to the capability that decides it |
| In the supplier-exit journey, no accepted supplier risk assessment exists for the vendor | `mgmt.not-ready.supplier-risk-assessment-not-accepted` (existing) | The vendor's loss is not put to the plan as assessed | Asks Procurement for the accepted assessment |

## Rules enforced

- `mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk`: where the plan is held (output); guarantee 4 (point 2); guarantee 6 (point 3).
- `pt:catalog/policy/team-manages-its-own-key-person-dependency`: guarantee 5.
- `mgmt:catalog/policy/corporate-buying-sits-in-procurement`: precondition 2; supplier risk is assessed in Procurement, not here.
- The capability's candidate mode (graph: "an accountable role must approve what the corporation commits to"): guarantees 1 and 2. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of *Exiting or replacing a critical vendor* (`mgmt:journey/supplier-exit`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Supplier risk and exit planning (`mgmt:capability/supplier-risk-and-exit-planning`) | precedes | Corporate continuity planning | Stage 1 before stage 2. Precondition 2 rests on its acceptance, and the row Enterprise risk and Procurement now carries the assessment; `requires` is still not claimed, because precondition 2 holds only in the supplier-exit journey and a plan is also prepared without a vendor exit |
| Corporate continuity planning | parallel_with | Enterprise risk register (`mgmt:capability/enterprise-risk-register`) | Both are used in stage 2, "Report to the enterprise risk register"; the Enterprise risk officer's risk scenarios feed the plan, and neither waits on the other in the journey |

## Links

- Capability entry: [`../capabilities/corporate-continuity-planning.md`](../capabilities/corporate-continuity-planning.md)
- Specification: [`../specifications/corporate-continuity-planning.feature`](../specifications/corporate-continuity-planning.feature)
- Rules: [`../policies/corporate-continuity-plan-sits-in-enterprise-risk.md`](../policies/corporate-continuity-plan-sits-in-enterprise-risk.md), [`../../../product-team/knowledge-catalog/policies/team-manages-its-own-key-person-dependency.md`](../../../product-team/knowledge-catalog/policies/team-manages-its-own-key-person-dependency.md), [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md)
- Decisions: Management domain map, Decisions from review: "Who owns business continuity?"; "Which Management subdomain declares and coordinates an emergency?"; "Who holds the company-wide view of key-person dependency?"
- Cross-domain contracts it relies on: [`capital-planning-to-enterprise-risk-financial-exposure`](capital-planning-to-enterprise-risk-financial-exposure.md) (financial exposure in)

## Open questions

1. Who approves the plan (entry, open question 1): the tool design names the Continuity and emergency coordinator as approver until it is set.
2. What the plan must hold and how often it is reviewed (entry, open question 2).
3. *Decided 11 December 2026 (fourth open register, mgmt4-056):* backup and recovery requirements (Standards, row 1, option A), emergency access (Workplace technology & support, row 2) and a Product Team's recovery results (SRE, row 3) each reach Enterprise risk on a row of its own (Inputs); the rows are drawn. *Decided 11 December 2026 (fifth open register):* rows 1 and 2 sit inside the Management Team and get no cross-domain contract; the capability contracts on each side cover them (mgmt5-033). Row 3 has its contract, `pt:catalog/contract/sre-to-enterprise-risk-recovery-results` (pt5-030). Supplier risk arrives on the row Enterprise risk and Procurement (Shared Operations 5 and 8).
4. Whether and how the approved plan reaches the other teams and Brand & corporate communications (entry, open questions 4 and 5).
5. What the continuity step adds to stage 2 of the supplier-exit journey: a revision of the plan for each vendor, or a check only (entry, open question 6).
6. *Decided 7 December 2026 (steward survey Risk & Compliance 7):* key-person facts and other continuity input name responsibilities only (guarantee 8). The refusal of an input that names a person has no error code yet (steward-survey knock-on notes).
7. *Decided (steward survey Risk & Compliance 5; second confirmation cycle, Q-083 and C-14, 10 December 2026):* a team's continuity input travels in its approved risk report over the row from its Project management to Enterprise risk, now drawn for all four teams, so `mgmt.undecided.continuity-input-link-not-agreed` is no longer raised for a team's continuity input. *Decided 11 December 2026 (fourth open register, mgmt4-056):* the three remaining inputs have rows (open question 3), so the code is no longer raised here; the rows are drawn, so it can be retired (mgmt3-046 a).
