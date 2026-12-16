# Round 7 findings: tech-knowledge-engineering-a

Tool designs reviewed: 14. Operations: 54 (proposed 54). Events: 11 (proposed 3; other side 26, of which 6 rest on a missing or *Proposed* contract row). Other findings: 20.

No operation on this list is decided: each cites a *Proposed* term, a draft error code, a *Proposed* output row or an open question. No cited precondition or guarantee number is missing or renumbered, and no cited error code is retired or undefined. The access-capability descriptions for these 14 files were read and need no change.

Where a decided term names the approver, the row says so; that part is decided although the operation is proposed.

## Findings

| Operation, event or file id | Kind (1-6) | Source (file, row) | Proposal (why proposed, or exact old -> new text) |
|---|---|---|---|
| **adr-and-ddr-practice** | | | |
| adr-and-ddr-practice/propose-decision-record-practice | 1 | contract adr-and-ddr-practice, guarantees 2 and 3 | Proposed: guarantee 3 is *Proposed* (candidate mode) and guarantee 2 rests on rule 12, *Proposed*. |
| adr-and-ddr-practice/approve-decision-record-practice | 1 | same contract, preconditions 1 and 2, guarantee 3; errors.md | Proposed: preconditions 1 and 2 and guarantee 3 are *Proposed*; `tech.not-found.specification-method-draft-not-found` and `tech.undecided.specification-method-change-notice-not-defined` are draft; open question 3 (notice to teams). The approver rests on the mode. |
| adr-and-ddr-practice/decline-decision-record-practice | 1 | same contract, precondition 2, guarantee 3 | Proposed: both terms *Proposed*; two draft codes. |
| adr-and-ddr-practice/read-decision-record-practice | 1 | same contract, guarantees 2 and 3 | Proposed: guarantee 3 *Proposed*, guarantee 2 part; `tech.not-found.specification-method-not-found` draft. |
| tech:event/adr-and-ddr-practice/decision-record-practice-approved | 1 | contract specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates, Exposed | Proposed: the Exposed table has rows for the Gherkin practice, the contract method and the story-to-capability method, and none for the decision record practice. Adding the row is open (needs agreement from `pt-product-ontology`). |
| adr-and-ddr-practice/propose-decision-record-practice (input 2, note) | 3 | contract adr-and-ddr-practice, precondition 4 and open question 1 | "No context-map row carries the agreed link yet (contract open question 1)." -> "The link is carried on the row \"decision-record link (DDR to ADR)\" (Technical context map, section 1; contract precondition 4)." |
| adr-and-ddr-practice.yaml, open_questions[0] | 3 | same | "no context-map row carries the link yet (contract open question 1)." -> "the context-map row is \"decision-record link (DDR to ADR)\" (Technical context map, section 1; contract open question 1, settled)." |
| adr-and-ddr-practice/read-decision-record-practice (purpose) | 2 | contract guarantee 6; FINAL-SET.md tech-058 (the file's own comment line 1) | "Read the approved practice for recording ADRs and DDRs." -> "Read the approved DDR practice, with its link to ADR practice." (the practice offers no ADR method of its own). |
| permissions.yaml, tech:permission/adr-and-ddr-practice/propose-decision-record-practice (description) | 3 | contract guarantee 6; operation purpose | "Draft a new or revised practice for recording ADRs and DDRs, for the Specification practice coach to approve; a draft is offered to no team." -> "Draft a new or revised practice for recording DDRs, linked to ADR practice, for the Specification practice coach to approve; a draft is offered to no team." |
| permissions.yaml, tech:permission/adr-and-ddr-practice/read-decision-record-practice (description) | 3 | contract guarantee 6 | "Read the approved practice for recording architecture and domain decisions, to record a product's decisions." -> "Read the approved DDR practice and its link to ADR practice, to record a product's domain decisions." |
| **ai-assisted-interview-method** | | | |
| ai-assisted-interview-method/propose-interview-method | 1 | contract ai-assisted-interview-method, guarantee 4; errors.md | Proposed: guarantee 4 *Proposed* (candidate mode); three draft codes (`tech.not-found.research-safeguards-not-found`, `tech.undecided.consent-recording-not-defined`, `bss.undecided.privacy-jurisdictions-in-scope`); open questions 1, 2 and 5. |
| ai-assisted-interview-method/publish-interview-method | 1 | same contract, precondition 2, guarantee 4 | Proposed: both *Proposed*; two draft codes; open question 4 (notice of change). |
| ai-assisted-interview-method/read-interview-method | 1 | same contract, guarantee 4 | Proposed: guarantee 4 *Proposed*; `tech.not-found.interview-method-not-found` draft. |
| ai-assisted-interview-method/propose-interview-method (input 4, note) | 3 | contract open question 5 | "Piloting sits in Research method piloting, which has no contract (contract open question 5)." -> "Research method piloting has a contract; how its result reaches this method is still open (contract open question 5)." |
| ai-assisted-interview-method.yaml, open_questions[1] | 3 | contract open question 5 | "No operation takes in what a pilot showed: Research method piloting has no contract (contract open question 5)." -> "No operation takes in what a pilot showed: Research method piloting has a contract, but how its result reaches this method is open (contract open question 5)." |
| ai-assisted-interview-method/publish-interview-method (when_to_use) | 4 | CLAUDE.md, "Subdomains are not roles" | "and Domain agent methods can build interview agents on it." -> "and interview agents can be built on it in Domain agent methods." |
| **ambiguity-criteria-writing** | | | |
| ambiguity-criteria-writing/propose-ambiguity-criteria | 1 | contract ambiguity-criteria-writing, guarantee 1 | Proposed: it relies on the *Proposed* part of guarantee 1 (a drafted version goes nowhere). |
| ambiguity-criteria-writing/approve-ambiguity-criteria | 1 | same contract, guarantee 1; errors.md | Proposed: two draft codes (`tech.not-found.ambiguity-criteria-not-found`, `tech.not-ready.ambiguity-criteria-not-approved`). Decided part: the Ontology methodologist approves (precondition 1; contract open question 3; round 4a). |
| ambiguity-criteria-writing/decline-ambiguity-criteria | 1 | same contract, guarantee 1 | Proposed: the *Proposed* part of guarantee 1 (a declined version goes nowhere); two draft codes. |
| ambiguity-criteria-writing/read-ambiguity-criteria | 1 | errors.md | Proposed: two draft codes; the reader outside the two roles is "open". |
| ambiguity-criteria-writing.yaml, open_questions[0] | 3 | contract open question 1 (P-84) | "Kinds of ambiguity beyond the three named are not recorded (contract open question 1)." -> "Kinds of ambiguity beyond the six set by P-84, and whether \"two maps that disagree\" is one of them, are not recorded (contract open question 1)." |
| ambiguity-criteria-writing.yaml, open_questions[2] | 3 | technical permissions.yaml (the four permissions exist); errors.md (the codes exist, draft) | Remove "The permissions and error codes are new: the steward adds them with generate_tools.py and errors.md (notes of 9 December 2026)." It is done. |
| ambiguity-criteria-writing.yaml, realization_note | 3 | contract open question 3; round 4a | "Role and mode stay Proposals as tech-040 set them (CONFIRMATIONS.md point 28)." -> "The mode stays a Proposal as tech-040 set it (CONFIRMATIONS.md point 28); the role was accepted in round 4a." Needs agreement from `tech-architecture-standards` (the note is its Component sourcing proposal); the realization itself is not changed. |
| **capability-and-cross-domain-contract-method** | | | |
| capability-and-cross-domain-contract-method/propose-contract-method | 1 | contract capability-and-cross-domain-contract-method, guarantees 3 and 4 | Proposed: guarantee 4 *Proposed*, guarantee 3 part; open question 4 (the fourth input). |
| capability-and-cross-domain-contract-method/approve-contract-method | 1 | same contract, preconditions 1 and 2, guarantees 3 and 4 | Proposed: those terms; two draft codes; open question 3. |
| capability-and-cross-domain-contract-method/decline-contract-method | 1 | same contract, precondition 2, guarantee 4 | Proposed: both *Proposed*; two draft codes. |
| capability-and-cross-domain-contract-method/read-contract-method | 1 | same contract, guarantees 3 and 4 | Proposed: guarantee 4 *Proposed*, guarantee 3 part; `tech.not-found.specification-method-not-found` draft. |
| capability-and-cross-domain-contract-method/read-contract-method (open, open_note) | 3 | contract open question 1 (*Settled*; Product Development 3; open register 2, confirmation 16) | `open: true` -> `open: false`; "Contract open question 1: whether the template binds a team is not decided." -> "Settled: the template binds a team only once Standards approves it (Product Development 3; open register 2, confirmation 16; contract open question 1)." |
| capability-and-cross-domain-contract-method.yaml, open_questions[0] | 3 | same | "Whether the template binds a team is not decided (contract open question 1)." -> "Settled: the template binds a team only once Standards approves it (contract open question 1)." |
| **domain-modeling-and-context-mapping-method** | | | |
| domain-modeling-and-context-mapping-method/propose-method-revision | 1 | contract domain-modeling-and-context-mapping-method, guarantee 2 | Proposed: guarantee 2 *Proposed* (candidate mode). |
| domain-modeling-and-context-mapping-method/publish-method | 1 | same contract, guarantee 2; errors.md | Proposed: guarantee 2 *Proposed*; `tech.not-ready.ontology-method-not-set` draft. Decided parts: a person holding the Ontology methodologist role sets the method (precondition 1), and teams learn of it from the event only (guarantee 9, Q-126). |
| domain-modeling-and-context-mapping-method/read-method | 1 | same contract, guarantee 2 | Proposed: guarantee 2 *Proposed*; `tech.not-found.ontology-method-not-found` draft. |
| **gherkin-acceptance-criteria-method** | | | |
| gherkin-acceptance-criteria-method/propose-gherkin-practice | 1 | contract gherkin-acceptance-criteria-method, guarantee 2 | Proposed: guarantee 2 *Proposed*; open question 3. |
| gherkin-acceptance-criteria-method/approve-gherkin-practice | 1 | same contract, preconditions 1 and 2, guarantee 2 | Proposed: those terms; two draft codes; open question 1. |
| gherkin-acceptance-criteria-method/decline-gherkin-practice | 1 | same contract, precondition 2, guarantee 3 | Proposed: both *Proposed*; two draft codes. |
| gherkin-acceptance-criteria-method/read-gherkin-practice | 1 | same contract, guarantees 2 and 3 | Proposed: both *Proposed*; one draft code. |
| **knowledge-graph-and-catalog-method** | | | |
| knowledge-graph-and-catalog-method/propose-method-revision | 1 | contract knowledge-graph-and-catalog-method, preconditions 3 and 4, guarantee 1 | Proposed: preconditions 3 and 4 *Proposed*, guarantee 1 part; two draft codes; open questions 1 and 2. |
| knowledge-graph-and-catalog-method/approve-method-revision | 1 | same contract, guarantees 1 and 4 | Proposed: guarantee 4 *Proposed*, guarantee 1 part; one draft code. Decided part: the Ontology methodologist approves a revision (precondition 1). |
| knowledge-graph-and-catalog-method/decline-method-revision | 1 | same contract, guarantee 1 | Proposed: the *Proposed* part of guarantee 1; two draft codes. |
| knowledge-graph-and-catalog-method/read-method | 1 | same contract, guarantees 1 and 4 | Proposed: guarantee 4 *Proposed*, guarantee 1 part; two draft codes. |
| tech:event/knowledge-graph-and-catalog-method/method-version-approved (fact) | 3 | contract ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching, Exposed row 2 | Decided. The fact is worded "The approved method"; the row is "The knowledge graph and catalog method". "The approved method" -> "The knowledge graph and catalog method", in this file and in the consuming `ontologies/product-team/tools/operations/knowledge-graph-authoring.yaml` (needs agreement from `pt-product-ontology`). |
| **model-adoption-record** | | | |
| model-adoption-record/record-adoption | 1 | contract model-adoption-record, guarantee 1; errors.md | Proposed: guarantee 1 part; `tech.undecided.registered-model-versioning-not-defined` draft; open questions 2 and 3. |
| model-adoption-record/record-shared-non-adoption | 1 | same contract, Outputs, row "A recorded decision not to adopt" | Proposed: its only output is a *Proposed* row (the pre-check does not see output rows). Decided parts: precondition 1, guarantees 4 and 6, and that it exists (Knowledge Engineering 6; tech2-022). |
| model-adoption-record/list-recorded-adopters | 1 | same contract, open question 6 | Proposed: `open: true`, readers outside the registry. Its terms (preconditions 1 and 4, guarantee 5) and its code are decided. |
| model-adoption-record/read-adoption | 1 | same contract, guarantee 1; errors.md | Proposed: guarantee 1 part; `tech.not-found.model-adoption-not-found` draft; open question 6. |
| model-adoption-record.yaml, open_questions[3] | 3 | technical permissions.yaml, `tech:permission/model-adoption-record/record-shared-non-adoption` exists | Remove "; its permission is added when permissions.yaml and access-capabilities.yaml are next assembled (generate_tools.py)". |
| model-adoption-record.yaml, open_questions[5] | 3 | BRIEF.md, flag review | "No review of the personal-data flags by Data Management & Security has been done" goes out of date with this round's flag review. Open: the new text depends on what `bss-data-management-security` finds. |
| **model-reuse-compatibility-assessment** | | | |
| model-reuse-compatibility-assessment/check-meaning-differences | 1 | contract model-reuse-compatibility-assessment, preconditions 2 and 3 | Proposed: precondition 3 *Proposed*, precondition 2 part; two draft codes; open question 1. |
| model-reuse-compatibility-assessment/record-compatibility-judgement | 1 | same contract, precondition 2; errors.md | Proposed: precondition 2 part; three draft codes; open questions 2 and 3. |
| model-reuse-compatibility-assessment/read-compatibility-judgement | 1 | errors.md; same contract, open question 3 | Proposed: `tech.not-found.compatibility-judgement-not-found` draft; where the judgement is kept is open. |
| model-reuse-compatibility-assessment/publish-compatibility-method | 1 | same contract, precondition 3 | Proposed: precondition 3 *Proposed*; one draft code; open question 1. |
| **ontology-consistency-checking** | | | |
| ontology-consistency-checking/publish-consistency-checks | 1 | contract ontology-consistency-checking, precondition 3 | Proposed: precondition 3 *Proposed*; two draft codes; open question 1. |
| ontology-consistency-checking/read-consistency-checks | 1 | errors.md | Proposed: `tech.not-ready.consistency-checks-not-published` draft. Its terms (precondition 1, guarantee 5) are decided. |
| ontology-consistency-checking/check-ontology-consistency | 1 | same contract, precondition 4 | Proposed: precondition 4 *Proposed*; six draft codes; open questions 1, 3, 5 and 6. |
| ontology-consistency-checking/check-meaning-contradictions | 1 | errors.md; same contract, open question 4 | Proposed: four draft codes; the limits of unattended flagging are not set. |
| tech:event/ontology-consistency-checking/consistency-checks-available | 1 | contract ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling, Exposed row 1 | Proposed: the row's "When it is available" is *Proposed* (capability precondition 3 is open until the quality criteria are set). |
| **ontology-coverage-measurement** | | | |
| ontology-coverage-measurement/record-coverage-measurement | 1 | contract ontology-coverage-measurement, guarantee 3 | Proposed: guarantee 3 *Proposed* (candidate mode); three draft codes; open questions 1, 3 and 5. The review after the effect rests on the mode. |
| ontology-coverage-measurement/read-coverage-measurement | 1 | same contract, guarantee 3 | Proposed: guarantee 3 *Proposed*; three draft codes; open questions 5 and 6. |
| ontology-coverage-measurement/publish-coverage-tooling | 1 | errors.md; the operation's open_note | Proposed: `tech.not-ready.coverage-tooling-not-validated` draft; whether offering waits for a person rests on the mode. Its terms (precondition 4, guarantee 5) are decided. |
| ontology-coverage-measurement/list-offered-coverage-tooling | 1 | errors.md | Proposed: `tech.not-found.ontology-validation-tooling-not-offered` draft. |
| ontology-coverage-measurement/record-coverage-measurement (when_not_to_use) | 2 | same contract, guarantee 8 and open question 2 (FINAL-SET.md tech-053) | "but for a trial with no product catalog it is not defined." -> "and a trial transfer or a pattern on a sample application has no product catalog, so its result is marked \"ontology check missing\" and is not shown as preserving the ontology (FINAL-SET.md tech-053)." |
| ontology-coverage-measurement/record-coverage-measurement (open_note) | 3 | same | "Contract open questions 1, 2, 3 and 5: the coverage definition's content, preservation after a trial transfer, the limits of the comparison and the migration journey's routes." -> "Contract open questions 1, 3 and 5: the coverage definition's content, the limits of the comparison and the migration journey's routes. Preservation after a trial transfer is settled (FINAL-SET.md tech-053; contract guarantee 8)." |
| **ontology-freshness-measurement** | | | |
| ontology-freshness-measurement/check-ontology-freshness | 1 | contract ontology-freshness-measurement, preconditions 1 and 2, guarantee 1 | Proposed: all three *Proposed*; four draft codes; open questions 1, 4 and 6. |
| ontology-freshness-measurement/publish-freshness-tooling | 1 | errors.md; same contract, open questions 1 and 7 | Proposed: two draft codes; the criteria and the route from validation are open. |
| ontology-freshness-measurement/list-offered-freshness-tooling | 1 | errors.md | Proposed: `tech.not-found.ontology-validation-tooling-not-offered` draft. |
| tech:event/ontology-freshness-measurement/freshness-tooling-offered | 1 | contract ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling, Exposed row 3 | Proposed: the row's kind of fact is *Proposed*. |
| **ontology-method-coaching** | | | |
| ontology-method-coaching/record-coaching-engagement | 1 | contract ontology-method-coaching, precondition 1 | Proposed: precondition 1 part (intake); `tech.undecided.coaching-request-intake-not-defined` draft. |
| ontology-method-coaching/read-method-guidance | 1 | errors.md; same contract, open question 3 | Proposed: `tech.undecided.unattended-method-answer-limits-not-set` draft; the limits of unattended answers are open. |
| ontology-method-coaching/record-method-lesson | 1 | errors.md; same contract, open question 2 | Proposed: two draft codes; what a lesson may hold is open. |
| ontology-method-coaching/read-coaching-engagement | 1 | errors.md | Proposed: `tech.not-found.coaching-engagement-not-found` draft. |
| **ontology-practice-assessment** | | | |
| ontology-practice-assessment/list-assessment-inputs | 1 | contract ontology-practice-assessment, precondition 5 | Proposed: precondition 5 *Proposed*; two draft codes; open questions 3 and 4. |
| ontology-practice-assessment/propose-assessment | 1 | same contract, precondition 4, guarantees 1 and 4 | Proposed: guarantees 1 and 4 *Proposed*, precondition 4 part; one draft code. |
| ontology-practice-assessment/approve-assessment | 1 | same contract, precondition 1, guarantees 1 and 4 | Proposed: all three *Proposed* (the approver too: precondition 1 rests on the mode); one draft code. |
| ontology-practice-assessment/decline-assessment | 1 | same contract, guarantee 1 | Proposed: guarantee 1 *Proposed*; two draft codes. |
| ontology-practice-assessment/read-assessment | 1 | same contract, precondition 1, guarantees 1 and 4 | Proposed: all three *Proposed*; three draft codes. |
| permissions.yaml, tech:permission/ontology-practice-assessment/list-assessment-inputs (description) | 3 | same contract, guarantee 5 (Knowledge Engineering 9) | "takes nothing from a Product Team." -> "takes nothing from a Product Team that has not chosen to share its results." |
| **Several files** | | | |
| realization_note of model-adoption-record, ontology-consistency-checking, ontology-coverage-measurement, ontology-freshness-measurement | 4 | BRIEF.md, kind 4 (a technology is named) | The notes name RDF, and one names SHACL. Open: the notes are the Component sourcing proposal, not approved in this round, and guideline rule 25 itself names an RDF export. Needs agreement from `tech-architecture-standards`; no text given. |

## Events decided (own, 8)

`ai-assisted-interview-method/interview-method-set`, `ai-assisted-interview-method/interview-method-set-for-agents`, `capability-and-cross-domain-contract-method/contract-method-approved`, `capability-and-cross-domain-contract-method/contract-method-approved-for-tooling`, `domain-modeling-and-context-mapping-method/ontology-method-set`, `gherkin-acceptance-criteria-method/gherkin-practice-approved`, `knowledge-graph-and-catalog-method/method-version-approved`, `ontology-coverage-measurement/coverage-tooling-offered`: each cites an accepted contract between domains that carries the fact in a row not marked *Proposed*. Each is emitted by an operation that is itself proposed; the brief decides an event by its contract row, so they are listed as decided.

## Other side (26 events)

Every one of the 26 is mirrored: the emitting or consuming tool design on the Knowledge Engineering side carries the same event id, contract and counterpart. None misstates what Knowledge Engineering sends or receives, its roles or its decisions.

Six rest on a contract row that is missing or *Proposed*, so they are proposed on this side as well as the home side:

| Event (home file) | Kind | Source (file, row) | Why proposed |
|---|---|---|---|
| tech:event/adr-and-ddr-practice/decision-record-practice-approved (product-team model-decision-record.yaml) | 1 | specification-contract-templates contract, Exposed | No row carries the decision record practice. |
| tech:event/ontology-consistency-checking/consistency-checks-available (product-team catalog-change-control.yaml) | 1 | ontology-validation-tooling contract, Exposed row 1 | "When it is available" is *Proposed*. |
| tech:event/ontology-freshness-measurement/freshness-tooling-offered (product-team bundle-indexing-and-competency-testing.yaml) | 1 | same contract, Exposed row 3 | The kind of fact is *Proposed*. |
| tech:event/rule-correctness-review-method/method-set (product-team rule-correctness-review.yaml) | 1 | method-for-checking-that-a-rule-is-right contract, Exposed | The only row is *Proposed*. |
| tech:event/shared-model-adoption-support/candidate-models-found (product-team shared-model-registration.yaml) | 1 | shared-model-registry contract, Exposed row 2 | The row is *Proposed*. |
| tech:event/reverse-engineer-existing-product/method-version-approved (product-team existing-knowledge-inventory.yaml) | 1 | ontology-methods-coaching contract, Exposed row 3 | "When it is available" is *Proposed*. |

One wording difference, for the home files of list b to settle, not a misstatement by the other side: `tech:event/ontology-rule-correction-method/method-version-approved` is "That the method was revised or withdrawn" in the Product Team's catalog-error-correction.yaml, as the contract's Exposed row 2 words it, and "The approved correction method" in the Technical file.
