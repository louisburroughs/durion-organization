---
id: pt:catalog/contract/rule-correctness-review
status: accepted
steward: pt:role/catalog-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/rule-correctness-review
graph_nodes: [pt:capability/rule-correctness-review]
sources:
  - pt:catalog/capability/rule-correctness-review
  - pt:catalog/specification/rule-correctness-review
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - pt:catalog/policy/domain-agents-propose-stewards-decide
  - pt:catalog/contract/catalog-error-correction
  - pt:catalog/contract/evidence-handoff
  - pt:catalog/contract/support-issue-pattern-capture
  - pt:catalog/contract/catalog-version-history
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 13)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-006)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-007)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-006)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-043.14, pt3-043.15, P-61, P-67)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-062)
---

# Rule correctness review: capability contract

Promises the team, and Catalog error correction in the same subdomain, that an approved rule under review ends with one outcome a person has judged against practitioner evidence and real cases, using the Technical Team's method: confirmed, passed to Catalog error correction, or passed to remodeling; and that the review itself changes no approved meaning. It sits in **Catalog stewardship & change control** (Product Team, Product Ontology). Written for `pt:journey/catalog-error-correction`, stage 2. The names "review outcome", "confirmed", "passed to error correction" and "passed to remodeling", and the grouping of inputs and outputs, are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The rule under review | An approved policy, invariant, state model or term of the product's catalog | Catalog stewardship & change control | no | always |
| Why the rule is reviewed | A suspected error (from a rule review, incident, support question or customer dispute), a flag from coverage or freshness measures, a due review, or a defect that may lie in the catalog | Catalog steward. From Customer support, a suspected catalog error travels on the row "Recurring questions the approved catalog does not answer, and suspected catalog errors", as widened (Product Ontology 11; fourth open register, pt4-062). It is sent by `pt:operation/support-issue-pattern-capture/issue-suspected-catalog-error` (Proposal), de-identified per P-67, and received here as a signal (guarantee 9, P-61; fifth open register, pt5-055). *Proposed:* From Product engineering no context-map row carries it (open question 4) | A support question or an incident report may hold a customer's details, held in Customer support or SRE; de-identified before review (guarantee 11) | always |
| Practitioner evidence and real cases | Findings of practitioner research and RAG sources, each with its provenance, and cases where the rule applied | Knowledge acquisition & practitioner research (row "evidence"; Evidence handoff, `pt:capability/evidence-handoff`); Practitioner researcher | May hold personal data at source; de-identified before review, or used under a privacy impact check with restricted access (guarantee 11) | always |
| The method for checking that a rule is right | How to check that a rule is right in practice, not only consistent | Ontology quality & validation tooling, Technical Team (row "The method for checking that a rule is right"): the rule correctness review method governs; the rule correction method is optional coaching (Product Ontology 12) | no | when the team uses it; a review without it is recorded as such (Product Ontology 12) |
| Consistency checks | Whether the rule is consistent with the rest of the catalog | Ontology quality & validation tooling, Technical Team (row "ontology validation tooling"), run by the team | no | when available; never enough on its own (guarantee 3) |
| The rule's fit with the domain model | How the rule sits in the agreed domain model | Domain modeler (graph contributing edge) | no | always |
| The Catalog steward's judgement | Confirmed, found wrong, or to be remodeled | Catalog steward | no: the judging role is recorded by role id, never by a person's name (R-39, 10 December 2026; `pt:catalog/contract/catalog-version-history`, guarantee 10) | always, before an outcome stands |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The comparison of evidence with the rule | How the evidence and cases agree or disagree with the rule, prepared by AI | Catalog steward | no, once de-identified; otherwise restricted to the review (guarantee 11) |
| The review outcome | That the rule is confirmed, found wrong, or to be remodeled, with the date and the method version or "reviewed without the method" | Catalog steward; recorded as a review entry in the rule's Domain Decision Record in Model decision record (`pt:capability/model-decision-record`; guarantee 10) | no |
| The rule found wrong, with the evidence | The finding that an approved entry is wrong and what shows it | Catalog stewardship & change control (Catalog error correction, `pt:capability/catalog-error-correction`); *Proposed:* Product engineer at stage 3 of `pt:journey/defect-resolution` (no row, open question 4) | no, once de-identified (guarantee 11) |
| The rule to be remodeled, with the evidence | The finding that the rule cannot be put right without remodeling the domain | Product roadmap & improvement (`pt:subdomain/product-roadmap-improvement`), as a scope change that then reaches Domain modeling & context mapping (Product Ontology 13), on the row "A rule needing remodeling, as a scope change"; no cross-domain contract is written for it | no, once de-identified (guarantee 11) |

