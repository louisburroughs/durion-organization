---
id: tech:catalog/capability/product-ontology-guideline-drafting
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/product-ontology-guideline-drafting]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, its description, mode, mode reason, accountable and contributing roles, and its relation to mgmt:subdomain/standards, "approval of the guidelines as standards"; none agreed)
  - ontologies/technical/domain-models/domain-map.md (Knowledge Engineering; Ontology engineering methods; purpose, "Demonstrate, don't police"; Decisions from review "Who approves technical standards?" and "Who proposes retiring an approved standard, and who decides an exception to one?")
  - ontologies/technical/domain-models/context-map.md (section 4, Management Team rows for Technical standards only; no row for Ontology engineering methods)
  - ontologies/management/domain-models/context-map.md (Technical Team rows into Standards, all from Technical standards)
  - ontologies/technical/domain-models/journey-map.md (Revising the product-ontology guidelines, trigger, outcome, stages 1, 2 and 4 and the gap at stage 4)
  - ontologies/management/domain-models/journey-map.md (Approving a product-ontology guideline, trigger, outcome, stage 1 and the gap at stage 2)
  - ontologies/product-team/domain-models/journey-map.md (Bringing the ontology into line with a new or changed guideline, trigger and stage 1)
  - guidelines/product-ontology/README.md (owner Management Team (Standards), proposed by Technical Team (Ontology engineering methods); "Only approved rules are binding"; Established and Proposed tags; rules 5 and 6)
  - "CLAUDE.md (Product ontology guidelines: wording from the operating model, sections 03 to 08, or a recorded decision, with its source cited; never upgrade a Proposed rule to Established without a recorded decision)"
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/capability/ontology-practice-assessment
  - mgmt:catalog/capability/standards-publication-and-versioning
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-043)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-047)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 18)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 2)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 15)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-126, confirmed in BOARD-ANSWERS.md)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-046)
---

# Product-ontology guideline drafting

Drafts and revises the product-ontology guidelines that are put forward for approval as standards (graph description).

## Where it sits

Subdomain **Ontology engineering methods**, in the Technical Team's **Knowledge Engineering** domain: "The domain-first lifecycle: strategic domain modeling, decomposition and context mapping, the knowledge graph and the authoritative catalog" (Technical domain map). The guidelines themselves name it: "proposed_by: Technical Team (Ontology engineering methods)", "owner: Management Team (Standards)" (`guidelines/product-ontology/README.md`, front matter). The subdomain says where the responsibility sits; it does not act.

The graph related the capability to the Management Team's **Standards** subdomain for "approval of the guidelines as standards"; that direct relation is removed (open-register-2 `FINAL-SET.md` tech2-047), and the route to Standards is the edge `precedes` `tech:capability/standards-proposal-drafting`, which relates to Standards and submits. The `precedes` edge to `mgmt:capability/standards-publication-and-versioning` (journey order) stays. No context-map row carries a guideline from Ontology engineering methods to Standards: every Technical Team row into Standards starts in Technical standards (Technical context map, section 4; Management context map, Technical Team rows). How a draft reaches Standards was the gap at stage 4 of *Revising the product-ontology guidelines*; it was decided on 7 December 2026 that the draft goes to Technical standards, which submits it to Standards (Exceptions; Open questions 1).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Ontology methodologist (`tech:role/ontology-methodologist`).
- **Contributing:** Specification practice coach (`tech:role/specification-practice-coach`), "the guideline sections on specifications, contracts and decision records"; Practitioner research methodologist (`tech:role/practitioner-research-methodologist`), "the guideline sections on practitioner research and its safeguards"; Agent methods engineer (`tech:role/agent-methods-engineer`, AI & Agent Engineering), "the guideline sections on domain agents".
- Named with it in the journeys: the Standards steward (`mgmt:role/standards-steward`) at stage 1 of *Bringing the ontology into line with a new or changed guideline* and stage 4 of *Revising the product-ontology guidelines*; the Semantic registry curator (`tech:role/semantic-registry-curator`) at stage 1 of *Approving a product-ontology guideline*.

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI can draft and revise guideline text from recorded decisions; a role holder must approve it before it goes forward as a standard." So an AI agent drafts a **guideline change** (*Proposed* name: a new, changed or retired product-ontology rule, with the source of its wording and its tag), and it goes forward for approval as a standard only once a person holding the Ontology methodologist role has approved it.

