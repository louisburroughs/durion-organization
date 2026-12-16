---
id: pt:catalog/contract/user-guide-and-help-content-authoring
status: accepted
steward: pt:role/education-content-author
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/user-guide-and-help-content-authoring
graph_nodes: [pt:capability/user-guide-and-help-content-authoring]
sources:
  - pt:catalog/capability/user-guide-and-help-content-authoring
  - pt:catalog/specification/user-guide-and-help-content-authoring
  - pt:catalog/contract/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge
  - pt:catalog/contract/approved-knowledge-publishing
  - pt:catalog/contract/release-planning-and-rollback
  - pt:catalog/contract/change-impact-tracing
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 11)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 11)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations other 19)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 14)
---

# User guide and help content authoring: capability contract

Promises Customer support, the team's launch readiness check and, through publication, the product's customers that each guide and piece of help content has been checked and approved by the accountable role and describes the product only in the published language of the approved catalog. It sits in **Customer onboarding & education** (Product Team, Customer Experience). Written for `pt:journey/product-launch`, stage 4, and to hold for `pt:journey/release-education-readiness`, `pt:journey/help-content-update`, `pt:journey/wrong-answer-correction` and `pt:journey/customer-onboarding`. The grouping of inputs and outputs, and the terms "help content need" and "help content", are *Proposed*. It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The help content need | What the content is for, what product change or gap it answers, and for which customers | Education content author (`pt:role/education-content-author`); Help content currency (same subdomain); Support specialist, Customer support (Customer Experience shared kernel; graph role edge "Gaps in help content revealed by support questions"); Product launch coordination, Marketing, on the row "Marketing → Customer onboarding & education" (Go-to-Market 10) | no | always |
| The published language | The approved catalog, as the product's language | Catalog stewardship & change control ([cross-domain contract](catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md)) | no | always, for any description of what the product does |
| *Proposed.* What a release changes | Notice of what the release changes | Release planning and rollback, DevOps. Open: that contract tells Customer support only, and no context-map row runs from DevOps to Customer Experience (open question 3) | no | when the content is for a release; Open |
| The impact report | The help content a change of meaning reaches | Change impact tracing, Catalog stewardship & change control (graph role edge to the Education content author). *Proposed:* Open: no context-map row carries it (change impact tracing contract, open question 4) | no | when a change of meaning is traced; not a condition |
| Accessibility guidance for help content | How content a customer uses is made accessible | Technical Team, accessibility practice guidance (`tech:capability/accessibility-practice-guidance`), on a new context-map row to Customer onboarding & education; Product design & UX, Accessibility design (same team) (steward survey, Customer Experience 11 and Go-to-Market 11). Open: which standard binds in law is not in the RAG (open question 1) | no | always, at the check before approval |
| The approval of the content | That the accountable role, having checked the content, approves or declines it | Education content author (`pt:role/education-content-author`) | no | always, before publication |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The draft content | A guide or piece of help content awaiting the accountable role's check | Education content author | *Proposed:* no, as *Proposed*; Open (open question 7) |
| The approved content | A guide or piece of help content the accountable role approved for publication, published from one source | Customers, through the support desk's help centre and as in-product help, and any further channel the team adds (steward survey, Shared Operations other 19, answered by Customer Experience). *Proposed:* Open: no context-map row runs from Customer onboarding & education to Customers (open question 4) | *Proposed:* no, as *Proposed*; Open (open question 7) |
| Notice of what the published content says | That approved content has been published, and what it now says | Customer support; Support specialist (Customer Experience shared kernel; `pt:journey/help-content-update`, stage 5) | no |
| The state of the content for a release | Whether the help content asked for a release has been approved | Product launch coordination, Marketing, as part of the result of `pt:journey/release-education-readiness` (stage 4), which the launch's readiness check calls (steward survey, Customer Experience 10), on the row "Marketing → Customer onboarding & education", confirmation back (Go-to-Market 10) | no |

## Preconditions

1. A help content need has been stated (scenario "Approved help content can be published and support is told", first Given; entry, Starts when).
2. What the content says the product does is in the published language, that is, approved and published by Approved knowledge publishing (scenario "Help content describes the product only in the published language", Given; cross-domain contract, Exposed).
3. Before publication: *Proposed:* the Education content author has checked and approved the content, its accessibility included (scenarios "Approved help content can be published and support is told", "Help content that is not approved is not published" and "Help content is checked for accessibility when it is approved"; rests on the candidate mode and on the steward survey, Customer Experience 11 and Go-to-Market 11).

