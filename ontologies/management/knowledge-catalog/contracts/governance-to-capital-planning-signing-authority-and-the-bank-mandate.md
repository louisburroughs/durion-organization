---
id: mgmt:catalog/contract/governance-to-capital-planning-signing-authority-and-the-bank-mandate
status: accepted
steward: mgmt:role/corporate-secretary
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/governance
  to: mgmt:subdomain/capital-planning
  carries: "Signing authority and the bank mandate"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/governance
  - mgmt:subdomain/capital-planning
  - mgmt:capability/signing-authority-register
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Governance to Capital planning; section 2, Strategy & Governance to Finance & Investor Relations)
  - ontologies/management/domain-models/domain-map.md (Governance; Decisions from review, who keeps the corporation's own records and the list of who may bind it)
  - mgmt:catalog/policy/signing-authority-kept-in-governance
  - mgmt:catalog/capability/signing-authority-register
  - mgmt:catalog/specification/signing-authority-register
  - mgmt:catalog/contract/signing-authority-register
  - mgmt:catalog/contract/credit-facility-management
  - mgmt:catalog/contract/cash-flow-and-treasury-management
  - ontologies/management/knowledge-graph/graph.yaml (capabilities and roles)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1, Strategy & Governance 8)
---

# Signing authority and the bank mandate: cross-domain contract

The signing authority and the bank mandate recorded in Governance are made known to Capital planning, so that the bank controls are operated in Capital planning under that authority and under no other. It promises nothing about how the bank controls are run.

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Governance | Capital planning | Signing authority and the bank mandate | Capital planning operates the bank controls under the authority Governance records |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team. Section 2 gives the pattern between the two domains as customer–supplier with an anti-corruption layer in Finance; that row is worded for the investment case, and whether it describes this link too is open (open question 4).

## Owner

Governance subdomain, Strategy & Governance domain, Management Team. It owns the meaning of the signing authority and the bank mandate. Capital planning (Finance & Investor Relations domain) is its customer. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/signing-authority-register` (graph edge to Capital planning, "operation of the bank controls under that authority"). Receiving capabilities: `mgmt:capability/treasury-controls-administration` (graph edge to Governance, "the list of who may sign for the company and the bank mandate the controls operate under") and `mgmt:capability/credit-facility-management` (its contract's precondition 1). The event `signing-authority-changed` is consumed by `mgmt:operation/treasury-controls-administration/propose-control-change`, not by `capital-allocation` (Q-050, second confirmation cycle).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Signing authority | Who may sign for or bind the company in what Capital planning does (bank accounts, payment release, credit facilities). Open: its content | yes (it names people; held in Governance) | When it is in the list (signing authority register contract, precondition 4) |
| The bank mandate | The authority recorded for the corporation's dealings with its banks. Open: what it holds | yes (it names people; held in Governance) | As above |
| That the authority has changed | That an entry was added, changed or removed | yes | When the change is in the list (signing authority register contract, guarantee 5) |
| The answer to a check | Whether a person may sign for a kind of matter (yes / no) | yes (it is about a person) | On request |

A proposed change is never exposed as the authority (signing authority register contract, guarantee 6).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing is recorded as needed from Capital planning on this link | Open (open question 2) | no | Open |

## Permitted interactions

Kind of interface: an agreed message between two domains of one team, and a check on request.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Governance | Make the signing authority and the bank mandate, and each change to them, known to Capital planning | Operate a bank control (policy, point 2) |
| Governance | | Pass a proposed change as the authority |
| Capital planning | Operate the bank controls under the authority received; check whether a person may sign | Keep a list of its own of who may bind the company, or change the authority (policy, points 1 and 2) |
| Capital planning | | Record a credit facility as in place on a signature the list does not support (credit facility management contract, guarantee 3) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Signing authority | Management | For which kinds of matter and up to what amount is not recorded |
| Bank mandate | Management | What it holds is defined in no source (open question 1) |
| Bank controls | Management | Domain map wording for what Capital planning operates; not defined further |
| Credit facility | Management | Counts as in place only when signed under the authority Governance records |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* The authority is asked for and nothing records who may sign for that kind of matter | `mgmt.undecided.signing-authority-not-defined` | Stops and raises the open question with Governance; no bank control is operated on an assumed authority |
| A bank control is asked of Governance | `mgmt.not-permitted.bank-control-outside-capital-planning` | Takes it to Capital planning |
| A change of authority has not been approved when Capital planning is to act on it | `mgmt.not-ready.signing-authority-change-not-approved` | Waits for the change to be in the list; acts on the authority as recorded meanwhile. A removal when a person with authority leaves takes effect at once, on the signal, without waiting for an approval (Strategy & Governance 8) |

## Links

- Capability contracts on each side: Governance: [`signing-authority-register`](signing-authority-register.md). Capital planning: [`credit-facility-management`](credit-facility-management.md), [`cash-flow-and-treasury-management`](cash-flow-and-treasury-management.md), [`treasury-controls-administration`](treasury-controls-administration.md).
- Specifications: [`../specifications/signing-authority-register.feature`](../specifications/signing-authority-register.feature)
- Rules: [`../policies/signing-authority-kept-in-governance.md`](../policies/signing-authority-kept-in-governance.md)
- Decisions: Management domain map, Decisions from review, "Who keeps the corporation's own records and the list of who may bind it (directors and officers, minutes and resolutions, registered agent and official mail, signatories and the bank mandate)?"

## Open questions

1. What "the bank mandate" holds, and how it differs from the list of who may sign: the maps name both and define neither.
2. Whether Governance needs anything back from Capital planning (for example that the bank has put a change into effect, so that "revoked authority can no longer be used" can be known in Governance). Nothing records it.
3. Who tells the bank of a change. The banks connect to Capital planning as an external party; the row does not say that Governance deals with a bank.
4. Whether the anti-corruption layer in Finance applies to this link: section 2 describes the pattern through the investment case only.
5. *Settled* (Strategy & Governance 8): a removal when a person with authority leaves takes effect at once, on the signal. The signal still has no context-map row (signing authority register entry, open question 5).
6. Runs, a payroll's approved funding included, are released in Treasury controls administration and Payables pays from them (Finance & Investor Relations 4; Human Resources 14; R-13, K-10). Whether Payables reads the authority from Capital planning or checks it with Governance is not recorded.
