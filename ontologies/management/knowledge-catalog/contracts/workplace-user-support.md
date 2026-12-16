---
id: mgmt:catalog/contract/workplace-user-support
status: accepted
steward: mgmt:role/workplace-support-agent
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/workplace-user-support
graph_nodes: [mgmt:capability/workplace-user-support]
sources:
  - mgmt:catalog/capability/workplace-user-support
  - mgmt:catalog/specification/workplace-user-support
  - mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
  - mgmt:catalog/contract/company-software-administration
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 15)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-082)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 15)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 3)
---

# Workplace user support: capability contract

Promises a person who uses the corporation's devices, software and services, here a new employee on the first day, that a reported fault or a request for help is taken up and resolved or fulfilled within Business Support's security and access policies, and that the person is asked to confirm. Support grants no access and handles no security incident. It covers first-day support (`mgmt:journey/workplace-joiner-equipping`, stage 6).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The support request | That a person reports a fault, or asks for help or a change, with a workplace device, company software or a service, and what it concerns | The person who uses the workplace technology (here the new employee); the person holds no role in this capability | yes; held in Workplace technology & support. *Proposed:* Open: what is kept and for how long (entry, open question 6) | always |
| The security and access policies | Published policies | Security policy & risk and Identity & access management (Business Support Team), on the row "Security and access policies" | no | always |
| The limits set for AI | Which requests may be resolved without a person | The capability's approved offering (Shared Operations 15): the support offering approved in Workplace service management (`mgmt:capability/workplace-service-management`, same subdomain). *Proposed:* Open: what limits it states (entry, open question 1) | no | always |
| The person's confirmation | That the person agrees the problem is resolved or the request fulfilled | The person who made the request | yes | before the request is closed. *Proposed:* Open: what happens without it |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The resolution | That the problem is resolved or the request fulfilled, and how | The person who made the request; kept in Workplace technology & support | yes |
| *Proposed.* The request passed on for administrative access | A request that cannot be resolved without administrative access | Workplace technology administrator (Workplace technology & support; Company software administration) | yes |
| The request for access | That a person needs access the accounts do not have | Identity & access management (Business Support Team). *Proposed:* Open: no context-map row carries a request from support | yes |
| The suspected security incident | That a security incident is suspected from a support request | Security operations & incident response (Business Support Team; Security incident response). *Proposed:* Open: no context-map row (whether the row "Agreed security events from corporate systems, for Security operations & incident response" covers it is open) | yes |
| *Proposed.* The outcomes for review | What was resolved without a person, for review afterwards | Workplace support agent. Open: how often (entry, open question 8) | yes |

## Preconditions

1. A person has made a support request about the corporation's workplace technology ("A new employee's problem on the first day is resolved"; trigger of *Resolving a workplace support request*).
2. Business Support's security and access policies for workplace technology are published (`mgmt:catalog/policy/workplace-technology-within-security-and-access-policies`; same scenario). Open: their content is not in the repository.
3. The limits within which AI resolves a request are set in the approved support offering ("A person takes a request that is outside the limits set for AI"; Shared Operations 15). *Proposed:* Open: the offering does not yet state them.

## Guarantees

