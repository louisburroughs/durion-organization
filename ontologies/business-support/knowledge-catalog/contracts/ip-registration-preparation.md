---
id: bss:catalog/contract/ip-registration-preparation
status: accepted
steward: bss:role/ip-recorder
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/ip-registration-preparation
graph_nodes: [bss:capability/ip-registration-preparation]
sources: [bss:catalog/capability/ip-registration-preparation, bss:catalog/specification/ip-registration-preparation, bss:catalog/policy/legal-advice-from-third-party-expert-service, mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team, bss:catalog/contract/ip-recording, mgmt:catalog/contract/ip-ownership-and-assignment-approval, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/context-map.md, ontologies/management/domain-models/journey-map.md, "ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 13)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 16)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Conflict 11)", "ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)"]
---

# IP registration preparation: capability contract

Promises the Management Team that a registration of Durion's intellectual property is put forward for its approval only as prepared by the third-party expert service and approved by the IP recorder, and is filed with the offices only after the Management Team has approved it; and promises that preparing a registration assigns nothing and decides no ownership. It sits in Intellectual property support. It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* The proposal to register | Which recorded IP asset is to be registered, as what kind of right (patent, trademark or similar), and where | Open: in `bss:journey/ip-registration` the IP recorder or the Brand and communications steward (Management Team); no context-map row carries a proposal from another domain (entry, open question 8). Which IP is registered and where is not decided (entry, open question 2) | no | always |
| The IP record entry for the asset | The asset and its origin | Intellectual property support (`bss:capability/ip-recording`), where Durion's one IP record is kept for Product portfolio management (Legal 16) | Open: yes if the origin names a person (`bss:catalog/contract/ip-recording`) | always |
| The outside service's prepared application | The application as prepared, in the service's own terms | External party: the third-party expert service | Open (entry, open question 9) | always |
| The Management Team's decision on the application | Approved, or declined with the decline recorded; approval ends at "approved" | Product portfolio management, which approves registrations on Legal's advice (Strategy & Governance 13; Conflict 11), on the two-way row "IP assignments and registrations for approval, and the decision back" (Business Support and Management context maps), as Governance's event `mgmt:event/ip-ownership-and-assignment-approval/ip-registration-decided` (third open register, bss3-037); one IP record, no second approval | no | before filing |
| The executed assignment | That any assignment needed to make the asset Durion's has been executed (approved, then signed by a listed signatory) | Product portfolio management and Governance (Management Team; Strategy & Governance 13) | Open: yes where an assignor is a person | before filing, where an assignment is needed |
| The offices' outcome | Granted or refused, and any objection or request on the way | External party: Patent & trademark offices (context map, section 3) | Open | after filing |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The instruction to the outside service | What is to be registered, as what and where, as needed for the preparation | External party: the third-party expert service | Open (entry, open question 9) |
| The prepared IP registration application | An application prepared for Management Team approval | Product portfolio management (Management Team), on the row "IP assignments and registrations for approval, and the decision back" (Strategy & Governance 13; Conflict 11) | Open |
| The filing | The approved application as filed | External party: Patent & trademark offices (context map, section 3, "registrations", two-way). Open: whether the outside service files (entry, open question 5) | Open |
| The registration outcome | Granted or refused | IP recording, Intellectual property support (`bss:journey/ip-registration`, stage 6). Same subdomain; Legal shares one model | no |

## Preconditions

1. A recorded IP asset has been proposed for registration (entry, "Starts when"; scenario "A prepared application is put forward for Management Team approval"). The asset is in the IP record because `bss:capability/ip-recording` recorded it (`bss:journey/ip-registration`, trigger).
2. The third-party expert service can be instructed (`bss:catalog/policy/legal-advice-from-third-party-expert-service`). Open: which capability puts the service in place (entry, open question 4).
3. Before the application is put forward: the IP recorder has checked and approved it (scenario "Nothing is put forward before the IP recorder has approved it").
4. Before filing: the Management Team has approved the application, in Product portfolio management (scenario "Nothing is filed without Management Team approval"; Business Support domain map; Strategy & Governance 13), reached on the row "IP assignments and registrations for approval, and the decision back" (Conflict 11).
5. Before filing, where an assignment is needed to make the asset Durion's: the assignment has been executed (Strategy & Governance 13; scenario "A filing waits for an executed assignment").