## Starts when

- In `tech:journey/product-ontology-guideline-revision` (stage 2, "Drafting of the guideline change"): "A method change, a recorded decision, practice assessment findings or a team's request calls for a new or changed product-ontology rule" (journey trigger), and the case for change has been collected (stage 1).
- In `mgmt:journey/product-ontology-guideline-approval` (stage 1, "Drafting of the guideline"), before the Technical Team proposes the guideline (journey trigger).
- In `pt:journey/guideline-change-adoption` (stage 1, "Notice of the guideline change"): Standards has approved, changed or retired a guideline (journey trigger). *Proposed:* here the capability supplies what the approved change was drafted from, its case for change and the source of each rule, alongside the publication of the approved guideline (`mgmt:capability/standards-publication-and-versioning`); it gives no notice itself and approves nothing.

## Ends when

*Proposed* boundary, drawn from the graph description and the journeys, not from a decision: an approved guideline change, each rule citing its source and tagged, is put forward for approval as a standard. Approving it is `mgmt:capability/product-ontology-guideline-approval`; publishing it is `mgmt:capability/standards-publication-and-versioning`; incorporating security and privacy policies is stage 3 of the revision journey; helping teams meet it is `tech:capability/ontology-method-coaching`.

## Exceptions

Settled by a domain map, the graph, the guidelines or a catalog rule:

- **A drafted change is not a proposal.** It goes forward only once the Ontology methodologist has approved it (graph mode reason); a declined draft goes nowhere.
- **Every drafted rule cites its source.** Guideline wording "comes from the operating model (sections 03–08) or from a recorded decision; cite the source when adding a rule" (`CLAUDE.md`, Product ontology guidelines). A rule with no such source is not put forward; it is an open question.
- **Nothing is Established or binding until Standards approves it.** "Only approved rules are binding" (guidelines README); "never upgrade a proposed rule to established without a recorded decision" (`CLAUDE.md`); "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose and Decisions from review).
- **AI drafts; a person decides.** Guidelines rule 5 (Established): "AI-generated work stays subject to human accountability"; rule 6 (Established): "Don't treat a plausible AI-generated rule as an established industry fact."
- **It changes nothing in a team's ontology.** [Policy](../policies/product-teams-stay-accountable-for-their-ontologies.md), points 1 to 3. Conforming is the Product Team's own work (`pt:journey/guideline-change-adoption`, stages 2 to 5), and an exception is asked of Standards (Technical domain map, Decisions from review on exceptions).
- **The draft goes to Technical standards for submission.** Specialist subdomains draft product ontology guideline proposals; Technical standards submits them; Standards decides them in its one approval capability (decided 7 December 2026, Technical survey decisions, Architecture & Standards 4). This capability hands an approved draft to Technical standards and submits nothing to Standards itself.
- **Product Teams' ontology stewards are heard before the change goes to Standards.** They are heard through the Technical Team's proposal, which records their comments, with no separate Standards consultation (Product Team steward-survey decisions, Product Ontology 18; Management steward-survey decisions, Shared Operations 2). The hearing sits in `tech:capability/standards-proposal-drafting`, after this capability hands the approved draft over (Open questions 2).
- **A guideline's retirement is drafted here.** It is a guideline change whose content is withdrawal, and it follows the route of any change: approval by the Ontology methodologist, hand-over to `tech:capability/standards-proposal-drafting`, the stewards' hearing there, and Standards' decision (second confirmation cycle, 10 December 2026: open-register-2 `confirm-apply/ROUND-2-OUTCOME.md` Q-126, agreed by `tech-architecture-standards`, confirmed by The Board in `BOARD-ANSWERS.md`; Open questions 4).
- **A returned change may be put forward again.** A change Standards leaves Proposed with reasons may be redrafted and put forward again as a new version, through the same route as a first change, saying how it answers each of Standards' recorded reasons. The returned version stays on record as returned. There is no limit on resubmissions and no waiting period (third open register, tech3-046, 10 December 2026, agreed by `tech-architecture-standards` and `mgmt-shared-operations`; Open questions 3).

Not settled; each is an open question:

