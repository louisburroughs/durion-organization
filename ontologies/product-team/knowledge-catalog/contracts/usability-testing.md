---
id: pt:catalog/contract/usability-testing
status: accepted
steward: pt:role/product-designer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/usability-testing
graph_nodes: [pt:capability/usability-testing]
sources:
  - pt:catalog/capability/usability-testing
  - pt:catalog/specification/usability-testing
  - pt:catalog/policy/team-designs-its-own-product
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 14)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 15)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 24)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-014)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (P-12; P-52; K-20; C-03; pt4-065)
---

# Usability testing: capability contract

Promises the Product designer that usability findings rest on sessions with users that a person observed, are recorded against the design, prototype or feature tried, and change no design by themselves. Written for `pt:journey/feature-delivery`, stage 4. Sits in **Product design & UX** (`pt:subdomain/product-design-ux`). Roles are accepted (approval round 4a); "usability findings" is the specification's term.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The design, prototype or feature to try | What users are to try | Product design & UX (User experience design); for a feature in production, the product | no | always |
| The prototype or test build | A buildable version for sessions | Product engineer (graph contributing role) | no | when the design needs one |
| What participants said and were observed doing | Session material, with the participant's consent | External party: the product's users. *Proposed:* Open: no external-party row (open question 3). Kept in the product research repository held by Product design & UX, with restricted access and retention under Records management & retention's schedule, never in a sandbox or a shared, central or Technical Team store (Product Development 15; conflict 24). It is not the restricted research store, which holds practitioner-research personal data in Knowledge acquisition & practitioner research; each store has one named holder (open register 2, bss2-014) | yes | always |
| *Proposed.* Customer needs and signals | What is known of customers' needs | Customer feedback & discovery (graph relation). Open: no context-map row (open question 2) | no | open |
| The privacy safeguards for sessions | What may be recorded and kept, and for how long | Research privacy safeguards (`pt:capability/research-privacy-safeguards`, Knowledge acquisition & practitioner research) under Business Support's privacy policy (Product Development 15; needs agreement from `bss-data-management-security`). The retention periods are set in Records management & retention's schedule entry "Research records" and cited in guarantee 6; *Proposed:* the safeguards' detailed content is not recorded here (open question 4) | no | always |
| The research records schedule entry and the legal holds in force | The periods for research raw material and consent records, and any hold, checked at each disposal | Records management & retention, Business Support (`bss:catalog/capability/retention-schedule-management`, "Research records"; fifth open register, pt5-064) | no | to dispose |
| A participant's fresh consent to a new use, and the team's consensus on it | That a participant agrees to a use beyond the safeguards; the Consensus facilitator's record of the team's consensus, referenced (P-42) | External party: the product's users; Consensus facilitator | yes (the consent) | for a new use |
| Whether the design changes a user workflow | Whether testing before build is required | User experience design (Product Development 14) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The usability findings | Usability problems found, by kind, against the design, prototype or feature | Product design & UX (User experience design; Product designer) | *Proposed:* no (*Proposed*: findings identify no participant; not reviewed by Data Management & Security) |
| A new-use consent record | The participant's fresh, separate consent for the stated new use, with a reference to the team's consensus | Product design & UX | yes |
| A disposal record | Class of material, store, date, method, legal-hold check and role; no content | Product design & UX | no |

## Preconditions

1. There is a design, prototype or feature to try (scenario "A design is tried with users and the problems found are recorded against it"; made by `pt:capability/user-experience-design`, or by release for a feature in production).
2. A person observes the sessions (scenario "A design is tried with users and the problems found are recorded against it"; graph mode reason).
3. Before session material is disposed of: its period in the schedule entry "Research records" has passed, and a legal-hold check made at the time of disposal shows no hold covers it (scenario "Research material is disposed of at the end of its period after a fresh hold check"; fifth open register, pt5-061).

## Guarantees