## Guarantees

1. Approved content can be published for customers ("Approved help content can be published and support is told").
2. When approved content is published, Customer support is told what it now says (same scenario; `pt:journey/help-content-update`, stage 5).
3. *Proposed.* Content that is not approved is never published ("Help content that is not approved is not published").
4. *Proposed.* Declined content does not stand; content approved earlier for the same need stays as it was ("Declined help content does not stand").
5. What the content says the product does comes only from the approved catalog; evidence, proposals and drafts are not described as the product's behaviour, and the content changes the meaning of no entry ("Help content describes the product only in the published language"; cross-domain contract, Permitted interactions).
6. For a release being launched, whether the help content asked for has been approved is confirmed explicitly at the readiness check, as part of the result of release education readiness, which the launch stage calls; the launch does not call this capability directly ("The state of the help content for a release is known at the launch readiness check"; Customer Experience 10; Go-to-Market 10: each area confirms its own readiness explicitly). The request and the confirmation travel on the row "Marketing → Customer onboarding & education" (Go-to-Market 10; open register 3, pt3-046 code 71).
7. Approved content is published from one source, both to the support desk's help centre and as in-product help, and to any further channel the team has added; the two never hold different versions ("Approved help content is published from one source to the help centre and in-product help"; Shared Operations other 19, answered by Customer Experience).
8. No content is approved without an accessibility check made here, using Product design & UX's Accessibility design and the Technical Team's accessibility practice guidance ("Help content is checked for accessibility when it is approved"; Customer Experience 11; Go-to-Market 11).

9. When Help content currency finds content affected by a catalog change ahead of behaviour, this capability rewrites it, approved in step with the catalog; it is published at release, and reverts on a rollback ("Content found lagging is rewritten here and published at release"; steward survey, Product Ontology 14).

It promises nothing about which accessibility standard binds in law, about the disclosure gate, or about content already published from a corrected entry (open questions 1, 6 and 8).

## Error behaviour

Codes marked *new* are proposed in the notes for the team's `contracts/errors.md`; the others exist. The code `pt.not-ready.help-content-accessibility-not-checked` carries the steward survey decisions (Customer Experience 11; Go-to-Market 11). `pt.undecided.help-content-channel-to-customers` is no longer used here: the channel is settled (Shared Operations other 19). Retired from this contract (open register 3, pt3-046 code 71, 10 December 2026): `pt.undecided.launch-readiness-handover-not-agreed`, with no replacement: the context-map row "Marketing → Customer onboarding & education: Launch readiness request; the area's explicit confirmation back" (Go-to-Market 10) carries the request and the state of the content back.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Content is to be written and no help content need has been stated | `pt.not-ready.help-content-need-not-stated` (*new*) | Nothing is drafted | State what the content is for and what change or gap it answers |
| *Proposed.* Content is to be published and has not been approved | `pt.not-ready.help-content-not-approved` (*new*) | It is not published (guarantee 3) | Take the draft to the accountable role's check |
| *Proposed.* The content is declined at the check | `pt.declined.help-content-not-accepted` (*new*) | The draft does not stand (guarantee 4) | Change the content and propose it again |
| *Proposed.* Content is looked for and none is recorded for the need | `pt.not-found.help-content-not-found` (*new*) | Nothing is returned | State the help content need |
| A term or rule the content would use is not in the published language | `pt.not-found.published-language-entry-not-found` | The product is not described with it (guarantee 5) | Check whether the entry is approved |
| The content would rest on an entry not yet approved | `pt.not-ready.entry-not-approved-for-publishing` | The entry is treated as evidence or a proposal (guarantee 5) | Wait for approval, or write the content without it |
| *Proposed.* Catalog content itself would be published outside the team in the content, and it is not decided where describing the product ends and publishing catalog content begins (narrowed to that boundary, open register 4, pt4-063; a publication of catalog content itself is the team's consensus decision, not this capability's) | `pt.undecided.publication-outside-the-team` | Nothing is published on a guess | Stop and raise the open question (open question 5) |
| Content is to be approved and has not passed the accessibility check | `pt.not-ready.help-content-accessibility-not-checked` | It is not approved (guarantee 8) | Check it against Accessibility design and the Technical Team's accessibility practice guidance |
| *Proposed.* It must be known which accessibility standard binds help content in law | `pt.undecided.help-content-accessibility-check` (*new*) | No content is presented as meeting a legal standard | Stop and raise the open question (open question 1) |
| *Proposed.* Notice of what a release changes is to reach Customer onboarding & education from DevOps and no context-map row carries it | `pt.undecided.release-notice-to-education-not-agreed` (*new*) | Open | Stop and raise the open question (open question 3) |
| *Proposed.* It must be known whether help content passes Governance's disclosure gate | `pt.undecided.help-content-disclosure-gate` (*new*) | Nothing is published as having passed the gate | Stop and raise the open question (open question 6) |

