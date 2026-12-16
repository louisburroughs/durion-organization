---
id: bss:catalog/contract/security-risk-assessment
status: accepted
steward: bss:role/security-risk-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/security-risk-assessment
graph_nodes: [bss:capability/security-risk-assessment]
sources: [bss:catalog/capability/security-risk-assessment, bss:catalog/specification/security-risk-assessment, bss:catalog/policy/procurement-advice-is-advisory, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/product-team/domain-models/journey-map.md, "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 11)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 12)"]
---

# Security risk assessment: capability contract

Promises whoever owns a matter an assessment of its security risk (the risks identified, their ratings and the recommended treatment) that the Security risk architect has approved, and promises Enterprise risk the rated security risk. It sits in Security policy & risk. It assesses and recommends; it chooses no provider, approves or refuses no purchase or contract, and sets no policy.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The matter to assess | Which data, system, product, change or outside service provider is to be assessed, and why | Security policy & risk for a scheduled assessment; otherwise whoever asks. Open: no context-map row carries a request from a Product Team (open question 1) | no | always |
| The description of an outside service | What the provider would do and which of Durion's data, systems or product it would touch | The team that will contract the provider (Team purchasing coordinator, Product Team). Open: no context-map row carries it (open question 1) | Open: assumed no (entry, open question 6) | when a provider is assessed |
| Incident and threat evidence | What incidents and threats bear on the rating | Security operations & incident response, through the Security incident responder (graph; same domain, shared model) | no | when it exists |
| *Proposed.* The published security policies and vendor security requirements | What the matter is measured against | Security policy & risk (same subdomain). None is in the repository | no | when they bear on the matter |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The approved assessment | The risks identified, their ratings and the recommended treatment | Whoever owns the matter assessed; in the outside-service journey, the team that will contract the provider. Open: no context-map row (open question 1) | no |
| The rated security risk | The security risk, as rated, for the enterprise risk register | Enterprise risk, Management Team (context map, "security risk") | no |
| *Proposed.* The record of the approval | That the Security risk architect approved the ratings and the recommended treatment before they were passed on | Security policy & risk | no |
| Recommended contract terms | The treatment a vendor's assessment recommends, as terms the team may adopt in the contract | Contract drafting (Legal, Contract support) (Data Management & Security 12). Open: no context-map row yet | no |

## Preconditions

1. There is a matter to assess: a scheduled assessment has fallen due, or a change, incident, new threat or a team's request calls for one (entry, Starts when). A team's request is an input fact, never something this capability approves.
2. For an outside service provider: the team has described the service and what the provider would touch (scenario "The security risk of an outside service provider is assessed for the team that will contract it").
3. *Proposed.* A rating scale exists to rate by. Open: none is defined (entry, open question 4), so this cannot hold today. *Proposed shape:* no scenario covers its absence.

## Guarantees

1. An approved assessment names the risks identified, their ratings and the recommended treatment, and is passed to whoever owns the matter assessed (scenario "An assessment is passed on once the Security risk architect has approved it").
2. *Proposed.* No rating and no recommended treatment is passed on, to a team or to Enterprise risk, until the Security risk architect has approved it (scenario "An assessment that is not approved is relied on by nobody").
3. The rated security risk of an approved assessment is passed to Enterprise risk (scenario "An assessment is passed on once the Security risk architect has approved it"). *Proposed:* Open: whether every risk is passed or only some (entry, open question 7).
4. An assessment chooses no provider and approves or refuses no purchase or contract (scenario "The security risk of an outside service provider is assessed for the team that will contract it"; `bss:catalog/policy/procurement-advice-is-advisory`).
5. An assessment sets and changes no security policy and no vendor security requirement (entry, Exceptions).
6. For a vendor, the approved assessment reaches the team before it chooses, and its results reach contract drafting as recommended terms; the team decides which it adopts ("A vendor's assessment comes before the team's choice and reaches contract drafting as recommended terms"; Data Management & Security 12).
7. A risk left untreated is accepted only by the owning team, in writing, time-limited and within the risk appetite, and recorded in Security policy & risk ("A risk left untreated is accepted only by the owning team, within the appetite"; Data Management & Security 11).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An assessment of a provider is asked for and the service and what the provider would touch have not been described | `bss.not-ready.matter-to-assess-not-described` | Nothing is rated on a guess (precondition 2) | Describes the matter, then asks again |
| *Proposed.* An assessment is to be relied on and the Security risk architect has not approved it | `bss.not-ready.security-risk-assessment-not-approved` | Nothing from it is passed on (guarantee 2) | Waits for the approval |
| *Proposed.* The Security risk architect declines a proposed assessment | `bss.declined.security-risk-assessment-not-accepted` | Nothing from it is passed on. Open: what happens beyond a new assessment | Has the matter assessed again |
| *Proposed.* An approved assessment is asked for and none is recorded for the matter | `bss.not-found.no-security-risk-assessment-recorded` | No rating is stated that has not been approved | Asks for an assessment |
| *Proposed.* A risk is to be rated and no rating scale is defined | `bss.undecided.security-risk-rating-scale` | Open | Stops and raises the open question (entry, open question 4) |
| *Proposed.* A risk is to be accepted untreated and the risk appetite is not set | `mgmt.undecided.risk-appetite-not-set` (Management Team; replaces `bss.undecided.security-risk-treatment-and-acceptance`, settled by Data Management & Security 11) | The assessment stands as approved; nothing is chosen or refused (guarantee 4) | Raises the open question with Enterprise risk; who accepts is decided (entry, open question 3) |
| An acceptance is above the risk appetite, not in writing or not time-limited | `bss.declined.security-risk-acceptance-outside-appetite` (also Vulnerability tracking) | Nothing is recorded as accepted (guarantee 7) | The team treats the risk, or makes a valid acceptance |
| *Proposed.* It is asked whether a given provider must be assessed, and the data classification does not settle it | `bss.undecided.security-risk-assessment-required-before-contract` | Open; where an assessment is made, it comes before the choice (guarantee 6) | Stops and raises the open question (entry, open question 2) |
| *Proposed.* A request, a description or an approved assessment is to pass to or from a team or subdomain that no context-map row links to Security policy & risk for it | `bss.undecided.security-risk-assessment-handover-message` | Open | Stops and raises the open question (open question 1) |

