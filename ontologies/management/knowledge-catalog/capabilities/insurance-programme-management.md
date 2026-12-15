---
id: mgmt:catalog/capability/insurance-programme-management
status: accepted
steward: mgmt:role/enterprise-risk-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/insurance-programme-management]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 3)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 14)
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Enterprise risk; Responsibilities confirmed in review, Insurance; Decisions from review, how insurers' requirements reach the published conditions of employment)
  - "ontologies/management/domain-models/context-map.md (section 3, External parties: Insurers and Enterprise risk; section 1, Enterprise risk to Talent acquisition)"
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/lawsuit-defence, stage 4; mgmt:journey/insurance-claim; mgmt:journey/insurance-programme-renewal)
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - mgmt:catalog/contract/lawsuit-and-claim-intake
---

# Insurance programme management

Arranges and maintains the corporation's insurance coverage with insurers, including claims and insurers' risk surveys.

## Where it sits

Enterprise risk subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Insurance is confirmed in Enterprise risk (Management domain map, "Responsibilities confirmed in review"). Insurers are an external party that connects to Enterprise risk through an anti-corruption layer ("Coverage, claims, risk surveys", two-way). The defence and the settlement of a claim are directed in Disputes & claims while the insurance claim runs alongside (graph edge).

## Roles

- Accountable: Enterprise risk officer (`mgmt:role/enterprise-risk-officer`).
- Contributing: Disputes and claims coordinator (`mgmt:role/disputes-and-claims-coordinator`), "coordination of insurance claims alongside the defence of a claim".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: third-party. Reason given in the graph: a broker brings market and coverage expertise; a Durion role holder must work with it on coverage choices, claims and surveys. For a third-party capability the mode describes Durion's part (Management domain map, Decisions from review, "How is a capability's degree of automation recorded?").

## Starts when

In `mgmt:journey/lawsuit-defence`, stage 4: a claim against the corporation has been recorded in Disputes & claims and Enterprise risk has been told of it. Elsewhere in the graph: cover is due for placing or renewal, an insurer asks for a risk survey, or another loss is made known (`mgmt:journey/insurance-programme-renewal`, `mgmt:journey/insurance-claim`).

## Ends when

In this journey: the insurer has been notified of the claim and the notification is recorded; the insurance claim then runs alongside the defence until what the insurance covers is known (`mgmt:journey/insurance-claim`, stages 2 to 4).

## Exceptions

Settled by the sources:

- The insurance claim is handled in Enterprise risk; the defence and the settlement stay directed in Disputes & claims (graph edges; [policy](../policies/disputes-and-claims-handled-in-disputes-claims.md), point 1).
- A Durion role holder works with the broker on each notification and claim; the expertise is outside (graph, mode and provider; candidate).
- Insurers connect to Enterprise risk, which passes the conditions that insurers and the risk position require to Talent acquisition (Management domain map, Decisions from review; `mgmt:catalog/contract/enterprise-risk-to-talent-acquisition-conditions-required`). Insurers' conditions are passed from here (`hand-over-condition-required`) and the risk position's from Risk assessment and treatment (second confirmation cycle, Q-031 and C-06 item 4, 10 December 2026).

Not settled; each is an open question:

- How much control the insurer takes over a defence (gap in `mgmt:journey/insurance-claim`, stage 3).
- Who may bind insurance cover for the corporation (gap in `mgmt:journey/insurance-programme-renewal`, stage 4).
- When an insurer must be notified, and what follows a late notification: it depends on the policy and on law that is not in the RAG.
- Whether a claim is covered at all, and what happens when it is not.
- The broker is named in the graph's reason and is not an external party on the context map.

## Rules it depends on

- [Disputes and claims of the corporation are handled in Disputes & claims](../policies/disputes-and-claims-handled-in-disputes-claims.md) (Management Team, draft): the defence is not directed from here.
- [The list of who may bind the company is kept in Governance](../policies/signing-authority-kept-in-governance.md) (Management Team, draft): it bears on who binds cover; who does is not recorded.
- [Buying for the corporation sits in Procurement and is paid through Payables](../policies/corporate-buying-sits-in-procurement.md) (Management Team, draft): its open question asks whether an insurer or broker is always bought through Procurement.
- [People risk is reported in aggregate only](../policies/people-risk-reported-in-aggregate-only.md) (Management Team, draft).
- "Insurance: Enterprise risk" (Management domain map, Responsibilities confirmed in review). Recorded; no catalog entry states it on its own.
- No external constraint is linked. What insurance the corporation must carry, and what the law says about notifying an insurer (Delaware and US federal law, and the law of each US state involved; in Canada, federal and provincial law) is not in the RAG, and no law is stated here.

## Used by

- `mgmt:journey/lawsuit-defence`, stage 4, "Notification of insurers and recording of the exposure".
- Also, in the graph, not taken through phase 5 for this capability: `mgmt:journey/insurance-programme-renewal` (stages 1, 3 and 4), `mgmt:journey/insurance-claim` (2 and 3), `mgmt:journey/risk-treatment` (5), `mgmt:journey/cross-team-emergency` (5), `mgmt:journey/customer-dispute-claim` (3), `mgmt:journey/suspected-financial-fraud` (5), and journeys on a workplace injury, a new risk and the loss of an asset.

## Specification

[`../specifications/insurance-programme-management.feature`](../specifications/insurance-programme-management.feature)

## Contract

[`../contracts/insurance-programme-management.md`](../contracts/insurance-programme-management.md) (draft)

## Open questions

1. *Decided in principle 7 December 2026 (steward survey Risk & Compliance 14):* where a claim is insured, counsel and settlement follow the policy's consent terms, checked here. What those terms say depends on policy wording, which is not recorded.
2. Who may bind insurance cover for the corporation; the delegated signature limits are not defined.
3. When an insurer must be notified of a claim and what a notification must hold. Nothing is recorded; no time limit is stated here.
4. What happens when a claim is not covered, or the insurer declines or reserves its position.
5. Whether a broker is an external party on the context map, how it is engaged (Procurement) and paid, and whether notifications go through the broker or to the insurer.
6. What about the claim reaches the insurer when the other party is a person, and under which privacy rule. Needs a privacy requirement from `bss-data-management-security`.
7. *Decided 7 December 2026 (steward survey Risk & Compliance 3):* this is the single insurer-facing capability in Enterprise risk. It takes notice of any loss that may be insured, from any incident or team (first-party losses and losses below emergency level included), not only from a declared emergency or a claim. The notice from other teams crosses the rows "Notice of a loss that may be insured".
8. *Decided 7 December 2026 (steward survey Risk & Compliance 3):* insurers' conditions reach Talent acquisition from here (closes this part of Management domain map, open question 9). *Decided 10 December 2026 (second confirmation cycle, Q-031 and C-06 item 4):* the command `hand-over-condition-required` passes each insurer's condition with its source (`mgmt.not-ready.condition-source-missing` when the source is missing); the conditions the risk position requires are passed by Risk assessment and treatment itself, from `record-agreed-treatment`, on the same event.
9. Workers' compensation is state-specific and no capability names it (gap in a workplace-injury journey; `mgmt.undecided.workers-compensation-claim`).
10. Outside evidence is missing; see the notes of this run (`evidence_needed`). No law is stated here.
