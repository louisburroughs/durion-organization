---
id: tech:catalog/contract/advancement-transfer-pathways-to-talent-acquisition-agreed-advancement-criteria
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/advancement-transfer-pathways
  to: mgmt:subdomain/talent-acquisition
  carries: "agreed advancement criteria; requests about the role and pay framework"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [tech:subdomain/advancement-transfer-pathways, mgmt:subdomain/talent-acquisition]
sources:
  - ontologies/technical/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - tech:catalog/capability/advancement-and-transfer-reporting
  - tech:catalog/contract/advancement-and-transfer-reporting
  - tech:catalog/contract/advancement-criteria-definition
  - mgmt:catalog/contract/role-and-pay-frameworks
  - mgmt:catalog/policy/published-roles-and-base-pay
  - "ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 2)"
  - "ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 5)"
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-059)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-063)
  - ontologies/management/domain-models/reviews/open-register-2/register-technical.md (tech2-056)
---

# Advancement & transfer pathways to Talent acquisition, agreed advancement criteria: cross-domain contract

Promises Talent acquisition (Management Team) that the advancement criteria the Technical Team has agreed, and any request about the role and pay framework that those criteria gave rise to, reach it in the approved advancement and transfer report, naming no member; and leaves the role and pay framework, and every decision about it, to the Management Team.

## Context-map link realized

- *Proposed* row, not yet in either map (open register 2, tech2-056, work for `context-map-cartographer`): Technical Team context map, section 4, Management Team: "Advancement & transfer pathways | agreed advancement criteria; requests about the role and pay framework | Out to the team"; Management Team context map, Other Durion teams: "Technical Team | Talent acquisition | Agreed advancement criteria; requests about the role and pay framework | Into the Management Team".
- It is the second destination of the approved report that the condition of open register tech-063 adds (also sent to Talent acquisition's role and pay frameworks). The first destination keeps its own row and contract: [`advancement-transfer-pathways-to-talent-retention-advancement-transfer-outcomes.md`](advancement-transfer-pathways-to-talent-retention-advancement-transfer-outcomes.md).

## Owner

Advancement & transfer pathways (Technical Team, Talent Development) owns the meaning of the criteria as agreed and of the request as made. Talent acquisition (Management Team, Human Resources) is its customer and owns what follows: the published role and pay framework and any change to it. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/advancement-and-transfer-reporting` (operation `approve-outcome-report`, event `tech:event/advancement-and-transfer-reporting/advancement-criteria-reported`). Receiving capability: `mgmt:capability/role-and-pay-frameworks` (its contract's inputs "The Technical Team's advancement and transfer report" and "A request for a role the published framework lacks, from the Technical Team").

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Agreed advancement criteria | The advancement and transfer criteria and paths the Technical Team has agreed and published; names no member (tech-063) | no | With an approved report, once criteria are agreed (reporting contract, guarantee 11) |
| A request about the role and pay framework | That the Technical Team asks the Management Team to change the published framework because its criteria do not match it, or that a role is missing from it (tech-059) | no | In the next approved report after the mismatch (reporting contract, guarantee 12) |

Nothing else crosses on this link: no named advancement or transfer outcome (those go to Talent retention), and no assessment, development plan, readiness finding or course record (Talent Development 5).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The published role and pay framework | The framework as published, read by Advancement criteria definition before criteria are published (Talent Development 2) | no | Before criteria are published; it travels on the existing reading of the framework, not on this link |

## Permitted interactions

Kind of interface: an **agreed message** from the Technical Team to the Management Team. It is not an approval gate in either direction: the criteria do not wait for Talent acquisition's agreement once they match the published framework, and a request obliges the Management Team to consider it, not to grant it.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Advancement & transfer pathways | Send agreed criteria and requests about the framework in an approved report | Name a member; send an assessment, plan, readiness finding or course record; publish criteria that do not match the published framework; decide or propose a pay rate |
| Talent acquisition (Management Team) | Read the criteria to keep the framework consistent with them; take a request into the Management Team's decision on the framework | Decide or reopen an advancement or a transfer; require the Technical Team to change agreed criteria that match the published framework |
| Either side | | Treat the criteria or a request as a pay decision: pay stays the published rate for the published role (`mgmt:catalog/policy/published-roles-and-base-pay`) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Published criteria (advancement and transfer) | Technical Team | |
| Published role | Management | |
| Role and pay frameworks | Management | |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Criteria or a request are expected and no approved report has been given | `tech.not-ready.outcome-report-not-approved` | Waits for, or asks for, the report |
| Criteria do not match the published role and pay framework | `tech.declined.advancement-criteria-do-not-match-role-and-pay-framework` | Nothing is published; the request, if made, comes in the next report and the Management Team decides (tech-059) |
| The Technical Team is asked through this link to name a member, to decide pay, or to send records of development | `tech.declined.outside-advancement-and-transfer-reporting` | Pay is decided in the Management Team; named outcomes go to Talent retention only |

## Links

- Capability contracts on each side: [`advancement-and-transfer-reporting.md`](advancement-and-transfer-reporting.md), [`advancement-criteria-definition.md`](advancement-criteria-definition.md); Management Team: [`role-and-pay-frameworks`](../../../management/knowledge-catalog/contracts/role-and-pay-frameworks.md).
- Rules: [`published-roles-and-base-pay`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md)
- Decisions: open register tech-059 and tech-063 (`ontologies/management/domain-models/reviews/open-register/FINAL-SET.md`); Technical steward survey, Talent Development 2 and 5.

## Open questions

1. The context-map row is not drawn yet in either map; the wording above is proposed for `context-map-cartographer` (pattern customer-supplier, the Management Team as customer, to confirm). Needs agreement from `mgmt-human-resources`.
2. The Management side may name the consumed event differently; the two sides' ids are to be aligned (the main session).
3. When reporting happens is open (reporting contract, open question 5).
