---
id: mgmt:catalog/capability/complainant-protection-and-support
status: accepted
steward: mgmt:role/well-being-and-safety-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/complainant-protection-and-support]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources, Organizational well-being; Decisions from review, "Who owns employee relations ...?", "Who handles a complaint about a Management Team member?")
  - ontologies/management/domain-models/context-map.md (section 2, Human Resources shared kernel; section 1, Organizational well-being to Enterprise risk)
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/management-member-complaint; mgmt:journey/conduct-complaint; mgmt:journey/wage-complaint; mgmt:journey/management-member-complaint-investigation; mgmt:journey/governance-report-handling)
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/capability/corrective-outcome-decisions
  - mgmt:catalog/policy/people-risk-reported-in-aggregate-only
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 5)
---

# Complainant protection and support

Protects and supports people who raise a complaint, during and after its handling.

**Scope of this draft.** Written for the journey *Handling a complaint about a Management Team member* (`mgmt:journey/management-member-complaint`, stage 2). The other journeys that use it are listed under Used by and covered only as far as the recorded decisions go.

No law is stated here. The RAG holds no source on protecting a person who raises a complaint (for example against retaliation), in the US (federal or any state) or in Canada. See Open questions.

## Where it sits

Organizational well-being subdomain, Human Resources domain, Management Team (Management domain map, Organizational well-being row: "protection and support for people who raise a complaint"; Decisions from review, "Who owns employee relations ...?": "mainly ... **Organizational well-being** (protection and support)"). A subdomain says where the responsibility lives; it does not act.

From the graph's `relates_to` edge: receipt and investigation of the complaint, and the decision on the outcome, sit in Employment & separation. For a complaint about a Management Team member, intake sits in Governance (Strategy & Governance domain), which the graph relates to Organizational well-being for "protection and support of the person who raised the complaint".

## Roles

- Accountable: Well-being and safety coordinator (`mgmt:role/well-being-and-safety-coordinator`).
- Contributing: Employee relations investigator (`mgmt:role/employee-relations-investigator`): "Hand-off of complainants needing protection from intake and investigation".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: human-only. Provider: in-house. Reason given in the graph: protecting and supporting a complainant rests on personal trust, confidentiality and accountability that need a person.

## Starts when

A complaint has been received and the person who raised it is handed over for protection and support (`mgmt:journey/management-member-complaint`, stage 2, after intake at stage 1; graph edge "Hand-off of complainants needing protection from intake and investigation"). Protection starts once, at intake, not when an investigation opens (steward survey Human Resources 5). It covers whoever may complain: employees, former employees, applicants and contractors.

## Ends when

Open. The graph description says protection and support last "during and after its handling"; in `mgmt:journey/conduct-complaint` it continues after the outcome (stage 6, "Follow-up protection after the outcome"). Nothing records when it ends.

## Exceptions

Settled by recorded decisions:

- Protection and support sit in Organizational well-being whoever the complaint is about, including a Management Team member, whose complaint is received in Governance (journey stage 2 role; Decisions from review).
- The substance of the complaint is investigated and decided in Employment & separation, not here (Decisions from review, "Who owns employee relations ...?").
- People-risk signals leave Organizational well-being for Enterprise risk only in aggregate, never as individual data ([People risk is reported in aggregate only](../policies/people-risk-reported-in-aggregate-only.md); Management domain map, Organizational well-being).
- Protection starts at intake, once, for anyone intake accepts (employees, former employees, applicants and contractors), and the person reporting about Governance is covered too (steward survey Human Resources 5).

Not settled; each is an open question:

- Which protection and support measures exist.
- When protection and support end.
- How the complainant reaches Organizational well-being when the complaint is received in Governance (no context-map row).
- Who protects when the person holding the protecting role is named in the complaint, or when the complaint is about a C-level executive.
- Whether a witness is covered.

## Rules it depends on

- [People risk is reported in aggregate only](../policies/people-risk-reported-in-aggregate-only.md) (Management Team, draft): nothing about an individual complainant leaves for Enterprise risk.
- "Personal data stays inside this domain" (Management domain map, Human Resources; point 2 of the policy above). That a person raised a complaint, and the support given, are personal data.
- The decision on employee relations (Decisions from review). Recorded; no catalog rule.

## Used by

- `mgmt:journey/management-member-complaint`, stage 2, "Protection and support of the complainant".
- `mgmt:journey/conduct-complaint`, stages 3 and 6; `mgmt:journey/wage-complaint`, stage 2; `mgmt:journey/management-member-complaint-investigation`, stage 3; `mgmt:journey/governance-report-handling`, stage 3.

## Specification

[`../specifications/complainant-protection-and-support.feature`](../specifications/complainant-protection-and-support.feature)

## Contract

[`../contracts/complainant-protection-and-support.md`](../contracts/complainant-protection-and-support.md) (draft)

## Open questions

1. Which protection and support measures exist, and on what basis each is chosen. Nothing is recorded, so no scenario names a measure.
2. When protection and support end. The graph says "during and after its handling"; no end point is recorded.
3. How the person who raised a complaint about a Management Team member reaches Organizational well-being from Governance. The graph relates intake to Organizational well-being, but no context-map row carries it (Governance to Organizational well-being). Reported, not invented.
4. Who protects when the Well-being and safety coordinator is named in the complaint, or when the complaint is about a C-level executive and the board manages an external investigator. The decision "Nobody investigates a complaint about themselves" covers investigating, not protecting.
5. What the complainant may do if they believe they are being treated adversely for complaining, and where such a concern goes (Employment & separation as a new complaint, or elsewhere). Not recorded.
6. Whether a witness or a person who supplies evidence is protected here. Not recorded.
7. What US federal and state law, and Canadian federal and provincial law, require to protect a person who complains. No source in the RAG; listed as evidence needed.
8. What the person complained about and that person's team are told about protection measures that affect them. Not recorded.
9. No state model is written: the states of protection (taken up, continuing, after the outcome, ended) are not defined.