## Guarantees

1. A prepared IP registration application is put forward for Management Team approval only once the IP recorder has approved what the third-party expert service prepared (scenarios "A prepared application is put forward for Management Team approval" and "Nothing is put forward before the IP recorder has approved it").
2. Nothing is filed with the offices without the Management Team's approval (scenario "Nothing is filed without Management Team approval").
3. The offices' outcome, granted or refused, is passed to IP recording (scenario "The offices' outcome is passed on to be recorded, granted or refused").
4. Preparing a registration assigns nothing and decides no ownership; ownership is held in Product portfolio management (scenario "Preparing a registration assigns nothing and decides no ownership"; Management policy, points 1, 3 and 4).
5. A licence of Durion's intellectual property to others is never prepared here (entry, Exceptions; Management policy, point 5; no scenario).
6. It promises nothing about whether a registration will be granted or about any requirement of law: that judgement is the outside service's, and no source is in the RAG (entry, Evidence; no scenario).
7. Nothing is filed while an assignment the asset needs has not been executed (Strategy & Governance 13; scenario "A filing waits for an executed assignment").
8. A decline by Product portfolio management is recorded, and the application is not filed (Strategy & Governance 13; no scenario of its own).

## Error behaviour

Codes marked *new* are proposed in this run and are not in `errors.md` yet.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The asset, the kind of right or where it is to be registered is not stated | `bss.not-ready.ip-to-register-not-stated` (*new*) | Nothing is handed to the outside service. *Proposed shape:* no scenario covers it | States them, then asks again |
| The asset proposed is not in the IP record | `bss.not-found.ip-asset-not-in-record` | Nothing is prepared (precondition 1) | Gives notice of the asset so it can be recorded |
| *Proposed.* Whether an asset is to be registered, or where, has to be chosen and no rule says who chooses | `bss.undecided.ip-registration-scope` (*new*) | Nothing is prepared on an assumption | Stops and raises the open question (entry, open question 2) |
| *Proposed.* The outside service does not deliver | `bss.provider-unavailable.legal-expert-service-not-delivered` | Nothing is put forward or filed, and nothing is prepared in its place. Open: what happens next | Open (policy, open question 3) |
| *Proposed.* The IP recorder does not accept the prepared application | `bss.declined.ip-registration-application-not-accepted` (*new*) | It is not put forward. Open: what happens next | The IP recorder has it prepared again or goes back to the service |
| The prepared application is asked for and the IP recorder has approved none | `bss.not-ready.ip-registration-application-not-approved` (*new*) | Nothing has been put forward (guarantee 1) | Waits; asks the IP recorder |
| A filing is asked for and the Management Team has not approved the application | `bss.not-ready.ip-registration-not-approved-by-management` (*new*) | Nothing is filed (guarantee 2) | Takes the application to approval |
| The asset is not yet Durion's and the assignment it needs has not been executed | *Proposed:* Code needed: see the survey knock-on notes for `bss-legal`, Pass 2 (proposed *not-ready* class; replaces `bss.undecided.ip-registration-before-assignment`) | Nothing is filed (guarantee 7) | Has the assignment prepared, approved and signed, then asks again |
| *Proposed.* The offices object to or ask for changes to the application | `bss.undecided.ip-registration-office-action-handling` (*new*) | Open | Stops and raises the open question (entry, open question 6) |
| *Proposed.* Office fees are to be paid and no agreed message carries them to Payables | `bss.undecided.ip-registration-fee-payment-route` (*new*) | Open | Stops and raises the open question (entry, open question 7) |
| *Proposed.* The instruction or the application would identify a person | `bss.undecided.personal-data-to-legal-expert-service` | Nothing that identifies a person goes out on an assumption | Stops and raises the open question with Privacy & data protection (entry, open question 9) |
| This capability is asked to assign intellectual property | `mgmt.not-permitted.ip-assignment-outside-management-team` | Nothing is assigned (guarantee 4) | Takes the need to `bss:capability/ip-assignment-preparation` |
| A licence of Durion's IP to others is asked for | `mgmt.not-permitted.ip-licensing-out-of-scope` | Nothing is prepared (guarantee 5) | None here: out of scope for now |

