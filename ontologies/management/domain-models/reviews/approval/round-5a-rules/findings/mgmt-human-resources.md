# mgmt-human-resources: round 5a findings

## Stewards
| Rule id | Steward role |
| --- | --- |
| mgmt:catalog/invariant/only-management-ends-employment | mgmt:role/employment-and-separation-officer |
| mgmt:catalog/policy/advance-notice-of-a-collective-separation | mgmt:role/employment-and-separation-officer |
| mgmt:catalog/policy/benefit-plans-under-federal-law | mgmt:role/well-being-and-safety-coordinator |
| mgmt:catalog/policy/benefits-notices-to-a-new-employee | mgmt:role/payroll-and-benefits-administrator |
| mgmt:catalog/policy/bonus-and-the-regular-rate-of-pay | mgmt:role/payroll-and-benefits-administrator |
| mgmt:catalog/policy/employment-and-payroll-records-kept | mgmt:role/payroll-and-benefits-administrator |
| mgmt:catalog/policy/hire-approval-on-published-conditions | mgmt:role/people-and-pay-framework-steward |
| mgmt:catalog/policy/hiring-within-corporate-procedures | mgmt:role/people-and-pay-framework-steward |
| mgmt:catalog/policy/new-hire-reporting-to-the-state-directory | mgmt:role/payroll-and-benefits-administrator |
| mgmt:catalog/policy/payroll-tax-withholding-for-a-new-employee | mgmt:role/payroll-and-benefits-administrator |
| mgmt:catalog/policy/people-risk-reported-in-aggregate-only | mgmt:role/enterprise-risk-officer (the policy's owner is Enterprise risk, open register mgmt-080; needs agreement from `mgmt-risk-compliance`) |
| mgmt:catalog/policy/published-roles-and-base-pay | mgmt:role/people-and-pay-framework-steward |
| mgmt:catalog/policy/tax-withholding-on-a-bonus | mgmt:role/payroll-and-benefits-administrator |

## Findings
| Rule id | Kind (1-6) | Source | Proposal |
| --- | --- | --- | --- |
| only-management-ends-employment | 2 | Accepted capabilities `mgmt:capability/termination-decision` ("decision to terminate employment, reserved to the Management Team") and `mgmt:capability/termination-execution` | Add both to `graph_nodes`. Keep the other nodes. |
| published-roles-and-base-pay | 1 | `decisions-steward-survey.md`, Human Resources 11; Management domain map, Talent retention row | Point 5. Old: "Pay and reward decisions within the published rates, including the yearly adjustment, sit in Talent retention." New: "Pay and reward decisions within the published rates sit in Talent retention. The yearly adjustment changes the role and pay frameworks in Talent acquisition and is agreed by Management Team consensus once costed." |
| hire-approval-on-published-conditions | 5 | Management `decisions-steward-survey.md`, mgmt-094 | Order is settled: conditional offer first, then eligibility verification and background check, then approval, then agreement. Old: "That decision does not say where the offer falls in the order of checks, approval and agreement, so this policy does not either." New: "Its place in the order was settled later (mgmt-094): new-hire intake receives the selected person; the offer, conditional on the published conditions, is made and accepted; eligibility verification and the background check follow; then the approval, then the employment agreement." Remove open question "Where the offer falls in the order…". |
| hire-approval-on-published-conditions | 5 | mgmt-095 | Open question "What happens to the vacancy and the team's selection when a hire is declined." New: "When a hire is declined on a published condition, the conditional offer lapses, no agreement is prepared and the team's hiring journey returns to selection, then sourcing (mgmt-095). What happens to the vacancy itself is not recorded." |
| hire-approval-on-published-conditions | 5 | Management domain map, Decisions from review, approval round 4a; `mgmt:capability/new-hire-intake` owned_by `mgmt:role/people-and-pay-framework-steward` (accepted) | Remove open question "Which role gives the approval is a candidate only (the graph's accountable role for intake)." |
| new-hire-reporting-to-the-state-directory | 5 | `decisions-steward-survey.md`, Human Resources 7 (amended); Finance & Investor Relations 12 | Old: "No capability names new-hire reporting, and no context-map row connects … Where the report sits is not decided; …decides nothing." New: "State new-hire reporting sits in Payroll & benefits, and Compliance publishes the obligations (Human Resources 7). No capability names it yet, and no context-map row connects Payroll & benefits to a state agency." |
| new-hire-reporting-to-the-state-directory | 2 | Human Resources 7 | Remove `mgmt:capability/employee-record-keeping` from `graph_nodes` (it sits in Employment & separation; the report sits in Payroll & benefits). |
| payroll-tax-withholding-for-a-new-employee | 5 | Human Resources 7 (amended); Finance & Investor Relations 12; Human Resources 14 | Open question on points 7 and 8. New: "Registration for payroll taxes and the payroll returns sit in Payroll & benefits; every other tax registration sits in Statutory financial filing (Human Resources 7; Finance & Investor Relations 12). Payroll taxes are remitted on time even when a payment fails (Human Resources 14). Whether the Employer Identification Number counts as a payroll-tax registration is not recorded." |
| payroll-tax-withholding-for-a-new-employee | 5 | Human Resources 7 | Open question on `mgmt.undecided.withholding-facts-not-given`. New: "The federal default withholding when no certificate is given sits in Payroll & benefits (Human Resources 7); the contract still treats it as undecided and needs bringing into line." |
| employment-and-payroll-records-kept | 5 | Human Resources 9 | Last open question. New: "The employee record is in the HR/payroll system: Payroll & benefits owns its data and Employment & separation records employment facts (Human Resources 9). Which of the records in points 1 to 7 each keeps is not listed." |
| benefit-plans-under-federal-law | 5 | Human Resources 18 | Last open question. New: "Plans are offered only with a plan document and named fiduciaries (Human Resources 18); the benefits programme design contract does not yet state this as a precondition." |
| advance-notice-of-a-collective-separation | 5 | Human Resources 3 | Fifth open question: add "Advance notice is a precondition of a collective measure (Human Resources 3), so the contract's outcome changes; it has not been brought into line." Remove "whether the specification's outcome changes is for the steward." |
| people-risk-reported-in-aggregate-only | 2 | Its own Owner section (mgmt-080); Business Support Coaching & Advice 11 | Add `mgmt:capability/government-inquiry-response` and `bss:capability/anonymised-pattern-sharing` to `graph_nodes` (both bound by point 4 and the Owner section). Needs agreement from `mgmt-risk-compliance` and `bss-coaching-advice`. |

No other findings: I consent to the rest.
