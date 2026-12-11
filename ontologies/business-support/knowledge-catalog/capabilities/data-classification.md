---
id: bss:catalog/capability/data-classification
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/data-classification]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Data Management & Security, Data governance & stewardship)
  - ontologies/business-support/domain-models/context-map.md (section 2, Data Management & Security shared kernel "Data asset, classification, control, identity"; Data Management & Security to other domains and to Product Teams)
  - ontologies/business-support/domain-models/journey-map.md (Checking a vendor against security and privacy requirements, stage 2)
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/policy/procurement-advice-is-advisory
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/capability/vendor-security-requirements
  - bss:catalog/capability/data-protection-impact-checks
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 12)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 18)
---

# Data classification

Assigns each data asset a classification that decides which privacy, retention and security controls apply to it (graph description, candidate).

This entry is written for one journey: *Checking a vendor against security and privacy requirements* (`bss:journey/vendor-security-assessment`, stage 2, "Application of the vendor security requirements"). There the data the vendor will touch is classified, beside Vendor security requirements, so that the controls that apply are known. What the capability does in the other journeys that use it is covered only as far as the graph's description reaches.

## Where it sits

Data governance & stewardship subdomain, Data Management & Security domain, Business Support Team (graph, `part_of`). The domain map gives the subdomain "Business data ownership, data catalog and quality"; it does not name classification. The context map names "classification" in the domain's shared kernel ("Data asset, classification, control, identity"), so the classification is one meaning for every subdomain of the domain. (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to Security policy & risk, "use of classifications in controls", and to Privacy & data protection, "use of classifications for personal data". Both are in the same domain.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Data steward (`bss:role/data-steward`).
- Contributing: Security risk architect (`bss:role/security-risk-architect`), "Security controls tied to each classification level"; Privacy officer (`bss:role/privacy-officer`), "Classification criteria for personal data"; Records manager (`bss:role/records-manager`), "Retention rules tied to each classification".
- At this journey's stage 2: the Security risk architect and the Vendor security liaison (`bss:role/vendor-security-liaison`), who apply the vendor security requirements.
- **Masking before product material is handed over** (The Board, R-06 A, fifth open register, 11 December 2026): the Data steward contributes through data classification, which says which fields are personal; the Privacy officer is accountable for the masking method; the Product Team role that hands the material over masks it ([privacy requirements](../policies/privacy-requirements-published-once-for-every-team.md), point 15).

## How it is done

Candidate, from the graph. Mode: AI-led and human-approved, with a deterministic secondary mode. Provider: in-house. Reason: "AI proposes each classification against the scheme; a role approves because it decides which privacy, retention and security controls apply." The scheme is not recorded (open question 1).

## Starts when

- A data asset is to be classified, or its classification reviewed. What starts that in general is not recorded (open question 3).
- In this journey: a team or the Management Team has asked for a vendor that "will touch Durion data or systems" to be checked (journey trigger), and the data the vendor will touch is to be classified at stage 2.

## Ends when

- The Data steward has approved the classification of each asset (graph mode reason), and the approved classification is available to the subdomains that tie controls to it.
- In this journey: the Security risk architect and the Vendor security liaison have the approved classification of the data the vendor will touch while they apply the vendor security requirements; the Privacy officer has it for the privacy check at stage 3.

## Exceptions

Settled by a recorded source:

- **A classification stands only once the Data steward has approved it**; an AI proposal is not a classification (graph mode reason, candidate).
- **A classification chooses no vendor and approves no purchase.** A Product Team places its own orders and manages its own vendors; the Management Team buys for the corporation ([policy](../policies/procurement-advice-is-advisory.md)).
- **It sets no control.** Which controls apply to each level is contributed by the Security risk architect (security), the Privacy officer (criteria for personal data) and the Records manager (retention) (graph); the security and privacy policies and the retention schedule are set in their own subdomains ([privacy policy](../policies/privacy-requirements-published-once-for-every-team.md); [retention policy](../policies/retention-schedule-and-legal-holds-reach-everything.md)).
- **The classification sets which vendor security requirements apply** (decided 7 December 2026, Business Support decisions from the steward survey, Data Management & Security 12). So the data a vendor will touch is classified before the requirements are applied, and the security and privacy checks come before the team's choice of vendor.
- **The sensitivity of personal data a team gathers from research and assessments follows this classification** (Data Management & Security 18). The team doing the work keeps that data in its own restricted store; the classification says how sensitive it is.

Not settled; each is an open question:

- The classification scheme and its levels.
- How the data the vendor will touch is described to the Data steward, and by whom.

## Rules it depends on

- [Procurement advice is advisory: the team buys](../policies/procurement-advice-is-advisory.md) (Business Support Team, draft).
- [Privacy requirements are published once, for every team](../policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): the privacy controls a classification points to come from there.
- [The retention schedule and legal holds reach everything Durion holds](../policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): the retention rules a classification points to.
- Context-map coupling "Data Management & Security → Product Teams: Conformist" ("Security and privacy policies are non-negotiable. Business Support explains them and helps teams meet them"). A context-map statement, not a catalog rule.

## Used by

- `bss:journey/vendor-security-assessment`, stage 2, "Application of the vendor security requirements", beside Vendor security requirements (`bss:capability/vendor-security-requirements`).
- Also, per the graphs and not covered by this entry (stage numbers from the graphs): `bss:journey/security-risk-assessment-cycle` (1), `bss:journey/privacy-requirements-lifecycle` (3), `bss:journey/business-data-asset-onboarding` (3), `bss:journey/restricted-record-custody` (2), `bss:journey/analytics-method-lifecycle` (3), `tech:journey/registry-data-catalog-alignment` (2), and others the graphs list.

## Specification

[`../specifications/data-classification.feature`](../specifications/data-classification.feature)

## Contract

[`../contracts/data-classification.md`](../contracts/data-classification.md) (draft)

## Open questions

1. **The classification scheme.** The mode reason speaks of "the scheme"; no scheme, level or criterion is recorded. Until one is, no classification can be proposed or checked. Which subdomain writes the scheme (Data governance & stewardship, or Security policy & risk with the privacy and retention contributions) is not recorded.
2. **Where classification sits.** The graph places it in Data governance & stewardship; the domain map's row for that subdomain does not name it, and the shared kernel names it for the whole domain. Recorded for confirmation, not as a conflict.
3. **What starts a classification** in general, and when one is reviewed.
4. **How the data a vendor will touch reaches the Data steward**: from the buying team, through Vendor security requirements guidance (Procurement Advisory) or Service request intake. No context-map row carries it into Data governance & stewardship.
5. **Order within stage 2.** Decided (Data Management & Security 12): the classification sets which vendor security requirements apply, so it comes first. The graph's `parallel_with` edge is to be replaced (listed for the graph).
6. **What follows a classification no one approves**, or a disagreement between the Data steward and a contributing role.
7. **Whether a classification ever concerns a person.** Assumed not: it names a kind of data, never its values.
