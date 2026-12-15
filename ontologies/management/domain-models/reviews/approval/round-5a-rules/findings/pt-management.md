# pt-management: round 5a findings

## Stewards
| Rule id | Steward role |
| --- | --- |
| pt:catalog/invariant/consensus-not-voting | pt:role/consensus-facilitator |
| pt:catalog/policy/team-arranges-member-exchanges | pt:role/membership-coordinator |
| pt:catalog/policy/team-keeps-its-own-tmlu-records | pt:role/tmlu-steward |
| pt:catalog/policy/team-selects-its-own-members | pt:role/membership-coordinator |
| pt:catalog/policy/team-selects-members-from-the-technical-team | pt:role/membership-coordinator |

## Findings
| Rule id | Kind (1-6) | Source | Proposal |
| --- | --- | --- | --- |
| pt:catalog/invariant/consensus-not-voting | 1 | Product Team domain map, open question 2 (E-0 to E-3, K-01, K-03, K-04; `open-register-3/REVISIT.md`) | Statement point 3. Old: "When consensus cannot be reached, the matter stays undecided inside the team. Business Support can coach the team through it and advise it; an unresolved issue goes to the Management Team." New: "When consensus cannot be reached, the matter stays undecided inside the team. Business Support can coach the team, advise it and facilitate (a Coaching & Advice member outside the debate). If the team and facilitation both fail, the matter goes to the Management Team, whose decision binds the team only on a decision that belongs to the team; on a hiring decision it is input and the matter returns to the team. A reserved matter is referred, not escalated." Make the same change to the domain-map quote under "Where it comes from" (it quotes the old subdomain text). |
| pt:catalog/invariant/consensus-not-voting | 5 | Product Team domain map, open question 2 (P-34, P-35, R-12) | "What this entry does not say", last sentence. Old: "The escalation procedure and the criteria for persistent deadlock are still to define (domain map, open question 2)." New: "The escalation path is settled (domain map, open question 2): no persistent-deadlock test exists; the team and facilitation having both failed is enough (P-34)." |
| pt:catalog/invariant/consensus-not-voting | 2 | Body "Governs" vs `graph_nodes` | The "Governs" section lists `pt:capability/member-selection-and-hiring`, which `graph_nodes` does not. That capability is governed by `pt:catalog/policy/team-selects-its-own-members`, which cites this invariant. Remove the line from "Governs"; `graph_nodes` unchanged. |
| pt:catalog/policy/team-selects-members-from-the-technical-team | 5 | Product Team domain map, open questions 2 and 3 (pt4-037; P-48) | Under "Where it comes from", delete "the steward should confirm it" from the paragraph on point 3 and add: "Confirmed (fourth open register, pt4-037): selecting a Technical Team member is a hiring decision, made by consensus." In "What this entry does not say", old: "How a team selects a member from the Technical Team is not yet defined (Product Team domain map, open question 3)." New: "The procedure is answered as draft policy content (P-48): selection by consensus on the same job-related criteria as an outside hire, after the Technical Team's hand-over and readiness finding; an escalated selection returns to the team as input (K-03, K-04)." |
| pt:catalog/policy/team-keeps-its-own-tmlu-records | 4 | `graph_nodes` vs body | "Governs" lists only new-member-onboarding, but `graph_nodes` (correctly) also names `pt:capability/tmlu-record-keeping`. Add the line "- [`../capabilities/tmlu-record-keeping.md`](../capabilities/tmlu-record-keeping.md)" to "Governs". |
| pt:catalog/policy/team-selects-its-own-members | 4 | Product Team domain map, Membership & hiring (decided 4 December 2026) | Statement point 5. Old: "The delegation covers selection and hiring. Employment itself (the employment agreement, pay and benefits, and ending employment) is not delegated to the team." New: "The delegation covers selection and hiring. The team hands its selection over and the Management Team's Talent acquisition makes the offer. Employment itself (the offer, the employment agreement, pay and benefits, and ending employment) is not delegated to the team." |

Kinds and graph nodes: all five are correct as listed (invariant for consensus-not-voting; application policy for the four others).

No other findings: I consent to the rest.