1. A support request is taken up, and it ends with the problem resolved or the request fulfilled and the person asked to confirm ("A new employee's problem on the first day is resolved").
2. Whatever is done to resolve it stays within Business Support's security and access policies (same scenario).
3. *Proposed.* A request that cannot be resolved without administrative access is passed to the Workplace technology administrator and stays open until it is resolved ("A request that needs administrative access goes to the Workplace technology administrator").
4. *Proposed.* A request that cannot be resolved within the limits set for AI is taken by a person holding the Workplace support agent role ("A person takes a request that is outside the limits set for AI").
5. *Proposed.* The outcomes of requests resolved without a person are reviewed afterwards (same scenario; graph mode reason, a candidate).
6. Support grants no access: a request for access goes to Identity & access management ("Support grants no access").
7. Support does not investigate or contain a suspected security incident: the matter is handed to Business Support's Security incident response ("A suspected security incident is not handled in support").
8. When AI works on a request with no person present, a person confirms each effect that cannot be undone or that reaches outside the corporation (for example wiping a device or ordering a replacement) before it takes effect; anything else the AI does stays within the limits of the approved support offering (Shared Operations 15; "An effect that cannot be undone waits for a person"). "Outside the corporation" means an effect Durion starts on its own authority; a charge the paying customer starts and confirms, within the approved offering, is not one (conflict 15). No separate cap is required on a first fee within the approved offering, which the approved offering bounds; an optional cap, if the owner of billing sets one, is a value in `mgmt:capability/billing-service-configuration`, where a person confirms any charge above it, and this capability owns none (open point 3). Needs agreement from `mgmt-finance-investor-relations` and `bss-coaching-advice`. The confirmation is shown as the capability's AI-led and human-approved secondary mode, by the operation `approve-irreversible-or-outward-effect` before the effect; an AI-autonomous capability still allows only review after effect for reversible, inward effects (mgmt-082, 9 December 2026).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A resolution, a hand-over or a check is asked for a support request that does not exist | `mgmt.not-found.support-request-not-found` | Nothing is changed | Checks what was asked; has the person make the request |
| An AI resolution would have an effect that cannot be undone or that reaches outside, and no person has confirmed it | `mgmt.not-ready.person-confirmation-needed` | Nothing takes effect (guarantee 8) | Puts the effect to the Workplace support agent |
| *Proposed.* The limits set for AI are needed and the approved support offering does not state them | `mgmt.undecided.support-limits-not-set` | Open; a person takes the request meanwhile (guarantee 4) | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The request cannot be resolved without administrative access | `mgmt.not-ready.administrative-access-needed` | The request is passed to the Workplace technology administrator and stays open (guarantee 3) | Waits for the Workplace technology administrator |
| The person asks support to grant, change or remove access | `mgmt.not-permitted.access-granted-in-identity-access-management` | No access is changed (guarantee 6) | Asks Identity & access management (Business Support Team). *Proposed:* Open: how the request reaches it from support |
| *Proposed.* A security incident is suspected and how it is handed to Business Support is needed | `mgmt.undecided.suspected-security-incident-handover` | Support does nothing to investigate or contain it (guarantee 7) | Stops and raises the open question; brings the matter to Business Support's Security incident responder |
| *Proposed.* The security and access policies are not published | `mgmt.undecided.security-and-access-policies-not-defined` (existing) | Open | Stops and raises the open question |
| *Proposed.* The person does not confirm that the problem is resolved | `mgmt.undecided.support-request-not-confirmed` | Open: whether the request closes | Stops and raises the open question (entry, open question 7) |
| *Proposed.* The person withdraws the request | `mgmt.withdrawn.support-request-withdrawn` | Nothing further is done on it | Nothing; a new request may be made |

## Rules enforced

- `mgmt:catalog/policy/workplace-technology-within-security-and-access-policies`: precondition 2 and guarantee 2.
- The split of accounts and access (Management domain map, Decisions from review, 4 December 2026; no catalog rule): guarantee 6.
- Business Support handles its security incidents (Management domain map, Decisions from review, "Who declares and coordinates an emergency..."; no catalog rule): guarantee 7.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Workplace user support (`mgmt:capability/workplace-user-support`) | triggers | Company software administration (`mgmt:capability/company-software-administration`) | Guarantee 3: a request that needs administrative access is passed to the Workplace technology administrator (graph: "resolution of requests that need administrative access"; the Workplace support agent contributes "first-line help with accounts and access problems" to Company software administration; *Resolving a workplace support request*, stage 2). Only for such requests |
| Workplace asset register (`mgmt:capability/workplace-asset-register`) | precedes | Workplace user support | Order of the journey only: the device and software are recorded at stage 5, first-day support is stage 6 |

Security awareness guidance (`bss:capability/security-awareness-guidance`) is in the same stage; no source relates the two, so no edge is reported (entry, open question 5).

## Links

- Capability entry: [`../capabilities/workplace-user-support.md`](../capabilities/workplace-user-support.md)
- Specification: [`../specifications/workplace-user-support.feature`](../specifications/workplace-user-support.feature)
- Rules: [`../policies/workplace-technology-within-security-and-access-policies.md`](../policies/workplace-technology-within-security-and-access-policies.md)
- Decisions: Management domain map, Decisions from review, "Who runs workplace technology and buys for the corporation?"; "Where does granting a new employee's access to company systems sit" (4 December 2026: split); "Who declares and coordinates an emergency that crosses teams or cannot wait for consensus, and makes the binding decisions?".
- Cross-domain contracts it relies on: none. The request for access (to Identity & access management) and the suspected security incident (to Security operations & incident response) cross a team boundary with no context-map row, so no cross-domain contract was written. The security and access policies come from Business Support on the row "Security and access policies".

## Open questions

1. The limits within which AI resolves a request, and who sets them (entry, open question 1). Precondition 3 cannot hold until they are set.
2. What first-day support adds to an ordinary support request (entry, open question 2).
3. The hand-overs to Business Support (access, suspected security incident) have no context-map row (entry, open question 4).
4. What is kept about a support request and for how long (entry, open question 6).
5. Whether a request closes when the person does not confirm (entry, open question 7).
6. Who reviews outcomes afterwards and how often (entry, open question 8).
