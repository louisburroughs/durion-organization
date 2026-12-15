---
id: mgmt:catalog/capability/certification-and-external-audits
status: accepted
steward: mgmt:role/standards-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/certification-and-external-audits]
sources:
  - 'ontologies/management/domain-models/domain-map.md (Shared Operations, Standards: "Only approved standards bind teams"; Decisions from review, "Does Standards belong with governance or shared services?"; "Does the Management Team get its legal advice in-house or from an outside expert service?" for the meaning of provider third-party; "How is a capability''s degree of automation recorded?")'
  - ontologies/management/domain-models/context-map.md (External parties, "Standards & certification bodies | Standards | Certifications, audits | Two-way"; External auditors rows; section 3, every external interface goes through an anti-corruption layer)
  - ontologies/management/domain-models/journey-map.md (Testing controls and closing shortfalls, stage 3; Gaining and keeping a certification, stages 1, 2 and 4)
  - ontologies/management/knowledge-graph/graph.yaml (capability, basis "proposal"; roles and journeys)
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/policy/outside-audit-arranged-in-governance
  - mgmt:catalog/contract/control-testing
  - mgmt:catalog/contract/control-remediation-follow-up
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 3)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 9)
---

# Certification and external audits

Works with standards and certification bodies on the certifications Durion seeks or holds, and on the audits that maintain them.

## Where it sits

Standards subdomain, Shared Operations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) No Decisions-from-review row places certification; the placement rests on the graph (`part_of` Standards, basis "proposal") and on the context map, which connects the external party "Standards & certification bodies" to Standards ("Certifications, audits", two-way). The certification bodies connect through an anti-corruption layer, as every external party does (context map, section 3).

What sits elsewhere, by the journeys that use it and recorded decisions:

- Control testing, including readiness against a certification standard: Compliance (`mgmt:capability/control-testing`; *Gaining and keeping a certification*, stage 3).
- The outside audit of Durion's books and controls, which reports to the board: Governance ([the outside audit is arranged in Governance](../policies/outside-audit-arranged-in-governance.md)).
- Correcting what an audit finds: certification findings go to Compliance (decisions-steward-survey.md, Shared Operations 3), for its control remediation follow-up; they are not handled as shortfalls in Standards exception and non-conformance handling.
- Finding and buying the certification body as a supplier: Procurement, which buys and holds the contract for anything the corporation uses (Shared Operations 7); the journey has it as vendor sourcing and selection and corporate purchasing (stage 2).
- Records produced for an audit: Business Support's records production (stage 4).

## Roles

- Accountable: Standards steward (`mgmt:role/standards-steward`).
- Contributing: Chief technology officer (`mgmt:role/chief-technology-officer`; technical input to the choice of certifications and to audit evidence); Workplace technology administrator (`mgmt:role/workplace-technology-administrator`; evidence from the workplace systems and asset register for audits).
- In the journeys: the Chief executive officer at the decision to seek a certification (stage 1, with the gap that who decides is not set); the Corporate buyer at the engagement (stage 2); the Records manager (Business Support Team) at the audit (stage 4).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: third-party (a certification body, which may be a person, AI or both). For a third-party capability the mode describes Durion's part in it (Management domain map, Decisions from review). Reason given in the graph: certification bodies and auditors bring independent expertise; a Durion role holder works closely with them, with AI gathering the evidence.

## Starts when

- Durion decides to seek a certification, or a surveillance or renewal audit falls due (trigger of *Gaining and keeping a certification*).
- In *Testing controls and closing shortfalls*, stage 3 "Testing by the outside auditor": where the testing is a certification audit. The split between the outside financial audit, certification audits and control testing is not spelled out (gap).

## Ends when

The certification body's outcome of the audit (the certification gained or kept, and its findings) is recorded in Standards as coming from the body. Closing the findings is not part of it: that is control remediation follow-up (*Gaining and keeping a certification*, stage 5).

