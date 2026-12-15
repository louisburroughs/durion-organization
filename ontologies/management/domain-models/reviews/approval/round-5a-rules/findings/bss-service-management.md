# bss-service-management: round 5a findings

## Stewards

| Rule id | Steward role |
| --- | --- |
| bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog | bss:role/service-catalog-owner |
| bss:catalog/policy/usage-is-not-a-basis-for-charging | bss:role/service-demand-analyst |

## Findings

| Rule id | Kind (1-6) | Source | Proposal |
| --- | --- | --- | --- |
| bss:catalog/policy/usage-is-not-a-basis-for-charging | 2 | The rule's own Scope section says it governs the subdomain's other capabilities. Accepted node `bss:capability/service-usage-recording` (Business Support graph): "as a record of use and never as a basis for charging". | Proposal: add `bss:capability/service-usage-recording` and `bss:capability/team-usage-reporting` to `graph_nodes`. |
| bss:catalog/policy/usage-is-not-a-basis-for-charging | 4 | Every candidate capability now has a catalog entry (`CLAUDE.md`, Known gaps), including `bss:catalog/capability/service-usage-recording` and `bss:catalog/capability/team-usage-reporting` (graph `sources`). | Proposal, Scope section. Old: "Written here for the capability Demand and capacity planning. The same statement governs the subdomain's other capabilities (Service usage recording, Team usage reporting), which have no catalog entry yet." New: "It governs every capability in Service usage & demand reporting: Service usage recording, Team usage reporting, and Demand and capacity planning." |
| bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog | 5 | Product Team `decisions-steward-survey.md`, Finance 11: "Each limit has one check against the value published in the service catalog, which other capabilities call". The Product Team domain map, open question on limits, repeats this. | Proposal, Open question 3. Old: "Which of the two a team relies on is not recorded." New: "A team checks each limit against the value published in the service catalog (Product Team steward survey, Finance 11). Still open: whether the Management row's spending limit (the team's own spending limit, Management steward survey P-02) is also published in the service catalog." Keep the rest of open question 3. |

No other findings: I consent to the rest.