Added 9 December 2026 (open register pt-006): an accepted catalog entry that cites evidence handed over from a withdrawn source is passed to this review (route from `pt:catalog/contract/evidence-handoff`, guarantee 8); the review changes no meaning, and any change goes through the normal approval and version route.

## Preconditions

1. The rule is part of the approved catalog (graph description, "an approved rule"; entry, Exceptions; Background of the specification).
2. A reason for the review is stated: a suspected error, a flag from coverage or freshness measures, a due review or a defect (`pt:journey/catalog-error-correction`, trigger and stage 1; `pt:journey/rule-correctness-review`, trigger; `pt:journey/defect-resolution`, stage 3). A rule is selected for a due review by the criteria of the Technical Team's rule correctness review method (Product Ontology 12): it is reviewed when a signal points at it, when it carries high risk (money, legal duties, personal data, customer outcome), or when it is 12 months old (guarantee 9).
3. Practitioner evidence and real cases are held to review the rule against, each with its provenance (Background; graph description; `pt:catalog/contract/evidence-handoff`, guarantee 1).
4. The review is done with the Technical Team's rule correctness review method, or the team records that it reviewed without it (scenario "A review without the Technical method is recorded as such"; Product Ontology 12).

## Guarantees

1. Each reviewed rule ends with one outcome judged by the Catalog steward: confirmed, passed to Catalog error correction, or passed to remodeling of the domain (scenarios "A rule found right in practice is confirmed", "A rule found wrong in practice is passed to Catalog error correction" and "A rule that cannot be put right without remodeling is passed to remodeling"; `pt:journey/rule-correctness-review`, outcome).
2. AI gathers and compares the evidence and cases; no outcome stands until the Catalog steward has judged it (scenario "AI compares the evidence and the Catalog steward judges"; graph mode reason; `pt:catalog/policy/domain-agents-propose-stewards-decide`, point 2).
3. A rule is not confirmed on its consistency with the rest of the catalog alone (scenario "Consistency with the rest of the catalog is not enough to confirm a rule"; graph description; Product Team domain map, Decisions from review).
4. The review corrects, approves and removes nothing in the approved catalog or the domain model; a confirmed rule leaves the catalog unchanged (scenarios "A rule found right in practice is confirmed", "A rule found wrong in practice is passed to Catalog error correction" and "A rule that cannot be put right without remodeling is passed to remodeling"; `pt:catalog/contract/catalog-error-correction`, precondition 2).
5. A rule found wrong or to be remodeled is passed on with the evidence that shows it (scenarios "A rule found wrong in practice is passed to Catalog error correction" and "A rule that cannot be put right without remodeling is passed to remodeling").
6. The evidence and the comparison are not treated as a rule of the product (scenario "AI compares the evidence and the Catalog steward judges"; `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`, points 1 to 3).
7. A review done without the Technical Team's method is not held back; that it was done without the method is recorded with its outcome (scenario "A review without the Technical method is recorded as such"; Product Ontology 12).
8. A rule to be remodeled goes in as a scope change through Product roadmap & improvement (scenario "A rule that cannot be put right without remodeling is passed to remodeling"; Product Ontology 13).
9. A rule is selected for review when a signal points at it (for example a recurring support question, an incident, a defect or a practitioner's account), when it carries high risk (its error would affect money, legal duties, personal data or a customer's outcome), or when it is 12 months old. A suspected catalog error that Customer support passes on the row "Recurring questions the approved catalog does not answer, and suspected catalog errors" is such a signal (fourth open register, pt4-062). The 12 months rests on no law or source; it is The Board's accepted figure (scenario "A rule is selected for review by signal, risk or age"; third open register, P-61, pt3-066, 10 December 2026, `status: draft`). A team reviewing without the method records which of these it used (Product Ontology 12).
10. Every review outcome, including a confirmation that changes no meaning, is added as a review entry to the rule's Domain Decision Record in Model decision record, with the date, the method version or "reviewed without the method", and the outcome; a change of meaning goes on through Catalog change control and Catalog version history as usual (scenario "A review outcome is recorded in the rule's Domain Decision Record"; third open register, pt3-043.15, 10 December 2026; Product Ontology 3 and 12). The entry holds no personal detail.
11. Evidence holding a person's details is de-identified before review: names, contacts and account ids are removed. Where that is impossible, the evidence is used only after a privacy impact check (`bss:capability/data-protection-impact-checks`) and with access restricted to the review (scenario "Evidence holding a person's details is de-identified before review"; third open register, P-67, pt3-044 and pt3-043.14, 10 December 2026, `status: draft`). The rule text belongs to Business Support's privacy policy, which teams accept as it is; practitioner evidence is pseudonymous already (Product Ontology 4).

