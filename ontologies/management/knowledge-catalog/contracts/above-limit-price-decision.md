---
id: mgmt:catalog/contract/above-limit-price-decision
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/above-limit-price-decision
graph_nodes: [mgmt:capability/above-limit-price-decision]
sources:
  - mgmt:catalog/capability/above-limit-price-decision
  - mgmt:catalog/specification/above-limit-price-decision
  - mgmt:catalog/contract/delegated-limit-setting
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 5)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-022)
---

# Above-limit price decision: capability contract

Promises a team that a price, credit or refund above its team pricing limit is decided one case at a time, answered with an approval as a recorded exception or with reasons; and promises that deciding it never changes the limit. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A request for a price, credit or refund above the limit | The price, credit or refund and the reason; never customer identity beyond what the request needs | A Product Team (Sales & customer contracts; Product Team context map, row to Governance) | may be | always |
| The team pricing limit in force | The limit as Governance's record holds it | Governance (Delegated limit setting) | no | always |
| The decision of the accountable person | Approve or decline | Chief executive officer (candidate) | no | before an answer |

## Outputs

| Output | Kind of fact | To | Personal data |
| --- | --- | --- | --- |
| The answer to the request | Approved as a recorded exception, or declined with reasons | The team that asked | no |
| The recorded exception | The one price, credit or refund approved | Governance (record) | no |

## Preconditions

1. For a decision: the request is above the team pricing limit in force.
2. For an exception to be recorded: a person has approved it.

## Guarantees

1. An approved price is a recorded exception for that one price and the limit is unchanged ("An approved price is a recorded exception for that one price").
2. A service credit or refund above the limit is decided here, with no separate limit ("A service credit or refund above the limit comes here").
3. A declined request returns to the team with reasons and records no exception ("A declined request is returned with reasons").
4. A price within the limit is not decided here ("A price within the limit is not decided here").
5. The limit changes only through Delegated limit setting ("Changing the limit is a separate act").

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md) once added; all three are *new* (see the notes file).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A price within the limit is sent here | `mgmt.declined.price-within-team-limit` (*new*) | Nothing is recorded (guarantee 4) | The team decides it |
| The accountable person declines the request | `mgmt.declined.above-limit-price-not-approved` (*new*) | No exception is recorded (guarantee 3) | The team revises and may ask again |
| An exception is to be recorded and nobody has approved it | `mgmt.not-ready.above-limit-price-not-approved` (*new*) | Nothing is recorded (guarantee 1) | Takes the request to the accountable person |

## Rules enforced

- Management domain map, Decisions from review, Strategy & Governance 5.
- No external constraint is enforced.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Above-limit price decision | relates_to | Delegated limit setting (`mgmt:capability/delegated-limit-setting`) | The limit it works within; changed only there |
| Above-limit price decision | relates_to | Above-limit contract signature (`mgmt:capability/above-limit-contract-signature`) | The counterpart for a contract |

## Links

- Capability entry: [`../capabilities/above-limit-price-decision.md`](../capabilities/above-limit-price-decision.md)
- Specification: [`../specifications/above-limit-price-decision.feature`](../specifications/above-limit-price-decision.feature)

## Open questions

1. The accountable role.
2. The value of the limit (mgmt-101, policy content).
