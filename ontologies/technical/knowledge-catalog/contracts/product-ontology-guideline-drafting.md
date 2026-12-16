---
id: tech:catalog/contract/product-ontology-guideline-drafting
status: accepted
steward: tech:role/ontology-methodologist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/product-ontology-guideline-drafting
graph_nodes: [tech:capability/product-ontology-guideline-drafting]
sources:
  - tech:catalog/capability/product-ontology-guideline-drafting
  - tech:catalog/specification/product-ontology-guideline-drafting
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/contract/ontology-practice-assessment
  - mgmt:catalog/contract/standards-publication-and-versioning
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/README.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-043)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 18)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (tech2-034)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 15)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-126, confirmed in BOARD-ANSWERS.md)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-046)
---

# Product-ontology guideline drafting: capability contract

Promises the Management Team's Standards subdomain, and through it every Product Team, that a guideline change put forward for approval as a standard has been approved by the Ontology methodologist, cites the source of every rule and tags every rule Proposed; and promises that drafting makes nothing binding, publishes nothing and changes nothing in any Product Team's ontology. "Guideline change" is a *Proposed* name.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The case for change | A method change, a recorded decision, practice assessment findings or a team's request that calls for a new or changed product-ontology rule (`tech:journey/product-ontology-guideline-revision`, trigger) | Ontology methodologist; Ontology practice assessment, same subdomain (`tech:catalog/contract/ontology-practice-assessment`, output "A finding for the guidelines"); *Proposed:* a team's request: Open, no intake or context-map row (entry, open question 1) | no | always |
| The sources of the wording | The operating model (sections 03 to 08) or the recorded decision each rule comes from (`CLAUDE.md`, Product ontology guidelines) | Ontology methodologist; RAG and domain maps' "Decisions from review" | no | always |
| The guidelines in force | The current rules, each with its tag | `guidelines/product-ontology/` (owner Management Team, Standards) | no | always |
| Section drafts | Draft wording for the sections on specifications, contracts and decision records, on practitioner research, and on domain agents | Specification practice coach, Practitioner research methodologist, Agent methods engineer (graph, contributing roles) | no | when the change touches those sections |
| A drafted guideline change | The new, changed or retired rules, each with its source and tag, and the case for change | An AI agent, drafting for the Ontology methodologist | no | always |
| The Ontology methodologist's approval or decline | Whether the guideline change goes forward | Ontology methodologist | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The approved guideline change | The rules, each citing its source and tagged Proposed, with the case for change | Technical standards (`tech:subdomain/technical-standards`, Architecture & Standards), which submits it to Standards (`mgmt:subdomain/standards`) for approval as a standard (decided 7 December 2026, Architecture & Standards 4). It crosses on the Technical-map row Ontology engineering methods to Technical standards, "drafted product ontology guideline proposals, for submission", and `tech:capability/standards-proposal-drafting` submits it (`FINAL-SET.md` tech-043) | no |
| *Proposed.* The case for change and each rule's source | What an approved guideline change was drafted from | *Proposed:* available with the published guideline (`pt:journey/guideline-change-adoption`, stage 1). Open (entry, open question 5) | no |

## Preconditions

1. For a guideline change to go forward: the Ontology methodologist has approved it (scenario "An approved guideline change goes forward for approval as a standard"; graph mode reason).
2. For a guideline change to be drafted: a case for change exists (entry, "Starts when"; `tech:journey/product-ontology-guideline-revision`, trigger).
3. For a rule to be put forward: its wording comes from the operating model or a recorded decision, and the source is cited (scenario "A rule with no source is not put forward"; `CLAUDE.md`, Product ontology guidelines).
4. For a guideline change to reach Standards: it is handed to Technical standards, which submits it (decided 7 December 2026, Architecture & Standards 4; scenario "An approved guideline change goes to Technical standards for submission").
5. Settled, no longer a precondition here: Product Teams' ontology stewards are heard before a guideline change goes to Standards, through the Technical Team's proposal, which records their comments; Standards holds no separate consultation (Product Team steward-survey decisions, Product Ontology 18; Management steward-survey decisions, Shared Operations 2). The hearing sits in `tech:capability/standards-proposal-drafting` (its precondition 6 and guarantee 8, code `tech.not-ready.binding-teams-not-heard`; tech2-034), after this capability hands the approved change over; the hand-over does not wait on it (entry, open question 2).
6. Settled, no longer a precondition here: a guideline's retirement is drafted in this capability as a guideline change whose content is withdrawal, and preconditions 1 to 4 apply to it as to any change (second confirmation cycle, 10 December 2026, Q-126; entry, open question 4).
7. For a change Standards returned (left Proposed with reasons) to be put forward again: it is redrafted as a new version, goes through the same route as a first change (preconditions 1 to 4), and says how it answers each of Standards' recorded reasons; the returned version stays on record as returned. There is no limit on resubmissions (third open register, tech3-046, 10 December 2026; scenario "A returned guideline change goes forward again only with an answer to each reason").