## Error behaviour

Codes marked (new) are reported in the run's notes for `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A review is asked for something that is not part of the approved catalog | `pt.not-permitted.correctness-review-only-of-approved-rules` (new) | Nothing is reviewed (precondition 1) | Take a draft or proposal to Meaning approval |
| A review is asked with no reason stated | `pt.not-ready.rule-review-reason-not-stated` (new) | Nothing is reviewed (precondition 2) | State the suspected error, flag, due review or defect |
| No practitioner evidence or real cases are held to review the rule against | `pt.not-ready.rule-review-evidence-not-held` (new) | No outcome is judged (precondition 3) | Have evidence gathered (Practitioner interviews and observation, Evidence handoff) |
| The Technical Team's method is not available | `pt.provider-unavailable.rule-correctness-method-unavailable` (new) | The review may go on without it, recorded as such (guarantee 7) | Ask Ontology quality & validation tooling for the method, or review without it and record that |
| A rule is to be confirmed on consistency checks alone | `pt.not-permitted.consistency-is-not-correctness` (new) | The rule is not confirmed (guarantee 3) | Weigh the practitioner evidence and real cases |
| An outcome is to stand or be passed on and the Catalog steward has not judged it | `pt.not-ready.rule-review-outcome-not-judged` (new) | No outcome stands and nothing is passed on (guarantee 2) | Take the comparison to the Catalog steward |
| The review is asked to correct, approve or remove an entry, or to change the domain model | `pt.not-permitted.rule-review-changes-no-meaning` (new) | Nothing is changed (guarantee 4) | Take it to Catalog error correction, Meaning approval or Domain modeling & context mapping |
| The evidence or comparison is to be used as a rule of the product | `pt.not-permitted.research-finding-is-not-a-rule` (existing) | Nothing is treated as a rule (guarantee 6) | Take it to the catalog through Evidence handoff and Meaning approval |
| *Proposed.* A review or its outcome is looked for and none exists | `pt.not-found.rule-review-not-found` (new) | Nothing is changed | Check which rule and review are meant |
| Evidence holding a person's details is to be used and it has not been de-identified, and no privacy impact check with restricted access is on record | `pt.not-ready.rule-review-evidence-not-de-identified` (*new*, to be added) | The evidence is not used (guarantee 11) | De-identify it, or have the privacy impact check done and access restricted |

## Rules enforced

