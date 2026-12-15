---
id: mgmt:catalog/capability/outbound-disclosure-compliance-check
status: accepted
steward: mgmt:role/compliance-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/outbound-disclosure-compliance-check]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 12)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 14)
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Compliance; Governance)
  - ontologies/management/domain-models/context-map.md (section 2, Risk & Compliance to all domains; Finance & Investor Relations to investors and regulators; section 3, External parties)
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/capital-raise, stage 3; mgmt:journey/outbound-disclosure-check)
  - ontologies/management/knowledge-graph/graph.yaml (capability, role and journeys)
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - mgmt:catalog/capability/disclosure-policy
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 10)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-051)
---

# Outbound disclosure compliance check

Checks material leaving the company against legal and regulatory obligations, as the compliance half of the disclosure gate shared with Governance.

## Where it sits

Compliance subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The other half of the gate, the check against the disclosure policy, sits in Governance ([Disclosure policy](disclosure-policy.md)). The material itself stays where it is written: in `mgmt:journey/capital-raise`, the pitch and its materials stay in New investor relations.

## Roles

- Accountable: Compliance officer (`mgmt:role/compliance-officer`).
- Contributing: none recorded in the graph.
- In `mgmt:journey/capital-raise`, stage 3, the Investor relations officer prepares the pitch and materials that are brought to the gate; the journey also names the Brand and communications steward.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can check material against published obligations; releasing it outside the company carries accountability, so a role holder approves each result.

## Starts when

A domain or team has prepared material for an outside audience that passes the disclosure gate, and brings it to the gate (`mgmt:journey/outbound-disclosure-check`, trigger). In `mgmt:journey/capital-raise`, stage 3: the pitch and its materials are prepared for prospective investors.

## Ends when

The material is cleared, changed or stopped against obligations, together with Governance's disclosure-policy check (`mgmt:journey/outbound-disclosure-check`, outcome). In `mgmt:journey/capital-raise`: the pitch and materials are cleared for release.

## Exceptions

Settled by the sources:

- Material that does not meet an obligation is not cleared: it is returned for change, or stopped (`mgmt:journey/outbound-disclosure-check`, outcome and stage 4).
- A result is Compliance's half of the gate only. Material has passed the gate only when both halves are passed ([policy](../policies/disclosure-gate-for-what-leaves-the-company.md), point 2).
- A result the AI has prepared is not a result until a role holder has approved it (graph, mode; candidate).
- Every outward raise document passes the check: offering filings (New investor relations) and periodic disclosures (Existing investor relations) are submitted only after outside counsel prepares them and the check clears them (steward survey Finance & Investor Relations 14).
- The gate's one decision is given in Disclosure policy (Governance), with this check's outcome as an input, and Governance tells the one who brought the material (steward survey Strategy & Governance 10; confirmations of 10 December 2026, point 16).

Not settled; each is an open question:

- No obligation is published for the subject and place of the material.
- Which material must come to the gate at all.
- What tells material returned for change from material that is stopped.
- The material is changed after it was cleared.
- Material has left the company without passing the gate.
- Material that cannot wait (the capability is also used in the emergency journeys).

## Rules it depends on

- [What leaves the company passes the disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft). That entry asks for this domain's agreement to its point 2; see Open questions.
- [Obligations are published once, for every domain](../policies/obligations-published-once-for-every-domain.md) (Management Team, draft): the check reads the published version of the obligations register and keeps no list of its own.
- No external constraint is linked. Which laws bind what Durion may or must say to prospective investors (US federal securities law, the securities law of each US state involved, and in Canada the provincial securities laws) is not in the RAG, and no law is stated here.

## Used by

- `mgmt:journey/capital-raise`, stage 3, "Preparation of the pitch and materials cleared for release".
- `mgmt:journey/capital-raise`, stage 6 (offering filings): at stage 6 the check covers what is filed and anything changed since the stage 3 check (fourth open register, mgmt4-051, option A; the `uses` edge is for the steward to add).
- Also, in the graph, not taken through phase 5 for this capability: `mgmt:journey/outbound-disclosure-check` (stages 3 and 4), `mgmt:journey/investor-reporting-cycle` (4), `mgmt:journey/regulatory-filing` (3), `mgmt:journey/government-inquiry-response` (5), `mgmt:journey/cross-team-emergency` (4), `mgmt:journey/corporate-communication-release` (2), `mgmt:journey/emergency-communications` (3); and Business Support's `bss:journey/personal-data-breach-notification` (4).

## Specification

[`../specifications/outbound-disclosure-compliance-check.feature`](../specifications/outbound-disclosure-compliance-check.feature)

## Contract

[`../contracts/outbound-disclosure-compliance-check.md`](../contracts/outbound-disclosure-compliance-check.md) (draft)

## Open questions

1. *Settled (steward survey Strategy & Governance 10; confirmations of 10 December 2026, point 16):* one gate in Disclosure policy (Governance) gives one decision, with this check's outcome as an input, and Governance tells the one who brought the material. The specification has no scenario for the combined decision; that is `mgmt:capability/disclosure-policy`'s.
2. Which material must pass the gate (journey gap, stage 1). In the capital raise: whether a spoken pitch, the answers given in due diligence, the term sheet and the offering filing each come to the gate, or only the written pitch materials. *Decided for a sale (steward survey Risk & Compliance 12, 7 December 2026):* the check is a step of stage 7 of a product's sale or spin-off, and the step that relies on it waits for it.
3. What the check does when no obligation is published for the subject and place: the register holds nothing on securities and offering rules yet, and the US states (and Canadian provinces) where prospective investors are located are not listed.
4. What tells "changed" from "stopped", and whether stopped material may be brought again.
5. Whether a clearance holds when the material is changed afterwards, or for a later use of the same material with another audience.
6. Whether the check needs outside counsel for some material (the context map has "External legal counsel and Compliance, Regulatory advice"; the graph gives the provider as in-house).
7. Whether the material may hold personal data, and what the check does with it. Nothing is recorded; Human Resources sends Risk & Compliance aggregates only (context map, section 2).
8. Only New and Existing investor relations have a row carrying material to the check and the result back; and no row links Governance and Compliance for the shared gate. The only footing is the design text of sections 2 and 3.
9. The graph's `basis` for this capability is `proposal`, not `map`: the capability itself is a candidate that no domain-map row names beyond the shared gate.
10. Outside evidence is missing; see the notes of this run (`evidence_needed`). No law is stated here.
