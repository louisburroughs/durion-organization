---
id: mgmt:catalog/contract/certification-and-external-audits
status: accepted
steward: mgmt:role/standards-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/certification-and-external-audits
graph_nodes: [mgmt:capability/certification-and-external-audits]
sources:
  - mgmt:catalog/capability/certification-and-external-audits
  - mgmt:catalog/specification/certification-and-external-audits
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/policy/outside-audit-arranged-in-governance
  - mgmt:catalog/contract/control-testing
  - mgmt:catalog/contract/control-remediation-follow-up
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 3)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 9)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
---

# Certification and external audits: capability contract

Promises the Management Team, and every team whose work a certification covers, that nothing reaches a certification body unless the Standards steward has handed it over, that a certification stands as gained or kept only on the certification body's own outcome, and that a certification's requirements bind no team unless approved as a standard. It sets no control status and closes no finding. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The decision to seek a certification | That Durion seeks a given certification | The Management Team, on Standards' proposal (Risk & Compliance 9) | no | when a certification is first sought |
| The audit that falls due | That a surveillance or renewal audit of a certification Durion holds is due | Standards & certification bodies (external party, through an anti-corruption layer); Standards | no | when an audit of a held certification is due |
| The certification body engaged | Which outside body certifies Durion for the certification | Procurement, which chooses and buys it and holds the contract (Shared Operations 7) | no | always, before an audit is handed over |
| The audit evidence | What shows that the certification's requirements are met. From the workplace systems and asset register (Workplace technology administrator, same domain); technical input (Chief technology officer); records (Business Support's records production; Open: no context-map row); readiness results (Compliance's control testing; Open: no context-map row) | *Proposed:* Open as noted | *Proposed:* Open: whether evidence may show a person (entry, open question 8) | when an audit is handed over |
| The body's outcome | The certification gained, kept, or not, and the findings of the audit | Standards & certification bodies (external party, through an anti-corruption layer; context map, "Certifications, audits") | *Proposed:* Open, as for the evidence | when the body has audited |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The audit handed over, with the reviewed evidence | That an audit and its evidence went to the certification body | Standards & certification bodies (external party, through an anti-corruption layer) | *Proposed:* Open, as for the evidence |
| The certification status | Which certifications stand as gained or kept, on the body's outcome | Standards (held). *Proposed:* Open: who else receives it | no |
| The findings, for follow-up | What the certification body found to correct, and a refusal or a loss of a certification, as shortfalls | Compliance, for control remediation follow-up and a retest, on the context-map row "Certification findings, refusal or loss, as shortfalls" (Shared Operations 3; Risk & Compliance 9) | *Proposed:* Open, as for the evidence |

## Preconditions

1. Durion has decided to seek the certification, or holds it and an audit of it falls due (trigger of *Gaining and keeping a certification*; "An audit that falls due is handed to the certification body", first two Givens). The Management Team decides which to pursue, on Standards' proposal (Risk & Compliance 9).
2. For an audit to be handed over: a certification body is engaged for the certification (journey stage 2, before stage 4; same scenario). It is chosen and bought in Procurement, which holds its contract (Shared Operations 7); who signs is open.
3. *Proposed.* For evidence to be handed over: the Standards steward has reviewed it ("Evidence gathered with AI help is handed over only after the Standards steward has reviewed it"). Rests on the capability's candidate mode.
4. For an outcome to be recorded: the audit has been handed to that certification body ("A certification stands as gained or kept only on the certification body's outcome", first Given).

## Guarantees

1. *Proposed.* Nothing reaches a certification body unless the Standards steward has handed it over, and evidence gathered with AI help only after the Standards steward has reviewed it ("Evidence gathered with AI help is handed over only after the Standards steward has reviewed it"). Rests on the capability's candidate mode and provider.
2. *Proposed.* An audit handed over is recorded in Standards with the body it went to; the audit itself is the body's work ("An audit that falls due is handed to the certification body").
3. A certification stands as gained or kept only on the certification body's outcome, recorded with its findings as coming from the body ("A certification stands as gained or kept only on the certification body's outcome").
4. A certification's requirement binds no team unless it has been approved as a standard in Standards ("A certification's requirements bind no team until approved as a standard"; Management domain map, Standards row, "Only approved standards bind teams").
5. No control status is set and no finding is closed here: control status is approved in Compliance (control testing contract) and findings are corrected in control remediation follow-up (journey stage 5). From the entry; no scenario.
6. The audit's findings go to Compliance, and are not handled as shortfalls in Standards ("The audit's findings go to Compliance"; Shared Operations 3).
7. The certification body is engaged through Procurement, which holds its contract ("The certification body is bought in Procurement"; Shared Operations 7).
8. A refusal or a loss of a certification reaches Compliance as a shortfall that starts remediation and a retest, as the findings do ("A refusal or a loss of a certification goes to Compliance"; Risk & Compliance 9).
9. Standards deals with the certification body; Compliance is not the single point of contact with it, and the Management Team decides which certifications to pursue on Standards' proposal ("Standards deals with the certification body"; Risk & Compliance 9).

## Error behaviour

Codes marked (existing) are in the Management `contracts/errors.md`; the others are new in this run and reported in its notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An audit is to be handed over and no certification body is engaged for the certification | `mgmt.not-ready.certification-body-not-engaged` | Nothing is handed over (precondition 2) | Has the body engaged, then hands over |
| *Proposed.* Evidence is to be handed over and the Standards steward has not reviewed it | `mgmt.not-ready.audit-evidence-not-reviewed` | Nothing is handed over (guarantee 1) | Takes the evidence to the Standards steward |
| An outcome is to be recorded and no audit was handed to that body | `mgmt.not-ready.certification-audit-not-handed-over` | Nothing is recorded as the body's outcome (guarantee 3) | Checks which audit and which body are meant |
| *Proposed.* The status of a certification is asked for and none is recorded | `mgmt.not-found.certification-not-found` | Nothing is returned; the absence is not a finding that Durion holds no such certification elsewhere | Checks which certification is meant |
| A certification's requirement is to bind a team without being approved as a standard | `mgmt.not-permitted.certification-requirement-binds-no-team` | The requirement binds no team (guarantee 4) | Takes the requirement through the standards path (the Technical Team proposes, Standards approves) |
| *Proposed.* The certification body does not take the audit, is late, or gives no outcome | `mgmt.provider-unavailable.certification-body-not-delivering` | The certification keeps the status it had; nothing is recorded as the body's outcome | Asks the body again; what follows is open (entry, open question 9) |
| *Proposed.* The engagement may need a signature, and who signs is not recorded | `mgmt.undecided.purchase-contract-and-signature` (existing) | Open; the delegated signature limits are not defined | Stops and raises the open question (entry, open question 5) |
| *Proposed.* Records from Business Support, or readiness results from Compliance, are needed as evidence and no agreed link carries them | `mgmt.undecided.certification-evidence-link-not-agreed` | Nothing is asked for on an assumed link | Stops and raises the open question (entry, open question 6) |

## Rules enforced

- Management domain map, Standards row, "Only approved standards bind teams" (no catalog entry): guarantee 4 and the not-permitted error.
- `mgmt:catalog/policy/corporate-buying-sits-in-procurement`: point 1, with Shared Operations 7 (Procurement buys and holds the contract for what the corporation uses), in guarantee 7.
- `mgmt:catalog/policy/outside-audit-arranged-in-governance`: the outside audit of the books and controls is not this capability (entry, "Where it sits").
- External parties connect through an anti-corruption layer (Management context map, section 3; no catalog rule): the external-party rows of Inputs and Outputs.

## Related capabilities

Edges to other capabilities in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Certification and external audits | precedes | Control remediation follow-up (`mgmt:capability/control-remediation-follow-up`) | Order of the journey (stage 3, then stage 4); the findings go to Compliance on the context-map row from Standards (Shared Operations 3; Risk & Compliance 9). Kept `precedes`: no decision names a change of edge type |
| Security testing (`bss:capability/security-testing`) | precedes | Certification and external audits | Readiness testing (stage 3) comes before the external audit (stage 4) of `mgmt:journey/certification-and-external-audit` |

No edge runs to Standards exception and non-conformance handling: findings go to Compliance, not to Standards (Shared Operations 3).

Control testing and Outside auditor arrangement are in the same stage. Whether a certification audit runs beside them, in an order, or is part of the same testing is the recorded gap of stage 3, so no edge is reported.

## Links

- Capability entry: [`../capabilities/certification-and-external-audits.md`](../capabilities/certification-and-external-audits.md)
- Specification: [`../specifications/certification-and-external-audits.feature`](../specifications/certification-and-external-audits.feature)
- Rules: [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md), [`../policies/outside-audit-arranged-in-governance.md`](../policies/outside-audit-arranged-in-governance.md)
- Decisions: Management domain map, Standards row ("Only approved standards bind teams"); Decisions from review, "How is a capability's degree of automation recorded?".
- Cross-domain contracts it relies on: none (Compliance is in the same team; the findings cross on the Management context-map row from Standards to Compliance). The certification bodies are an external party, not a domain; no context-map row carries records from Business Support.

## Open questions

1. Decided (Risk & Compliance 9): the Management Team decides which certification to seek, on Standards' proposal. The codes `mgmt.undecided.certification-decision-owner` and `mgmt.undecided.certification-body-contact-point` are no longer used here.
2. Decided (Risk & Compliance 9): Standards deals with the certification body; Compliance is not the single point of contact.
3. Decided (Risk & Compliance 9): certification stays in its own journey in Standards, which deals with the certification body; control testing is Compliance's, and the outside audit of the books is arranged in Governance (`mgmt:catalog/policy/outside-audit-arranged-in-governance`). `mgmt.undecided.audit-and-control-testing-split-not-defined` is no longer used here (confirm-apply, point 16, 10 December 2026). Whether Compliance's control testing still needs the code for its own split with the outside audit is for `mgmt-risk-compliance`.
4. Decided (Risk & Compliance 9; Shared Operations 3): findings, a refusal or a loss reach Compliance as shortfalls on the context-map row from Standards to Compliance; `mgmt.undecided.audit-shortfall-link-not-agreed` is no longer used here (confirm-apply, point 16). Still open: how records reach Standards from Business Support (entry, open question 6). Needs agreement from `bss-data-management-security` (Records management & retention).
5. Who signs the engagement; the body is bought in Procurement (Shared Operations 7; entry, open question 5).
6. Whether the link with the certification bodies should have a contract of its own: the template allows an external party as one end of a cross-domain contract, and the standing brief covers hand-overs to another domain only.
7. What a certification standard requires of its audits, and which certifications Durion seeks: no source in the RAG.
