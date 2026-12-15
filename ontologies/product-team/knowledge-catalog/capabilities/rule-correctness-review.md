---
id: pt:catalog/capability/rule-correctness-review
status: accepted
steward: pt:role/catalog-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/rule-correctness-review]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - pt:catalog/policy/domain-agents-propose-stewards-decide
  - pt:catalog/capability/catalog-error-correction
  - pt:catalog/contract/catalog-error-correction
  - pt:catalog/contract/evidence-handoff
  - pt:catalog/contract/support-issue-pattern-capture
  - pt:catalog/contract/catalog-version-history
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 13)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-006)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-007)
---

# Rule correctness review

The team can review an approved rule against practitioner evidence and real cases, using the Technical Team's method, to confirm it is right in practice and not only consistent with the rest of the catalog (graph description, meaning unchanged).

## Where it sits

Subdomain **Catalog stewardship & change control**, in the Product Team's **Product Ontology** domain (`pt:subdomain/catalog-stewardship-change-control`): "The authoritative catalog: approving meaning, updating it before behavior changes, and tracing the impact. Also reviewing that a rule is right, using the Technical Team's method" (Product Team domain map). The subdomain says where the responsibility sits; it does not act.

Recorded decision (Product Team domain map, Decisions from review, "Where does the method for checking that an ontology rule is right, not only consistent, come from?"): "The method is supplied from the Technical Team's **Ontology quality & validation tooling**. The review itself sits in the Product Team's **Catalog stewardship & change control**."

The graph relates the capability to two other subdomains:

- **Knowledge acquisition & practitioner research** (Product Team, same domain): "source of practitioner evidence to check the rule against". Context-map row "evidence": "Evidence becomes approved knowledge only through the catalog". Inside one domain the subdomains share a model.
- **Ontology quality & validation tooling** (Technical Team): "source of the method for checking that a rule is right, and of the consistency checks". Context-map rows "The method for checking that a rule is right" and "ontology validation tooling", both into the Product Team. The method is a service the Technical Team supplies, not an approval gate.

## Roles

- **Accountable:** Catalog steward (`pt:role/catalog-steward`).
- **Contributing:** Practitioner researcher (`pt:role/practitioner-researcher`), "Practitioner evidence and real cases to test the rule against"; Domain modeler (`pt:role/domain-modeler`), "Fit of the rule with the domain model".
- **In the journeys:** at stage 2 of `pt:journey/catalog-error-correction` the same three roles; at stage 3 of `pt:journey/defect-resolution` the Catalog steward with the Product engineer (`pt:role/product-engineer`).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Judging whether a rule is right in practice needs a person weighing real cases and practitioners' views; AI gathers and compares the evidence."

## Starts when

- A rule review, incident, support question or customer dispute suggests that an approved catalog entry is wrong (`pt:journey/catalog-error-correction`, trigger and stage 1, "Report of the suspected error"; confirmation at stage 2, "Confirmation against evidence"). Written for this journey.
- A review is due, or a rule is flagged by coverage or freshness measures (`pt:journey/rule-correctness-review`, trigger; review at stage 3). What selects a rule for review is not decided (journey gap on stage 1).
- A product defect may lie in the catalog rather than the code (`pt:journey/defect-resolution`, stage 3).
- A source is withdrawn and an accepted catalog entry cites evidence handed over from it (open register pt-006): the entry goes to this review. The evidence itself is not changed; the entry changes only through the normal approval and version route, by team consensus where meaning changes.

## Ends when

Each reviewed rule has one outcome, judged by the Catalog steward: it is **confirmed**, or it is found wrong and **passed to Catalog error correction**, or it is **passed to remodeling** of the domain (`pt:journey/rule-correctness-review`, outcome: "Each reviewed rule is confirmed, or passed to error correction or remodeling"). The names of the three outcomes are *Proposed*.

Correcting the entry (Catalog error correction), establishing when a wrong version was in force (Catalog version history) and reworking the domain model are done where they sit, not here.

## Exceptions

Settled by a source:

- **Consistent is not right.** A rule is not confirmed only because it is consistent with the rest of the catalog (graph description, "not only consistent"; recorded decision above; Product Team glossary, "Validation tooling": it "does not say whether a rule is right in practice").
- **AI does not judge.** AI gathers and compares the evidence; the outcome is a person's judgement (graph mode reason; [domain agents propose, stewards decide](../policies/domain-agents-propose-stewards-decide.md), point 2).
- **The review changes no meaning.** It corrects, approves and removes nothing in the approved catalog; a rule found wrong is corrected in Catalog error correction, which requires that the entry "has been found wrong" (`pt:catalog/contract/catalog-error-correction`, precondition 2).
- **Evidence stays evidence.** Practitioner findings and cases used in a review do not become rules through it ([evidence becomes approved knowledge only through the catalog](../policies/evidence-becomes-knowledge-only-through-the-catalog.md), points 1 to 3).
- **Only approved rules.** The capability reviews "an approved rule" (graph description). A draft or proposal is judged in Meaning approval.

Decided 7 December 2026 (steward survey):

- The rule correctness review method from Ontology quality & validation tooling (`tech:capability/rule-correctness-review-method`) governs a review; the rule correction method is optional coaching; rules due for review are picked by the method's criteria; the team may review without the method and records that it did (Product Ontology 12).
- A rule that cannot be put right without remodeling goes in as a scope change through Product roadmap & improvement (Product Ontology 13).