- None of the drafting route; see Open questions 5 and 6.

## Rules it depends on

- [Product Teams stay accountable for their own ontologies; Knowledge Engineering supplies methods and tooling](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft), points 1 to 3.
- Technical domain map, Decisions from review, "Who approves technical standards?" (Standards; only approved standards are binding). Recorded; no catalog entry.
- Guidelines README: Standards approves the guidelines, only approved rules are binding, the Established and Proposed tags, rules 5 and 6. Recorded; no catalog entry.
- `CLAUDE.md`, Product ontology guidelines: wording from the operating model or a recorded decision, with its source cited; no upgrade to Established without a recorded decision. Recorded; no catalog entry.
- No law is stated here; none is known to bear on drafting the guidelines. Rule 18 (Proposed) asks every external constraint to record its jurisdiction; a guideline that states a law would need its own source in the RAG.

## Used by

- `pt:journey/guideline-change-adoption`, "Bringing the ontology into line with a new or changed guideline", stage 1, Notice of the guideline change. The specification and contract are written for this journey.
- Also, in the graphs: `tech:journey/product-ontology-guideline-revision` (stage 2) and `mgmt:journey/product-ontology-guideline-approval` (stage 1).

## Specification

[`../specifications/product-ontology-guideline-drafting.feature`](../specifications/product-ontology-guideline-drafting.feature)

## Contract

[`../contracts/product-ontology-guideline-drafting.md`](../contracts/product-ontology-guideline-drafting.md) (draft). No cross-domain contract: no context-map row carries a guideline from Ontology engineering methods to Standards or to the Product Teams (Open questions 1 and 5).

## Personal data

None. Guidelines are rules for every product ontology; a draft names no person.

## Open questions

1. **Route to Standards.** Settled 7 December 2026 (Architecture & Standards 4): through Technical standards, which submits the draft (Exceptions). Decided 9 December 2026 (`FINAL-SET.md` tech-043): `tech:capability/standards-proposal-drafting` is the capability that submits product ontology guideline proposals, with this capability handing its draft to it, and the context-map row Ontology engineering methods to Technical standards (customer-supplier) is drawn in the Technical map only. Decided 10 December 2026 (open-register-2 `FINAL-SET.md` tech2-047): the direct `relates_to` `mgmt:subdomain/standards` is removed; the route to Standards is the `precedes` edge to `standards-proposal-drafting` (removal in the graph by the Technical steward).
2. **Hearing Product Teams first.** Settled (Product Ontology 18; Shared Operations 2): stewards are heard before the change goes to Standards, through the Technical Team's proposal assembled and submitted by `tech:capability/standards-proposal-drafting` (code there `tech.not-ready.binding-teams-not-heard`, tech2-034). `tech.undecided.standards-consultation-before-submission` is no longer cited by this capability (open-register-2 `CONFIRMATIONS.md` point 15). The gap at stage 2 of `mgmt:journey/product-ontology-guideline-approval` is Management's to update.
3. **A draft left Proposed.** Standards may leave a guideline "Proposed with reasons" (outcome, `mgmt:journey/product-ontology-guideline-approval`); settled 10 December 2026 (third open register, tech3-046): redrafted as a new version through the same route, answering each recorded reason, no limit (Exceptions). `tech.undecided.standard-proposal-resubmission-after-decline` is no longer cited here; a change put forward again without answering each reason is declined with `tech.declined.resubmission-without-response-to-reasons`.
4. **Retiring a guideline.** Settled 10 December 2026 (second confirmation cycle, Q-126): a guideline's retirement is drafted here, as a change whose content is withdrawal, and follows the route of any change (Exceptions). `tech.undecided.guideline-retirement-drafting-not-defined` is no longer cited and retires with no replacement (Technical steward).
5. **What reaches the Product Teams with an approved change.** *Proposed* above: the case for change and each rule's source. The row "ontology methods, coaching" carries methods, not guidelines; approved guidelines reach teams through Standards' publication. Whether anything goes from here directly is not recorded.
6. **Security and privacy policies.** Stage 3 of the revision journey incorporates them after drafting; whether a draft is put forward before or after that stage is not recorded.
7. **Role question, parked:** who holds the Ontology methodologist role belongs in the Management domain map's open questions.
