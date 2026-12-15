---
id: bss:catalog/capability/analytics-data-use-guidance
status: accepted
steward: bss:role/analytics-methods-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/analytics-data-use-guidance]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/capability/privacy-requirements-publication
  - bss:catalog/capability/analytics-method-library
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 11)
---

# Analytics data-use guidance

Guides teams on using business data in analysis in line with the published data-governance and privacy policies. The guidance explains how the published requirements bear on a team's analysis; the team decides its own data use and produces its own analysis.

## Where it sits

Business analytics methods & training subdomain, Marketing & Analytics Enablement domain, Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to Data governance & stewardship ("source of data catalog and quality rules") and to Privacy & data protection ("source of the privacy requirements"), both in Data Management & Security. Those requirements reach it as an open host service with a published language ("Security and data policies are published once and used by every domain", Business Support context map, section 2). It sets no requirement of its own ([Privacy requirements are published once, for every team](../policies/privacy-requirements-published-once-for-every-team.md), point 3).

## Roles

- Accountable: Analytics methods steward (`bss:role/analytics-methods-steward`).
- Contributing: Marketing and analytics trainer (`bss:role/marketing-analytics-trainer`): coverage of data-use guidance in analytics training.
- Named with it in the journey maps (candidates): Data steward and Privacy officer (`bss:role/data-steward`, `bss:role/privacy-officer`) at the check against data-governance and privacy rules; Business analyst and Customer insight steward (Product Team, `pt:role/business-analyst`, `pt:role/customer-insight-steward`) who ask.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved (secondary: AI-autonomous). Provider: in-house. Reason given in the graph: AI can answer routine questions from published policies, but new or privacy-sensitive guidance needs a role holder's approval before it is issued.

## Starts when

One of these, each from a journey map (candidates):

- A drafted analytics method is checked against data-governance and privacy rules (`bss:journey/analytics-method-lifecycle`, stage 3).
- Data Management & Security publishes a new or changed data-governance, classification or privacy requirement (`bss:journey/data-policy-change-update`, stages 2 and 3; `bss:journey/privacy-requirements-lifecycle`, stage 4).
- A team's practice is checked before it enters the shared library (`bss:journey/team-practice-harvest`, stage 3).
- Analytics training is designed (`bss:journey/analytics-training-cycle`, stage 2).
- A Product Team frames questions and prepares data for its commercial results, or checks data use and privacy for a request for analysis (`pt:journey/commercial-results-reporting`, stage 1; `pt:journey/analysis-request`, stage 2).

## Ends when

The team has guidance on the data it wants to use, resting on the published requirements (`pt:journey/analysis-request`, outcome: "using data it is allowed to use"); after a policy change, analytics methods and data-use guidance match the current policies and teams are told (`bss:journey/data-policy-change-update`, outcome).

## Exceptions

Settled by recorded text:

- Business Support is asked to prepare a team's data or do its analysis: it declines; the team does its own ([Marketing and analytics: methods and training only](../policies/marketing-and-analytics-methods-and-training-only.md)).
- A team asks Business Support to approve or refuse its use of data: guidance is not an approval; the team decides within the published requirements (Business Support context map, design principle 2, "Enable, don't gate").
- A matter no published requirement covers: no requirement is stated in guidance; the matter is raised with Data Management & Security, where requirements are set ([Privacy requirements are published once, for every team](../policies/privacy-requirements-published-once-for-every-team.md), points 1 and 3).

Settled by decision (Business Support, `decisions-steward-survey.md`):

- **The data-use check binds publication** (Marketing & Analytics Enablement 1): a new or changed analytics method is published only after its data-use check passes; an unchecked or failed method is not published.
- **Which customer data analysis may use** (Marketing & Analytics Enablement 11): analytics data preparation uses de-identified data by default, and identifiable customer data only where the customer contract and the applicable US state (or Canadian province) law allow, under Business Support's privacy policy. The guidance states this default; it does not say which states or provinces apply, which stays open.

Resting on the graph's mode (candidate):

- New, revised or privacy-sensitive guidance the Analytics methods steward has not approved is not issued; guidance already approved stands.

Not settled; each is an open question:

- Which US states or Canadian provinces apply to a customer's data (gap in `pt:journey/analysis-request`, stage 2).
- What holds between a published change to a requirement and the revised guidance.

## Rules it depends on

- [Privacy requirements are published once, for every team](../policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): the guidance rests on the published requirements and keeps no version of its own.
- [Marketing and analytics: methods and training only](../policies/marketing-and-analytics-methods-and-training-only.md) (Business Support Team, draft): the guidance prepares no data and produces no analysis.
- Business Support context map, design principle 2: guidance carries advice, never an approval of what a team does. No catalog entry states the principle yet.

- Business Support steward-survey decision Marketing & Analytics Enablement 11: de-identified data by default; identifiable customer data only where the customer contract and the applicable state or provincial law allow, under Business Support's privacy policy. No catalog policy entry states it yet (Data Management & Security owns the privacy policy).

This entry states no privacy or data-protection law. Which laws bind a team's use of customer data, in which US states and whether in Canada, is recorded only in those two research notes, as evidence; no other state is checked (E-01).

## Used by

- `bss:journey/analytics-method-lifecycle`, stage 3, "Checking the method against data-governance and privacy rules".
- `bss:journey/privacy-requirements-lifecycle`, stage 4.
- `bss:journey/analytics-training-cycle`, stage 2.
- `bss:journey/data-policy-change-update`, stages 2 and 3.
- `bss:journey/team-practice-harvest`, stage 3.
- `pt:journey/commercial-results-reporting`, stage 1.
- `pt:journey/analysis-request`, stage 2.

## Specification

[`../specifications/analytics-data-use-guidance.feature`](../specifications/analytics-data-use-guidance.feature)

## Contract

[`../contracts/analytics-data-use-guidance.md`](../contracts/analytics-data-use-guidance.md) (draft)

## Open questions

1. **Jurisdiction of customer data.** The default is decided (Marketing & Analytics Enablement 11: de-identified by default; identifiable only where contract and state or provincial law allow). Which states and provinces apply is not recorded. The Board parked the list of states and provinces (third open register, E-01, bss3-084): federal-only answers stand and state and provincial law is not checked. It accepted research notes on de-identification and on using customer data in analysis once their sources' licence is known (E-06); both are now in the RAG as evidence, not policy (`bss:rag/research-note-de-identification-standards`: California, Canada federal; `bss:rag/research-note-using-customer-data-in-analysis`: US federal, California, Canada federal). Other states and provinces stay parked (E-01).
2. **Guidance and explanation.** Privacy requirements publication promises a team that asks an explanation of a requirement and help to meet it (`bss:catalog/contract/privacy-requirements-publication`, guarantee 4). Where that explanation ends and this guidance begins for a team's analysis is not recorded. Needs agreement from `bss-data-management-security`.
3. **Check before publication.** Settled (Marketing & Analytics Enablement 1): a drafted analytics method must pass the data-use check before it is published.
4. **Route to teams.** The context-map row to Product Teams and to the Management Team carries "analytics methods, training"; whether data-use guidance crosses on it is not stated, and the row has no cross-domain contract for Product Teams.
5. **Between change and revision.** What holds for teams between a published change to a requirement and the revised guidance is not recorded.
6. How a question reaches this subdomain from Service request intake: no context-map row carries it.
7. Which inputs come from the data catalog and classification: those capabilities' contracts are being written in the same run.