## Rules enforced

- `bss:catalog/policy/legal-advice-from-third-party-expert-service`: precondition 2, guarantees 1 and 6, and the provider-unavailable error.
- `mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`: precondition 4, guarantees 2, 4 and 5, and the two `mgmt.not-permitted` errors. The policy's own open question (whether registrations need the same approval) is this contract's open question 1.
- No external constraint is enforced: the law on registrations (US federal and the states involved; Canada) is not in the RAG.

## Related capabilities

Only edges to capabilities of `mgmt:journey/ip-assignment-approval`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/ip-registration-preparation` | requires | `bss:capability/ip-recording` | Precondition 1: the asset proposed is in the IP record only because IP recording recorded it (`bss:journey/ip-registration`, trigger "A recorded asset is proposed for registration"). Stage 1 before stage 4 |
| `mgmt:capability/ip-ownership-and-assignment-approval` | precedes | `bss:capability/ip-registration-preparation` | Stage 2 before stage 4. Order in the journey |
| `bss:capability/ip-registration-preparation` | requires | `mgmt:capability/ip-ownership-and-assignment-approval` | Steward survey Strategy & Governance 13: registrations are approved in Product portfolio management and a filing waits for an executed assignment |
| `mgmt:capability/above-limit-contract-signature` | precedes | `bss:capability/ip-registration-preparation` | Stage 3 before stage 4. Order only: no source says an assignment is signed in that capability |

No edge is reported to `bss:capability/ip-assignment-preparation` (stage 1) beyond the order the journey gives, nor to `mgmt:capability/signing-authority-register` (stage 3): no source ties either to this capability's preconditions.

## Links

- Capability entry: [`../capabilities/ip-registration-preparation.md`](../capabilities/ip-registration-preparation.md)
- Specification: [`../specifications/ip-registration-preparation.feature`](../specifications/ip-registration-preparation.feature)
- Rules: [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md); [`../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md`](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md)
- Decisions: Business Support domain map, Intellectual property support row and Decisions from review, "Is legal advice given in-house or by an outside expert service?"; Management domain map, Decisions from review, "Who approves IP assignments and owns Durion's intellectual property?"
- Cross-domain contracts it relies on: [`intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval.md`](intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval.md), widened to registrations and the decision back, keeping its id (second confirmation cycle, 10 December 2026, Q-107); the prepared application crosses as `bss:event/ip-registration-preparation/prepared-ip-registration-for-approval` and the decision comes back as `mgmt:event/ip-ownership-and-assignment-approval/ip-registration-decided` (bss3-037). The Patent & trademark offices and the outside service are external parties with no contract.

## Open questions

1. *Closed by Strategy & Governance 13 and Conflict 11 (second open register, confirmation 16, 10 December 2026):* registrations are approved in Product portfolio management, on Legal's advice, with a decline recorded; the application goes and the decision comes back on the two-way row "IP assignments and registrations for approval, and the decision back" (both context maps). `mgmt.undecided.ip-registration-approval` is no longer raised here. The row's cross-domain contract now covers registrations (Q-107; Links). Governance consumes the application in `approve-ip-registration` and `decline-ip-registration`, and the decision comes back as `mgmt:event/ip-ownership-and-assignment-approval/ip-registration-decided`, consumed by `hand-over-ip-registration-filing` (third open register, bss3-037).
2. Which IP Durion registers, where, and who chooses (entry, open question 2).
3. *Closed by Strategy & Governance 13:* a filing waits for an executed assignment (guarantee 7).
4. Who files, and how prosecution and office fees are handled (entry, open questions 5 to 7).
5. Personal data in an instruction or application (entry, open question 9).
6. What follows a decline, by the IP recorder or by the Management Team.