Decided 10 December 2026 (third open register; P-61 and P-67 are policy content, `status: draft`):

- A rule is selected for review when a signal points at it, when it carries high risk (money, legal duties, personal data, customer outcome), or when it is 12 months old; the 12 months rests on no law or source (P-61).
- Every outcome, including a confirmation, is a review entry in the rule's Domain Decision Record in Model decision record, with the date, the method version or "reviewed without the method", and the outcome (pt3-043.15).
- Evidence holding a person's details is de-identified first (names, contacts and account ids removed); where that is impossible, it is used only after a privacy impact check and with access restricted to the review (P-67, Business Support's privacy policy text).

Not settled; each is an open question:

- How a defect reaches the review from Product engineering (4). A suspected error from Customer support travels on row 134, widened (fourth open register, pt4-062). It is sent by `pt:operation/support-issue-pattern-capture/issue-suspected-catalog-error` (Proposal), de-identified per P-67, and received here as a signal (guarantee 9, P-61; fifth open register, pt5-055).

## Rules it depends on

- [Evidence becomes approved knowledge only through the catalog](../policies/evidence-becomes-knowledge-only-through-the-catalog.md) (Product Team, draft, application policy).
- [Domain agents propose; human stewards decide meaning](../policies/domain-agents-propose-stewards-decide.md) (Product Team, draft, application policy).
- Product Team domain map, Decisions from review: the method from the Technical Team, the review in this subdomain. No catalog entry restates it; no new policy is written here.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/catalog-error-correction`, Correcting a wrong catalog entry | 2, Confirmation against evidence (written for this one) |
| `pt:journey/rule-correctness-review`, Reviewing that approved rules are right in practice | 3, Review against the method |
| `pt:journey/defect-resolution`, Fixing a product defect | 3, Check whether the catalog or the code is wrong |

The second journey was read for its trigger and outcome; the third only for its stage name (Open questions, 9).

## Specification

[`../specifications/rule-correctness-review.feature`](../specifications/rule-correctness-review.feature)

## Contract

[`../contracts/rule-correctness-review.md`](../contracts/rule-correctness-review.md) (draft)

## Open questions

1. **Which method at stage 2.** The domain-map decision supplies the method from **Ontology quality & validation tooling**, where `tech:capability/rule-correctness-review-method` sits and which `pt:journey/rule-correctness-review` uses; stage 2 of `pt:journey/catalog-error-correction` uses instead `tech:capability/ontology-rule-correction-method`, in **Ontology engineering methods** ("the method for correcting a catalog or graph entry found to be wrong"). *Decided* (Product Ontology 12): the review method governs; the correction method is optional coaching. *Decided 9 December 2026 (open register pt-007):* the optional use of `tech:capability/ontology-rule-correction-method` moves from stage 2 to stage 5, "Correction of the entry", of `pt:journey/catalog-error-correction` (`props.optional: true`, no new node); stage 2 keeps this capability as its required review.
2. **What selects a rule for review.** *Decided* (Product Ontology 12): the method's criteria. *Decided* (third open register, P-61, 10 December 2026): a signal, high risk or 12 months since the last review (contract guarantee 9).
3. **Where the outcome is recorded.** `pt:journey/rule-correctness-review` records it at stage 4 in Catalog version history and Model decision record, but Catalog version history records only approved meaning (`pt:catalog/contract/catalog-version-history`, guarantee 6); where a confirmation, which changes no meaning, is recorded was not defined. *Decided* (third open register, pt3-043.15, 10 December 2026): as a review entry in the rule's Domain Decision Record in Model decision record (contract guarantee 10); a change of meaning goes on through Catalog change control and Catalog version history.
4. **No row from Customer support or Product engineering.** A suspected error reported by Customer support (stage 1 of `pt:journey/catalog-error-correction`) and a defect from Product engineering (stage 3 of `pt:journey/defect-resolution`) reach this subdomain on no context-map row (`pt:catalog/contract/support-issue-pattern-capture`, open question 1). *Decided for Customer support (fourth open register, pt4-062, 11 December 2026):* row 134 is widened to "Recurring questions the approved catalog does not answer, and suspected catalog errors", and `pt.undecided.support-patterns-to-catalog-handover-not-agreed` retires with no replacement. Still open for Product engineering.
5. **Personal data in the evidence.** A customer's question, an incident's details or a practitioner's account may hold personal data; whether the review may hold any, and where it is kept, was not defined. Practitioner findings are recorded "without practitioners' personal details" (Product Team glossary, "Findings"). *Decided* (third open register, P-67, 10 December 2026): de-identify first; where impossible, a privacy impact check and restricted access for the review only (contract guarantee 11). The rule text is Business Support's privacy policy, still to be written there. No law is stated.
6. **Remodeling's entry point.** *Decided* (Product Ontology 13): the rule goes in as a scope change through Product roadmap & improvement, where *Remodeling the domain for a change of scope* starts. No context-map row carries it there yet.
7. **Who judges.** The Catalog steward is the accountable role; whether the team, or the Domain modeler for the rule's fit with the model, shares the judgement is not recorded.
8. **The roles are candidates.** Who holds "Catalog steward" is a role question, parked in the Management domain map's open questions.
9. **The other journeys** were not examined beyond their stage names, trigger and outcome.
10. **No law is stated.** Whether any US federal or state law (states not listed) or Canadian law requires a business to check that rules its product applies are right has no source in the RAG.
