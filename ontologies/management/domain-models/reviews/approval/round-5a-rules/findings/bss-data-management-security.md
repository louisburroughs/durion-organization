# bss-data-management-security: round 5a findings

## Stewards
| Rule id | Steward role |
| --- | --- |
| bss:catalog/policy/access-follows-access-policy | bss:role/access-administrator |
| bss:catalog/policy/ai-agent-log-retention | bss:role/records-manager |
| bss:catalog/policy/data-catalog-leaves-product-ontologies-with-their-teams | bss:role/data-steward |
| bss:catalog/policy/data-classified-in-four-classes | bss:role/data-steward |
| bss:catalog/policy/data-sent-to-a-hosted-ai-provider | bss:role/security-risk-architect |
| bss:catalog/policy/emergency-access-not-held-in-identity-access-management | bss:role/access-administrator |
| bss:catalog/policy/one-exception-route-for-security-and-privacy-policies | bss:role/security-risk-architect |
| bss:catalog/policy/privacy-requirements-published-once-for-every-team | bss:role/privacy-officer |
| bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything | bss:role/records-manager |
| bss:catalog/policy/runtime-access-to-a-published-ontology | bss:role/security-risk-architect |
| bss:catalog/policy/security-incidents-coordinated-below-declared-emergency | bss:role/security-incident-responder |
| bss:catalog/policy/security-policies-published-once-for-every-team | bss:role/security-risk-architect |
| bss:catalog/policy/what-a-walk-shows-or-a-pattern-shares | bss:role/privacy-officer |
| bss:catalog/policy/who-may-request-a-legal-hold | bss:role/records-manager |

## Findings
| Rule id | Kind (1-6) | Source | Proposal |
| --- | --- | --- | --- |
| bss:catalog/policy/access-follows-access-policy | 5 | BSS domain map, Decisions from review, "Where does granting a new employee's access ... sit" (4 December 2026: split) | Proposal: remove open question 2. Identity & access management grants, reviews and revokes; Workplace technology & support creates the accounts, and joiner setup triggers access provisioning. |
| bss:catalog/policy/runtime-access-to-a-published-ontology | 5 | BSS domain map, Decisions from review, "How are data classified ... exception route?" (15 December 2026), point 2 | Proposal: remove open question 1. Where an exception touches an approved standard, Standards is told. |
| bss:catalog/policy/runtime-access-to-a-published-ontology | 5 | Same 4 December 2026 row as above | Proposal: remove open question 2 (where granting a new employee's access sits is settled). |
| bss:catalog/policy/security-policies-published-once-for-every-team | 5 | 15 December 2026 row, point 2 | Proposal: remove open question 1. Security policy & risk decides an exception to any security policy, using one exception record. Link [One exception route](one-exception-route-for-security-and-privacy-policies.md). |
| bss:catalog/policy/security-policies-published-once-for-every-team | 5 | `decisions-steward-survey.md`, Data Management & Security 10 | Proposal: remove open questions 2 and 4. A security policy binds on publication. Standards incorporates it into a technical standard only where one is needed. The Security risk architect role signs it off. |
| bss:catalog/policy/privacy-requirements-published-once-for-every-team | 5 | 15 December 2026 row, point 2 | Proposal: remove open question 1. Every privacy policy has the same one exception route in Security policy & risk. |
| bss:catalog/policy/data-classified-in-four-classes | 2 | Graph: `bss:capability/data-classification` ("Assigns each data asset a classification ...") | Proposal: add `bss:capability/data-classification` to `graph_nodes`. |
| bss:catalog/policy/one-exception-route-for-security-and-privacy-policies | 2 | Graph: `bss:capability/policy-non-conformance-handling` ("decides any exception on the one exception record") | Proposal: add `bss:capability/policy-non-conformance-handling` to `graph_nodes`. |
| bss:catalog/policy/what-a-walk-shows-or-a-pattern-shares | 2 | FINAL-SET.md bss-062 (the rule reaches Team & individual coaching from Privacy & data protection) | Proposal: add `bss:capability/privacy-requirements-publication` to `graph_nodes`. This is the capability that publishes the rule. The two coaching capabilities only apply it. |
| bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything | 4 | `who-may-request-a-legal-hold.md` exists | Old: "Who may request a legal hold (Business Support domain map, Decisions from review): ... Not yet a catalog entry." New: "[Who may request a legal hold](who-may-request-a-legal-hold.md) (Business Support Team, draft): Business Support's Legal domain, Disputes & claims and Compliance, each directly; Tax & statutory filings through Compliance." |
| bss:catalog/policy/ai-agent-log-retention | 4, 6 | OPC, "What you need to know about mandatory reporting of breaches of security safeguards" (Canada, federal: "The law requires you to keep breach records of all breaches of security safeguards for two years"), https://www.priv.gc.ca/en/privacy-topics/business-privacy/breaches-and-safeguards/privacy-breaches-at-your-business/gd_pb_201810/ | Rule 6. Old: "(Canada requires breach records to be kept 2 years; The Board, C3)". New: "(Canada, federal: under PIPEDA a record of every breach of security safeguards is kept 2 years ([OPC](https://www.priv.gc.ca/en/privacy-topics/business-privacy/breaches-and-safeguards/privacy-breaches-at-your-business/gd_pb_201810/)); The Board, C3)". In Jurisdiction, Old: "the 2-year floor in rule 6 is The Board's reading of Canada's rule on breach records (C3)". New: "the 2-year floor in rule 6 follows Canada's federal rule on breach records (PIPEDA; OPC page above; The Board, C3)". |
| bss:catalog/policy/security-incidents-coordinated-below-declared-emergency | 5 | Management domain map, Decisions from review, "Who declares and coordinates an emergency ..." and "Which Management subdomain declares and coordinates an emergency?" (both cited in footnotes 1 and 2) | Proposal: remove the sentence "Point 2 states a Management Team responsibility from its side: needs agreement from `mgmt-risk-compliance`." The Management Team's own decision rows already record point 2. |

No other findings: I consent to the rest.