## Guarantees

1. Only a guideline change the Ontology methodologist has approved is put forward; a drafted or declined change goes nowhere and the guidelines in force are unchanged (scenarios "An approved guideline change goes forward for approval as a standard" and "A drafted guideline change that is not approved goes nowhere").
2. Every rule put forward cites its source; a rule with none is raised as an open question instead (scenario "A rule with no source is not put forward").
3. Every rule put forward is tagged Proposed; none is tagged Established, published or treated as binding before Standards approves it and the decision is recorded (scenarios "An approved guideline change goes forward for approval as a standard" and "Drafting makes no rule Established or binding"; guidelines README; Technical domain map, Decisions from review "Who approves technical standards?").
4. Drafting changes, approves or requires nothing in any Product Team's ontology, and decides no exception (scenario "Drafting changes nothing in a team's ontology"; `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`, points 1 to 3; Technical domain map, Decisions from review on exceptions).
5. An approved guideline change goes to Technical standards for submission; drafting submits nothing to Standards itself (scenario "An approved guideline change goes to Technical standards for submission"; decided 7 December 2026, Architecture & Standards 4).

Not promised, because nothing recorded supports it: how long drafting takes; that a team's request is drafted; that Standards approves what is put forward; that teams are told of a draft before approval.

## Error behaviour

Codes marked (existing) are in a team's `contracts/errors.md`; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A guideline change is to be put forward, handed over or read as a proposal and the Ontology methodologist has not approved it | `tech.not-ready.guideline-change-not-approved` | Nothing goes forward (guarantee 1) | Takes the draft to the Ontology methodologist |
| *Proposed.* A guideline change to approve, decline, hand over or read is not found | `tech.not-found.guideline-change-not-found` | Nothing changes | Names the guideline change |
| The Ontology methodologist declines a drafted guideline change | `tech.declined.guideline-change-draft-not-accepted` | The draft goes nowhere; the guidelines in force are unchanged (guarantee 1) | Redrafts, or drops it |
| A rule in a draft cites neither the operating model nor a recorded decision | `tech.not-ready.guideline-rule-source-not-cited` | The rule is not put forward (guarantee 2) | Cites the source, or raises the rule as an open question |
| A drafted rule is to be tagged Established before Standards has approved it | `mgmt.not-ready.guideline-not-approved-in-standards` (existing, Management) | It stays Proposed (guarantee 3) | Takes the guideline to Standards |
| A drafted guideline change is to be treated as binding, published or applied to a team before Standards approves it | `tech.declined.standard-proposal-binds-no-team` (existing) | Nothing binds and nothing is published (guarantee 3) | Waits for Standards' decision |
| Drafting is asked to change a team's ontology, approve or publish a guideline, decide an exception, or submit a guideline change to Standards itself | `tech.declined.outside-guideline-drafting` | Nothing in any team's ontology or in the guidelines in force changes, and nothing reaches Standards except through Technical standards (guarantees 3, 4 and 5) | The team conforms in its own ontology or asks Standards for an exception; Technical standards submits; Standards approves and publishes |
| A guideline change Standards left Proposed with reasons is put forward again without saying how it answers each recorded reason | `tech.declined.resubmission-without-response-to-reasons` (new, third open register, tech3-046; replaces `tech.undecided.standard-proposal-resubmission-after-decline`) | It is not put forward; the returned version stays on record as returned and the guidelines in force are unchanged (precondition 7) | Redrafts the change as a new version answering each reason, and puts it forward through the same route |
## Rules enforced

- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies` (points 1 to 3): guarantee 4 and `tech.declined.outside-guideline-drafting`.
- Technical domain map, Decisions from review "Who approves technical standards?" and the guidelines README, "Only approved rules are binding" (no catalog entry): guarantee 3.
- `CLAUDE.md`, Product ontology guidelines, source of wording and no upgrade to Established without a recorded decision (no catalog entry): precondition 3, guarantees 2 and 3.
- Guidelines rules 5 and 6 (Established; no catalog entry): precondition 1.

## Related capabilities

Edges to other capabilities of `pt:journey/guideline-change-adoption` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/ontology-practice-assessment` | precedes | `tech:capability/product-ontology-guideline-drafting` | Practice assessment findings are one trigger of guideline revision and stage 1 comes before drafting at stage 2 (`tech:journey/product-ontology-guideline-revision`); its contract outputs "A finding for the guidelines" to this capability. One of four triggers, so not `requires` |
| `tech:capability/product-ontology-guideline-drafting` | precedes | `mgmt:capability/standards-publication-and-versioning` | Drafting (stage 2) before publication (stage 5) in `tech:journey/product-ontology-guideline-revision`. Not `requires`: publication requires Standards' approval (`mgmt:catalog/contract/standards-publication-and-versioning`, precondition 1), not the draft itself |
| `tech:capability/product-ontology-guideline-drafting` | precedes | `tech:capability/standards-proposal-drafting` | The draft is handed to Standards proposal drafting, which submits it (`ontologies/management/domain-models/reviews/open-register/FINAL-SET.md`, tech-043) |

## Links

- Capability entry: [`../capabilities/product-ontology-guideline-drafting.md`](../capabilities/product-ontology-guideline-drafting.md)
- Specification: [`../specifications/product-ontology-guideline-drafting.feature`](../specifications/product-ontology-guideline-drafting.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md)
- Decisions: Technical domain map, Decisions from review "Who approves technical standards?" and "Who proposes retiring an approved standard, and who decides an exception to one?"
- Cross-domain contracts it relies on: none written. The row Ontology engineering methods to Technical standards (tech-043) crosses two domains and has no cross-domain contract yet; no row carries a guideline to Standards or to the Product Teams directly.

## Open questions

1. Route to Standards: settled 7 December 2026 (Architecture & Standards 4), through Technical standards (precondition 4, guarantee 5). Settled 9 December 2026 (`FINAL-SET.md` tech-043): `tech:capability/standards-proposal-drafting` submits, receiving the approved draft from this capability, and the Technical-map-only row Ontology engineering methods to Technical standards (customer-supplier) carries it (entry, open question 1).
2. Hearing Product Teams' ontology stewards first (entry, open question 2): settled (Product Ontology 18; Shared Operations 2): they are heard before the change goes to Standards, through the Technical Team's proposal assembled in `tech:capability/standards-proposal-drafting`, which raises `tech.not-ready.binding-teams-not-heard` if they have not been (tech2-034). This capability raises no code for it, and `tech.undecided.standards-consultation-before-submission` is no longer cited here (open-register-2 `CONFIRMATIONS.md` point 15). Precondition 5 records the settlement.
3. Redrafting a change left Proposed (entry, open question 3): settled 10 December 2026 (third open register, tech3-046, agreed by `tech-architecture-standards` and `mgmt-shared-operations`): redrafted as a new version through the same route, answering each recorded reason, no limit (precondition 7). `tech.undecided.standard-proposal-resubmission-after-decline` is no longer cited here; `tech.declined.resubmission-without-response-to-reasons` replaces it.
4. Retiring a guideline (entry, open question 4): settled 10 December 2026 (open-register-2 `confirm-apply/ROUND-2-OUTCOME.md` Q-126, confirmed by The Board): drafted here and routed as any change (precondition 6). `tech.undecided.guideline-retirement-drafting-not-defined` is no longer cited and retires with no replacement.
5. What reaches the Product Teams with an approved change (entry, open question 5): the second output.
6. Order against incorporating security and privacy policies (entry, open question 6).
