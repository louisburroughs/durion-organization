---
id: tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling
status: accepted
steward: tech:role/ontology-quality-toolsmith
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/ontology-quality-validation-tooling
  to: pt:subdomain/catalog-stewardship-change-control
  carries: "ontology validation tooling"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [tech:subdomain/ontology-quality-validation-tooling, pt:subdomain/catalog-stewardship-change-control]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, guidelines/product-ontology/06-quality.md, tech:catalog/capability/ontology-consistency-checking, tech:catalog/specification/ontology-consistency-checking, tech:catalog/contract/ontology-consistency-checking, tech:catalog/policy/tools-development-sandboxes-are-non-production, tech:catalog/capability/ontology-coverage-measurement, tech:catalog/contract/ontology-coverage-measurement, tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies, tech:catalog/capability/ontology-freshness-measurement, tech:catalog/contract/ontology-freshness-measurement, "ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 2, 3 and 9; Experimentation & Innovation 9)", "ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)", pt:catalog/contract/knowledge-graph-authoring, pt:catalog/contract/rule-correctness-review, pt:catalog/contract/meaning-approval, pt:catalog/contract/shared-asset-dependency-tracking]
---

# Ontology quality & validation tooling to Catalog stewardship & change control, ontology validation tooling: cross-domain contract

Promises every Product Team the ontology validation tooling it runs itself on its own ontology, made available once and adopted because it helps; and promises that nothing on this link approves, stops, requires or changes anything in the team's ontology, and that nothing of the team's results comes back on it unless the team chooses to share them (Knowledge Engineering 9).

## Context-map link realized

- Technical Team context map, section 4, Product Teams: "Ontology quality & validation tooling | ontology validation tooling; ontology quality results and method experience back, when the team chooses to share them | Two-way" (`ontologies/technical/domain-models/context-map.md`).
- Product Team context map, Technical Team: "Catalog stewardship & change control | ontology validation tooling ⇄ shared quality results and method experience, by the team's choice | Two-way" (`ontologies/product-team/domain-models/context-map.md`).

The two maps agree that the row runs both ways, the return only by the team's choice. The Technical map names no Product Team subdomain; the receiving subdomain is taken from the Product Team map. A second row runs between the same subdomains ("The method for checking that a rule is right"); it is not this contract.

## Owner

Ontology quality & validation tooling (Technical Team, Knowledge Engineering) owns the meaning of the tooling: what each check or measurement tests. Catalog stewardship & change control (Product Team, Product Ontology) is its customer and owns its ontology, its results and its corrections. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capabilities written so far: `tech:capability/ontology-consistency-checking` and `tech:capability/ontology-coverage-measurement` (coverage half added by a parallel run). The same row also carries the tooling of Ontology freshness measurement (same subdomain; Technical domain map: "coverage, freshness and consistency"); its half was added by the freshness run (`tech:capability/ontology-freshness-measurement`).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| A release of the consistency checks | The checks a team runs on its own ontology, with what each tests | no | *Proposed:* Once the Ontology quality toolsmith has made it available, validated on more than one ontology (capability contract, preconditions 3 and 5; precondition 3 is open until the quality criteria are set) |
| A version of the coverage tooling | The tooling that measures how much of a product's domain its ontology covers, against a named coverage definition (`tech:catalog/contract/ontology-coverage-measurement`) | no | Once validated on more than one ontology (that contract, precondition 4 and guarantee 5); coverage states domain coverage and guide 6 completeness (Experimentation & Innovation 9; that contract, guarantee 7) |
| A version of the freshness tooling | *Proposed:* The tooling that reports, by rule, which entries are past their review date, rest on a source changed since, or have no review date (`tech:catalog/contract/ontology-freshness-measurement`) | no | Once validated on more than one ontology (that contract, precondition 4 and guarantee 5); the freshness criteria are open (that contract, open question 1) |

## Required

Nothing. The link is "Two-way" in both maps; only what the team chooses to share comes back. A team needs no request to take a release. Nothing of a team's ontology or results is required on this link. A team may choose to share its ontology quality results and its experience with the methods on this row; they then feed the Technical Team's practice assessment (decided 7 December 2026, Knowledge Engineering 9). This is the direct route for the tools; the packaged pipeline steps reach DevOps on "pipeline tooling, CI checks" (Knowledge Engineering 3).

| Optional, by the team's choice | Kind of fact | Personal data | When |
| --- | --- | --- | --- |
| Shared ontology quality results and method experience | A team's coverage, freshness or consistency results, or its experience with the methods, that it chooses to share | no | Only when the team chooses to share them (Knowledge Engineering 9) |

## Permitted interactions