- `pt:catalog/policy/domain-agents-propose-stewards-decide`: guarantee 2 (AI compares; the Catalog steward judges).
- `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`: guarantee 6 and the error on using evidence as a rule.
- Guarantee 9 (P-61) and guarantee 11 (P-67, Business Support's privacy policy text, not yet in its catalog) are The Board's policy answers of 10 December 2026, recorded `status: draft`; guarantee 10 rests on pt3-043.15.
- Preconditions 1 to 4 and guarantees 1, 3, 4 and 5 rest on the accepted entry, the decided scenarios, the journeys and the Product Team domain map's decision on the method, not on a catalog rule.

## Related capabilities

Edges to capabilities of `pt:journey/catalog-error-correction` only. All six are typed edges in the Product Team graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/support-issue-pattern-capture` | precedes | `pt:capability/rule-correctness-review` | Stage 1 before stage 2; order only. The suspected error travels on the row "Recurring questions the approved catalog does not answer, and suspected catalog errors" (pt4-062) |
| `pt:capability/incident-intake-and-reporting` | precedes | `pt:capability/rule-correctness-review` | Stage 1 before stage 2; order only, as above |
| `pt:capability/rule-correctness-review` | precedes | `tech:capability/ontology-rule-correction-method` | Stage 2 before stage 5 of `pt:journey/catalog-error-correction`; order only, the method is optional. Decided 10 December 2026 (open register 2, pt2-006; basis FINAL-SET pt-007 and `tech:catalog/contract/ontology-rule-correction-method`). It replaces the earlier `parallel_with`, withdrawn 9 December 2026 (open register pt-007) |
| `pt:capability/rule-correctness-review` | requires | `tech:capability/rule-correctness-review-method` | The method that governs the review (Product Ontology 12) |
| `pt:capability/rule-correctness-review` | precedes | `pt:capability/catalog-version-history` | Stage 2 before stage 3: when the error was in force is established once it is confirmed |
| `pt:capability/rule-correctness-review` | triggers | `pt:capability/catalog-error-correction` | A rule found wrong is passed to error correction (`pt:journey/rule-correctness-review`, outcome; guarantee 5). Not `requires`: in `pt:journey/ai-agent-misbehaviour` the finding comes from finding the cause, not from this review |

## Links

- Capability entry: [`../capabilities/rule-correctness-review.md`](../capabilities/rule-correctness-review.md)
- Specification: [`../specifications/rule-correctness-review.feature`](../specifications/rule-correctness-review.feature)
- Rules: [`evidence-becomes-knowledge-only-through-the-catalog`](../policies/evidence-becomes-knowledge-only-through-the-catalog.md), [`domain-agents-propose-stewards-decide`](../policies/domain-agents-propose-stewards-decide.md)
- Decisions: Product Team domain map, Decisions from review, "Where does the method for checking that an ontology rule is right, not only consistent, come from?"; steward survey, Product Ontology 12 and 13 (`ontologies/product-team/domain-models/decisions-steward-survey.md`).
- Cross-domain contracts it relies on: [`ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling`](../../../technical/knowledge-catalog/contracts/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling.md) (consistency checks). The row "The method for checking that a rule is right" is carried by `tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-method-for-checking-that-a-rule-is-right`, owned by the Technical Team. No event is emitted here.

## Open questions

1. *Decided* (Product Ontology 12): the rule correctness review method governs; the rule correction method is optional coaching.
2. *Decided* (Product Ontology 12): the method's criteria select rules for a due review. *Decided* (third open register, P-61, 10 December 2026): what the criteria say (guarantee 9). `pt.undecided.rule-review-selection-not-defined` is not cited here; it is cited only by Technical files and is listed for retirement (fourth open register, pt4-021, work for the Technical agents and the steward).
3. *Decided* (third open register, pt3-043.15, 10 December 2026): in the rule's Domain Decision Record in Model decision record (guarantee 10). `pt.undecided.rule-review-outcome-record-not-defined` retires with no replacement here; it is cited only by Technical files and is listed for retirement (fourth open register, pt4-021).
4. *Decided for Customer support (fourth open register, pt4-062, 11 December 2026):* a suspected catalog error travels on the row "Recurring questions the approved catalog does not answer, and suspected catalog errors", widened to carry it; `pt.undecided.support-patterns-to-catalog-handover-not-agreed` retires here with no replacement. Still open: no context-map row carries a defect from Product engineering into Catalog stewardship & change control, or the outcome back to Product engineering.
5. *Decided* (third open register, P-67, 10 December 2026, recommended option accepted by The Board): de-identify first; where impossible, a privacy impact check and restricted access for the review only (guarantee 11). `pt.undecided.personal-data-in-rule-review-evidence` retires once Business Support's privacy policy carries the rule text (`bss-data-management-security`). Still open: no law is stated (US federal and state law, states not listed; Canada federal and provincial; no source in the RAG); P-67 is recorded without evidence.
6. *Decided* (Product Ontology 13): as a scope change through Product roadmap & improvement (guarantee 8); the row is drawn; no cross-domain contract is written for it.
7. Whether the Catalog steward judges alone, or the Domain modeler or the team shares the judgement.
