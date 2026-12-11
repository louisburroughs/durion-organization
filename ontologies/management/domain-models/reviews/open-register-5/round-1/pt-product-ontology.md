---
id: mgmt:domain-model/review/open-register-5/round-1/pt-product-ontology
status: draft
owner: Product Team (Product Ontology)
---

# Round 1: pt-product-ontology

Rows that name `pt-product-ontology` in the README: six T rows, no P rows, no R rows. tech5-059 mentions this agent ("Needs `pt-product-ontology`") but does not name it as an owning agent, so it is not answered here.

## T rows

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
| --- | --- | --- | --- | --- |
| pt5-055 | Answer | **A: add an operation.** **Proposal:** `pt:operation/support-issue-pattern-capture/report-suspected-catalog-error`, sending a suspected catalog error (the catalog entry cited, the question and the answer given, de-identified per P-67) on row 134 ("Recurring questions the approved catalog does not answer, and suspected catalog errors"). It is received by `pt:operation/rule-correctness-review/request-rule-review` as a "signal" that selects the rule for review (contract guarantee 9, P-61). | The source leaves it to the steward. The Catalog steward wants one: without a sending operation, row 134's widened half has no carrier, and `rule-correctness-review` already treats a suspected error as a signal. | `pt-customer-experience` (owns `support-issue-pattern-capture` and designs the operation) |
| pt5-057 | Answer | **A: P-42 settles it; retire `pt.undecided.research-with-non-customers`.** **Proposal:** replace it with `pt.not-permitted.non-customer-approach-not-agreed`: the research would reach non-customers and no team consensus, recorded by the Consensus facilitator, names for that study who is approached and how (and, if reached through another organisation, that organisation's agreement). | P-42 as accepted (option A, `open-register-4/CHOICES.md`) states the rule for approaching non-customers, so the question is no longer undecided. The law (pt5-083) is evidence behind the rule, not a reason to keep an "undecided" code; P-42 stays marked "needs evidence". | `pt-customer-experience` (owns the code and Customer discovery research); `pt-management` (consensus record) |
| pt5-058 | Answer | **Research privacy safeguards** holds it for practitioner research. **Proposal:** a new operation `pt:operation/research-privacy-safeguards/record-new-use-consent`: records, per participant, the fresh, separate consent for a named new use, and the reference to the team's consensus record kept by the Consensus facilitator. Without both, the use stops with `pt.not-permitted.research-use-beyond-safeguards`. For customer discovery research the matching record sits in pt-customer-experience's Customer discovery research, which that agent names. | The capability already records practitioner consent (`record-practitioner-consent`, Product Ontology 5, P-60) and contract guarantee 15 cites P-42; a new use is a new consent, so it belongs beside the first one. | `pt-customer-experience`; `pt-management` (Consensus facilitator's record) |
| pt5-060 | Answer | **A: yes, state it.** Each labelled draft proposal arriving on the row "Labelled draft proposals from a running product's code and stories, at the team's request" carries a statement that personal data was masked before the material went to the sandbox or was reverse engineered (C-05). **Proposal:** a draft without it is not accepted, code `pt.not-ready.draft-proposal-masking-not-stated`. The masking method is not named (C-05 leaves it to Data Management & Security). | C-05 requires masking before exactly this hand-over. Knowledge acquisition & practitioner research cannot check masking it did not see; a stated fact on arrival is the only check it can make, and it keeps names out of evidence provenance (Product Ontology 4). | `tech-knowledge-engineering` (sender) |
| pt5-064 | Answer | **The Business Support Team writes it**, in Records management & retention's retention schedule. No Product Team policy entry states the periods; the Product Team contracts cite that entry: `research-privacy-safeguards` guarantee 4 (restricted research store) and Product design & UX's product research repository. | Retention periods are policy content, and the capability map already gives Records management & retention "the retention and legal-hold rules the team carries out for the research records it holds". The Product Team carries the rules out; it does not write them. This moves no responsibility between teams. | `bss-data-management-security`; `pt-product-development` and `pt-customer-experience` (cite the same entry) |
| pt5-065 | Answer | **A: draw the row.** **Proposal:** Records management & retention (Business Support Team) ⇄ Knowledge acquisition & practitioner research: "Retention schedule and legal holds for research records ⇄ report that research records were kept or disposed of", Two-way. | The capability map already lists the span, and contract open question 5 and its "who supplies" rows (retention period, legal hold, records disposed of) need a row to cite. Closes contract open question 5. | `bss-data-management-security`; `context-map-cartographer` |

## P rows

None name this agent.

## R rows

None name this agent.

## Cross-team conflicts

None. No other round-1 file existed when this was written.