Kind of interface: an **open host service** ("Knowledge Engineering → Product Teams | Open host service | Methods, templates and coaching. Each team stays accountable for its own ontology", Technical context map, section 2). It is never an approval gate (context-map design rules), and it is not a published constraint: only standards approved by the Management Team's Standards subdomain and Business Support's security and privacy policies bind a team (Technical context map, design principle 2).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Ontology quality & validation tooling | Make releases of the tooling available; say what each check tests | Run the tooling on a team's ontology in production; hold a copy of a team's ontology; approve, stop or require a team's change or correction; decide what a finding or a flag means; take a team's results the team has not chosen to share |
| Catalog stewardship & change control | Take a release or not; run it on its own ontology, in its own pipeline or catalog work; decide what to correct, and when, in its own change control; set whether a failed check or a stale entry blocks its own pipeline (Knowledge Engineering 2); share its results and method experience, or not | Nothing on this link binds the team; a failed check or a stale entry is a non-conformance only where an approved standard requires the check (Knowledge Engineering 2) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Ontology validation tooling | Technical Team | The row's own wording. In the glossary (draft) |
| *Proposed.* Consistency report | Technical Team | In the glossary (draft) |
| *Proposed.* Contradiction flag | Technical Team | In the glossary (draft) |
| Approved catalog | Product Team | In the glossary (draft); what the checks read |
| *Proposed.* Coverage measurement | Technical | In the glossary (draft); it states domain coverage and guide 6 completeness (Experimentation & Innovation 9) |
| *Proposed.* Freshness report | Technical Team | In the glossary (draft); what counts as stale is open |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* A team asks for a release, or what it tests, and none has been made available | `tech.not-ready.consistency-checks-not-published` | Waits for, or asks for, a release |
| *Proposed.* A release of the consistency checks is to be made available before it has been validated on more than one ontology | `tech.not-ready.consistency-checks-not-validated` | Nothing is made available; nothing changes for the team |
| The Technical Team is asked through this link to correct, approve, stop or require anything, or to show a rule as right | `tech.declined.outside-ontology-consistency-checking` | Decides in its own change control; uses the rule correctness review method for whether a rule is right |
| A team's consistency results are to come back to the Technical Team through this link and the team has not chosen to share them | `tech.declined.outside-ontology-consistency-checking` | Keeps its results; shares them if it chooses |
| *Proposed.* A team asks which coverage tooling is offered and none has been | `tech.not-found.ontology-validation-tooling-not-offered` | Waits for, or asks for, a version |
| *Proposed.* A coverage tooling version is to be offered before it has been validated on more than one ontology | `tech.not-ready.coverage-tooling-not-validated` | Nothing is offered; nothing changes for the team |
| The Technical Team is asked through this link to change the team's ontology, approve or hold its release, or require it to run the coverage tooling | `tech.declined.outside-ontology-coverage-measurement` | Decides in its own change control |
| A team's coverage results are to come back to the Technical Team and the team has not chosen to share them | `tech.declined.outside-ontology-coverage-measurement` | Keeps its results; shares them if it chooses |
| *Proposed.* A freshness tooling version is to be offered before it has been validated on more than one ontology | `tech.not-ready.freshness-tooling-not-validated` | Nothing is offered; nothing changes for the team |
| The Technical Team is asked through this link to change or retire the team's entries, set a review date, approve or hold its release, or require it to run the freshness tooling | `tech.declined.outside-ontology-freshness-measurement` | Acts on its own stale entries and sets its own review dates in its own change control |
| A team's freshness results are to come back to the Technical Team and the team has not chosen to share them | `tech.declined.outside-ontology-freshness-measurement` | Keeps its results; shares them if it chooses |

## Links

- Capability contracts on each side: [`ontology-consistency-checking.md`](ontology-consistency-checking.md). Product Team: Knowledge graph authoring, Rule correctness review, Meaning approval and Shared asset dependency tracking take the tooling (their contracts); Catalog change control (`pt:capability/catalog-change-control`) is where corrections are decided (open question 2).
- Specifications: [`../specifications/ontology-consistency-checking.feature`](../specifications/ontology-consistency-checking.feature); [`../specifications/ontology-coverage-measurement.feature`](../specifications/ontology-coverage-measurement.feature)
- Rules: [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md); [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md)
- Coverage half: [`ontology-coverage-measurement.md`](ontology-coverage-measurement.md)
- Freshness half: [`ontology-freshness-measurement.md`](ontology-freshness-measurement.md); specification [`../specifications/ontology-freshness-measurement.feature`](../specifications/ontology-freshness-measurement.feature)
- Decisions: Technical domain map, Knowledge Engineering ("Each Product Team remains accountable for its own ontology"); guide 6 ("The Technical Team provides tooling for these measures ...; the Product Team runs it").

## Open questions

1. **What comes back.** Decided 7 December 2026 (Knowledge Engineering 9): a team's quality results and method experience come back on this row only when the team chooses to share them (Required). Both context maps show the return (Two-way).
2. *Settled:* Knowledge graph authoring, Rule correctness review, Meaning approval and Shared asset dependency tracking take the tooling and run it (their contracts: `pt:catalog/contract/knowledge-graph-authoring`, `pt:catalog/contract/rule-correctness-review`, `pt:catalog/contract/meaning-approval`, `pt:catalog/contract/shared-asset-dependency-tracking`).
3. Freshness measurement is carried by the same row; its contract now exists, and what counts as stale is open (`tech:catalog/contract/ontology-freshness-measurement`, open question 1), what follows a stale entry at release is decided: a finding the team weighs (Knowledge Engineering 2). Coverage measurement's contract now exists; what coverage states is decided (Experimentation & Innovation 9: domain coverage and guide 6 completeness), so `tech.undecided.coverage-meaning-not-agreed` is no longer raised on this link (open-register-2 `CONFIRMATIONS.md` point 16); what the coverage definition holds is still open (`tech:catalog/contract/ontology-coverage-measurement`, open question 1).
4. Needs agreement from `pt-product-ontology`: the Product Team side is stated only as its context map states it.