## Rules enforced

- `bss:catalog/policy/procurement-advice-is-advisory`: guarantee 4.
- Graph mode reason ("a role approves ratings and recommended treatment"; candidate): guarantee 2 and the two approval errors. Not a catalog rule.

## Related capabilities

Only edges to capabilities of `pt:journey/outside-service-contracting`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `mgmt:capability/shared-vendor-contract-ownership` | precedes | `bss:capability/security-risk-assessment` | Stage 1 (check for an existing corporate contract) before stage 2 |
| `bss:capability/security-risk-assessment` | parallel_with | `bss:capability/vendor-security-requirements` | Both at stage 2; no source orders them (entry, open question 5) |
| `bss:capability/security-risk-assessment` | parallel_with | `bss:capability/vendor-selection-guidance` | Both at stage 2; no source orders them |
| `bss:capability/security-risk-assessment` | precedes | `pt:capability/outside-service-contracting` | Stage 2 before stage 3: the check comes before the team's choice (Data Management & Security 12) |
| `bss:capability/security-risk-assessment` | precedes | `bss:capability/contract-drafting` | Its results reach contract drafting as recommended terms the team adopts (Data Management & Security 12); not `requires`, since the team decides what it adopts |

## Links

- Capability entry: [`../capabilities/security-risk-assessment.md`](../capabilities/security-risk-assessment.md)
- Specification: [`../specifications/security-risk-assessment.feature`](../specifications/security-risk-assessment.feature)
- Rules: [`../policies/procurement-advice-is-advisory.md`](../policies/procurement-advice-is-advisory.md)
- Decisions: Business Support decisions from the steward survey, Data Management & Security 11 and 12 (7 December 2026). Business Support domain map, Scope decisions, "Data management & security"; Decisions from review, "Who buys, and who advises?".
- Cross-domain contracts it relies on: [`security-policy-risk-to-enterprise-risk-security-risk.md`](security-policy-risk-to-enterprise-risk-security-risk.md), written with this contract for the row "security risk". No contract exists towards a Product Team, the Technical Team or Procurement Advisory for an assessment, because no context-map row carries one there.

## Open questions

1. No context-map row carries a request for an assessment, a description of the matter or the approved result between Security policy & risk and a Product Team, the Technical Team or Procurement Advisory (entry, open question 1). No cross-domain contract was written for those.
2. Whether every provider is assessed, or only those the data classification calls for; that the check comes before the choice is decided (Data Management & Security 12; entry, open question 2).
3. Whether a rating stops a purchase or a signature, and the risk appetite; who accepts a risk left untreated is decided (Data Management & Security 11; entry, open question 3), so `bss.undecided.security-risk-treatment-and-acceptance` is retired (10 December 2026, The Board's point 16) and `mgmt.undecided.risk-appetite-not-set` is raised until the appetite is set.
4. The rating scale is not defined, so precondition 3 cannot hold today (entry, open question 4).
5. How this assessment and the vendor assessment under Vendor security requirements relate (entry, open question 5).
6. Whether the description of a provider holds personal data (entry, open question 6).
7. Outside law and standards: whether any law (United States federal and the states involved, which are not listed; then Canada, federal and provincial), industry standard or customer commitment obliges Durion to assess security risk or the risk a provider brings. The RAG holds nothing on it.