1. Usability problems found are recorded against what was tried, as usability findings (scenarios "A design is tried with users and the problems found are recorded against it", "A feature in production can be tried with users after release").
2. A summary drafted by AI is not a finding until the Product designer records it (scenario "A summary drafted by AI is not a finding until the Product designer records it"; graph mode reason).
3. Findings change no design by themselves; a design changes only through user experience design (scenario "Usability findings are design input and change no design by themselves").
4. A design that changes a user workflow is usability-tested before it is built; for any other design, testing before build is the team's choice (scenarios "A design that changes a user workflow is usability-tested before build" and "Testing a design that changes no user workflow is the team's choice"; Product Development 14).
5. Session material is kept only in the Product Team's product research repository, held by Product design & UX, with restricted access and the participant's consent, only aggregates leaving it, under Research privacy safeguards; its retention is set under Records management & retention's schedule (Data Management & Security's rule). It never goes into a sandbox, another development store, or a shared, central or Technical Team store, and any other use needs an exception in Security policy & risk (scenarios "Session material is kept in the product research repository under its safeguards", "Only aggregates leave the product research repository", "Session material is never kept in a shared, central or Technical Team store" and "Session material never goes into a sandbox"; Product Development 15; conflict 24).
6. Session material in the product research repository, and the consent records that cover it, are kept for the periods Records management & retention's schedule entry "Research records" sets (`bss:catalog/capability/retention-schedule-management`; it states P-12, P-52 as K-20 reads it, and C-03). They are cited here and not set here; this contract states no period of its own. All periods are draft policy and need evidence; a legal hold placed through Records management & retention still keeps the material (scenarios "Session recordings and masked notes are kept for P-52's periods, other raw material for P-12's" and "A consent record is kept 12 months longer than the material it covers"; fourth open register, pt4-065 option B and C-03; fifth open register, pt5-064 option A, 11 December 2026).
7. Session material, including customer discovery material kept in the product research repository, is disposed of by one operation, `dispose-research-material`, at the end of its period, after a legal-hold check made before each disposal, by P-53's method (`pt:catalog/contract/backup-and-restore-operation`, guarantee 8), leaving a disposal record with no content; material a hold covers is kept (scenario "Research material is disposed of at the end of its period after a fresh hold check"; fifth open register, pt5-061 and X17, round 3).
8. Session material is used beyond the safeguards applied to it only when the participant has given fresh, separate consent for the new use, recorded here by *Proposed:* `record-new-use-consent` (*Proposed* name), and the team has agreed by consensus, recorded by the Consensus facilitator and referenced here (scenario "A new use of session material needs fresh consent and the team's consensus"; P-42, draft, needs evidence; fifth open register, pt5-058).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A session is planned and there is nothing to try | `pt.not-found.design-not-found` | Nothing is tried | Have a design drafted, or a prototype provided |
| Findings are to be used and the Product designer has not recorded them | `pt.not-ready.usability-findings-not-recorded` | The summary is not a finding (guarantee 2) | Take it to the Product designer |
| *Proposed.* Findings are looked for and none are recorded | `pt.not-found.usability-findings-not-found` | Nothing changes | Check what was tried, or have it tried |
| A design that changes a user workflow is to be built and has not been usability-tested | `pt.not-ready.workflow-change-not-usability-tested` | It is not built (guarantee 4) | Have it tested |
| Session material is to be placed in a sandbox or another development store | `pt.not-permitted.production-data-in-development-store` | It is not placed there (guarantee 5) | Keep it in the product research repository, or ask Security policy & risk for an exception |
| *Proposed.* It must be known who may take part, or how they are recruited | `pt.undecided.usability-participant-recruitment` | Nobody is recruited on an assumption | Stop and raise the open question (open question 5) |
| *Proposed.* Session material is to be disposed of before its period ends | `pt.not-ready.research-material-retention-period-not-passed` (*Proposed*, new) | It is kept (precondition 3) | Wait for the period to end |
| *Proposed.* Session material is to be disposed of and a legal hold covers it | `pt.declined.research-material-under-legal-hold` (*Proposed*, new) | It is kept (guarantee 7) | Wait for Records management & retention to release the hold |
| Session material is to be used beyond the safeguards without the participant's fresh consent or the team's consensus | `pt.not-permitted.research-use-beyond-safeguards` (existing, widened to this contract) | It is not used (guarantee 8) | Record the participant's fresh consent and take the use to the team's consensus |
| *Proposed.* Too few users take part, or a participant withdraws | `pt.undecided.research-participation-shortfall-or-withdrawal` (existing) | Nothing further is assumed | Stop and raise the open question |

## Rules enforced

- `pt:catalog/policy/team-designs-its-own-product`: guarantee 3 (the design stays the team's, in Product design & UX).
- Precondition 2 and guarantee 2 rest on the accepted specification, not on a catalog rule.
- Guarantee 6 cites Records management & retention's schedule entry "Research records" (`bss:catalog/capability/retention-schedule-management`), which states P-12, P-52 and C-03 (fifth open register, pt5-064 option A); no `pt:catalog/policy/...` entry states the periods.
- Guarantee 8 rests on P-42 (Product Team `decisions-steward-survey.md`; draft, needs evidence).

## Related capabilities

Edges within `pt:journey/feature-delivery`. The edges from User experience design and Accessibility design to this capability are in their contracts.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/feature-implementation` | requires | `pt:capability/usability-testing` | Stage 4 before stage 5. Usability testing is required for any change to a user workflow, otherwise at the team's choice (guarantee 4; decisions-steward-survey, Product Development 14, which replaced the order `precedes`) |
| `pt:capability/usability-testing` | requires | `pt:capability/research-privacy-safeguards` | Session material is kept in the research repository with restricted access and its own retention (decisions-steward-survey, Product Development 15) |

## Links

- Capability entry: [`../capabilities/usability-testing.md`](../capabilities/usability-testing.md)
- Specification: [`../specifications/usability-testing.feature`](../specifications/usability-testing.feature)
- Rules: [`../policies/team-designs-its-own-product.md`](../policies/team-designs-its-own-product.md)
- Decisions: Product Team domain map, Decisions from review, "Who covers design and user experience?"
- Cross-domain contracts it relies on: none; no row connects Product design & UX with Customer feedback & discovery or with the product's users

## Open questions

1. Settled on 7 December 2026 (Product Development 14): any change to a user workflow is tested before build; otherwise at the team's choice.
2. No context-map row between Customer feedback & discovery and Product design & UX, although the graph relates them.
3. No external-party row connects the product's users to Product design & UX.
4. Where session material is kept, and the safeguards that apply to it, are settled (Product Development 15; conflict 24: the product research repository held by Product design & UX, with consent, restricted access, only aggregates leaving it, retention set under Records management & retention's schedule; guarantee 5). `pt.undecided.usability-session-privacy-safeguards` is retired (open register 2, confirmation 16). The retention periods are now cited in guarantee 6 (P-52 for recordings and masked notes, P-12 for other raw material, K-20; consent records as long as the material plus 12 months, C-03; fourth open register, pt4-065 option B); they are set in the policies and the schedule, not here. The safeguards' detailed content stays in Research privacy safeguards. The law depends on the participants' states (and provinces), which are not listed (E-02: parked). Session material is disposed of by `dispose-research-material` (guarantee 7; fifth open register, pt5-061).
5. Who may take part and how they are recruited.