## Rules enforced

- Guarantee 5 rests on `pt:catalog/contract/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge` and guidelines rule 2 (Established).
- Guarantees 1, 3 and 4 rest on the graph's mode and mode reason (candidate), not on a catalog rule.
- Guidelines rule 15 (Established) is not applied beyond the error `pt.undecided.publication-outside-the-team`.
- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company` is not applied: whether it reaches a Product Team's own messages to its customers is open (error `pt.undecided.help-content-disclosure-gate`).

## Related capabilities

Edges within `pt:journey/product-launch` only. By the steward survey (Customer Experience 10) the launch reaches this capability only through `pt:journey/release-education-readiness`; the stage-4 rows below follow the graph as it stands and should be reviewed once the direct use at stage 4 is removed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/product-launch-coordination` | triggers | `pt:capability/user-guide-and-help-content-authoring` | Launch coordination takes in the release at stage 1; the trigger of `pt:journey/release-education-readiness` is "Launch coordination asks Customer Experience to prepare for a launch or major release", and that journey's stage 2 is this capability. The hand-over has no context-map row (open question 2) |
| `pt:capability/change-impact-tracing` | precedes | `pt:capability/user-guide-and-help-content-authoring` | Order only: stage 2 before stage 4. The impact report reaches the Education content author (graph role edge) but is not a condition of writing content |
| `pt:capability/user-guide-and-help-content-authoring` | parallel_with | `pt:capability/release-planning-and-rollback` | Both at stage 4; no source states an order within the stage. To be removed with the direct use at stage 4 (Customer Experience 10) |
| `pt:capability/user-guide-and-help-content-authoring` | precedes | `pt:capability/campaign-management` | Order only: stage 4 before stage 5; no source makes approved help content a condition of the campaign. To be removed with the direct use at stage 4 (Customer Experience 10) |

Not reported: `requires` towards Approved knowledge publishing (precondition 2), because that capability is not used in this journey.

## Links

- Capability entry: [`../capabilities/user-guide-and-help-content-authoring.md`](../capabilities/user-guide-and-help-content-authoring.md)
- Specification: [`../specifications/user-guide-and-help-content-authoring.feature`](../specifications/user-guide-and-help-content-authoring.feature)
- Rules: none in a catalog applied. [`disclosure-gate-for-what-leaves-the-company`](../../../management/knowledge-catalog/policies/disclosure-gate-for-what-leaves-the-company.md) (not applied; open); guidelines rules 2 and 15 (Established).
- Decisions: Product Team domain map, Decisions from review, "Who onboards customers and writes user guides and help content?" (a new subdomain, Customer onboarding & education).
- Cross-domain contracts it relies on: [`catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md`](catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md) (receiving side). It writes none: Marketing, DevOps and Customers have no context-map row to or from this subdomain.

## Open questions

1. Settled where and with what (steward survey, Customer Experience 11; Go-to-Market 11): checked here at approval, using Accessibility design and the Technical Team's accessibility practice guidance. Still open: the binding legal standard (US federal and state first, then Canada), not in the RAG.
2. Settled (Customer Experience 10; open register 3, pt3-046 code 71 and P-51): the launch calls the result of release education readiness; the row "Marketing → Customer onboarding & education" (Go-to-Market 10) carries the request and the confirmation back; for support, "help content published" is on the minimum list (P-51, draft). No cross-domain contract or event is written for the row.
3. Whether notice of what a release changes reaches this subdomain from DevOps, and how; no context-map row.
4. Settled (Shared Operations other 19, answered by Customer Experience): from one source to the help centre and as in-product help. Still open: no context-map row from Customer onboarding & education to Customers.
5. Where describing the product in help content ends and publishing catalog content outside the team begins (guidelines rule 15).
6. Whether help content passes Governance's disclosure gate. Needs agreement from `mgmt-strategy-governance`.
7. Whether content may show customer data or a person; the personal-data flags assume not.
8. What becomes of content already published from an entry later corrected or retired, and the boundary with Help content currency.