## Exceptions

Settled by a recorded decision:

- A certification's requirements are applied to a team as binding. They are not, unless approved as a standard: "Only approved standards bind teams" (Management domain map, Standards row).
- The audit's findings go to Compliance (Shared Operations 3). So do a refusal and a loss of a certification: they reach Compliance as shortfalls that start remediation and a retest (Risk & Compliance 9).
- Certification stays in its own journey in Standards, which deals with the certification body; Compliance is not the single point of contact with it (Risk & Compliance 9).
- Which certifications Durion pursues is decided by the Management Team on Standards' proposal (Risk & Compliance 9).
- The certification body is bought, and its contract held, in Procurement (Shared Operations 7).

Following from the capability's candidate mode and provider (not a decision):

- Evidence gathered with AI help is handed to a certification body only once the Standards steward has reviewed it.
- The audit itself is the certification body's work; Durion does not grant or keep a certification itself.

Not settled; each is an open question:

- The body does not take the audit, is late, or does not give an outcome.

## Rules it depends on

- The Standards row of the Management domain map: "Only approved standards bind teams" (recorded there, with no catalog entry of its own).
- [Buying for the corporation sits in Procurement and is paid through Payables](../policies/corporate-buying-sits-in-procurement.md) (Management Team, draft): point 1, and its open question on outside expert services another domain uses.
- [The outside audit is arranged in Governance, and the auditor reports to the board](../policies/outside-audit-arranged-in-governance.md) (draft): what this capability is not.
- No rule says which certifications Durion holds, who decides to seek one, or what a certification standard requires. None can be linked.

## Used by

- `mgmt:journey/control-testing-cycle` (*Testing controls and closing shortfalls*), stage 3, "Testing by the outside auditor".
- `mgmt:journey/certification-and-external-audit` (*Gaining and keeping a certification*), stage 1 "Decision to seek the certification", stage 2 "Engagement of the certification body" and stage 4 "External audit".

## Specification

[`../specifications/certification-and-external-audits.feature`](../specifications/certification-and-external-audits.feature)

## Contract

[`../contracts/certification-and-external-audits.md`](../contracts/certification-and-external-audits.md) (draft). No cross-domain contract was written: the certification bodies are an external party, no context-map row carries records from Business Support, and no cross-domain contract is written yet for the findings row to Compliance.

## Open questions

1. **Who decides which certifications Durion pursues.** Decided (Risk & Compliance 9): the Management Team, on Standards' proposal. The journey also uses Strategic theme setting at that stage; no context-map row links Strategy to Standards.
2. **Single point of contact.** Decided (Risk & Compliance 9): Standards deals with the certification body; Compliance receives the findings, a refusal or a loss as shortfalls.
3. How a certification audit, the outside financial audit (Governance) and control testing (Compliance) divide one cycle (gap, *Testing controls and closing shortfalls*, stage 3). The context map connects external auditors to Governance, Compliance and Accounting & financial reporting, and certification bodies to Standards.
4. **Findings to Compliance.** Decided (Shared Operations 3): certification findings go to Compliance. The row is drawn (Standards to Compliance, "Certification findings, refusal or loss, as shortfalls"); no cross-domain contract realizes it yet.
5. **The certification body.** Decided (Shared Operations 7): chosen and bought, with its contract held, in Procurement. Still open: who signs the engagement (delegated signature limits not defined).
6. How Business Support's records production supplies records for an audit (journey stage 4): no context-map row runs from Business Support to Standards for it.
7. Which certifications Durion seeks or holds, and what each certification standard requires of its audits (surveillance and renewal), are not recorded; no certification standard is in the RAG.
8. Whether a finding may name a person (for example a member whose access was sampled): not recorded, and nor is where such a finding would be held.
9. **A certification not granted or lost.** Decided (Risk & Compliance 9): it reaches Compliance as a shortfall that starts remediation and a retest. What else follows is not recorded.
