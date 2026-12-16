# Apply notes: tech-ai-agent-engineering-a

## Progress

- done: tech:catalog/contract/agent-action-trail-tooling, 7 marked proposed, 7 changes (row :18 citation fix also applied to Open questions 5, same wrong citation)
- done: tech:catalog/contract/agent-conducted-practitioner-interviews, 9 marked proposed, 7 changes (row :35 names the "Not promised" sentence but gives no new text for it; left as written, open)
- done: tech:catalog/contract/agent-confirmation-and-halt-controls, 7 marked proposed, 7 changes (row :50 Related capabilities why-cell rewritten to say the row now exists; edge kind left open, see Graph edges)
- done: tech:catalog/contract/agent-evaluation-tooling, 5 marked proposed, 8 changes
- done: tech:catalog/contract/agent-framework-evaluation, 12 marked proposed (2 partial), 11 changes (row :79 Related why-cell for the register edge now says the edge kind is open; see Graph edges)
- done: tech:catalog/contract/agent-led-domain-research, 3 marked proposed, 6 changes
- done: tech:catalog/contract/agent-requirements-drafting, 8 marked proposed (2 partial), 0 changes
- done: tech:catalog/contract/agent-tooling-fault-notification, 12 marked proposed, 12 changes (row :111 OQ7 "Who approves besides the Agent tooling engineer": the entry no longer lists it; left as written, open whether to drop. The corrected-version output's "(entry, open question 4)" was renumbered to 3, following row :111's renumbering and row :102's source)
- done: tech:catalog/contract/agent-tooling-from-methods, 4 marked proposed, 13 changes (row :116 `method-tooling-handover-not-agreed`: fix open (drop the row, or narrow it to Packaging & dissemination); text left, row marked *Proposed.*, its "(entry, open question 5)" citation left as is. Row :121 OQ4 "Whether the Agent tooling engineer also approves": the entry no longer lists it; left as written, open whether to drop. Row :122 Related why-cell rewritten; edge kind open, see Graph edges)
- done: tech:catalog/contract/ambiguity-detection, 2 marked proposed, 7 changes
- done: tech:catalog/contract/automation-agent-tooling-to-ci-cd-practices-pipeline-tooling-automation, 4 marked proposed (1 partial), 1 change (tech-delivery-practices-tooling-b:172)
- done: tech:catalog/contract/automation-agent-tooling-to-contract-support-unclear-licence-terms, 1 marked proposed, 1 change (bss-legal-b:153)
- done: tech:catalog/contract/automation-agent-tooling-to-customer-success-accounts-tools-that-automate-customer-off-boarding, 8 marked proposed (3 partial), 1 change (row :133 not marked, per CHANGES.md R2-6; pt-customer-experience-b:182 Note emptied. pt-customer-experience-b:182 also says this answers open question 5 for `pt-customer-experience`; open question 5 left as written, since the row gives no new text for it)
- done: tech:catalog/contract/automation-agent-tooling-to-product-engineering-model-change-notice, 9 marked proposed (4 partial), 5 changes (pt-product-development-b:195 gives no exact text for open question 4; it was rewritten as closed, citing the Inputs row of `production-ai-agent-oversight`, with open question 2 kept open)
- done: tech:catalog/contract/automation-agent-tooling-to-security-operations-incident-response-security-relevant-finding, 2 marked proposed (1 partial), 5 changes (bss-data-management-security-b:270 and row :151 applied together, quoting the drawn Business Support row as CHANGES.md asks)

## Graph edges (for the graph, not changed here)

- `tech:capability/agent-confirmation-and-halt-controls` parallel_with `pt:capability/production-ai-agent-oversight`: a context-map row (Technical context map, section 4, "Verified agent confirmation and halt controls") now carries the controls to SRE; whether the edge becomes `precedes` or `requires` is open (source row tech-ai-agent-engineering-a:50).
- `tech:capability/agent-framework-evaluation` precedes `tech:capability/recommendation-and-adoption-register`: rows now exist (Technical context map lines 86, 94, 95); whether the edge becomes `triggers` is open (source row tech-ai-agent-engineering-a:79).
- `tech:capability/agent-tooling-from-methods` precedes `tech:capability/cross-context-validation`: the row "approved tooling for validation beyond its origin; failure back" (Technical context map line 96) now carries the tooling; whether the edge becomes `requires` is open (source row tech-ai-agent-engineering-a:122).

## Error codes (for errors.md, not changed here)

- `tech.undecided.agent-tooling-fault-notice-route`: the contract's "When" cell no longer names "the adopting teams to come from the register" (the row exists, Technical context map line 86). If errors.md words the code with the register, narrow it to the notice to a Product Team and the corrected version to Packaging & dissemination (source row tech-ai-agent-engineering-a:105).
- `tech.undecided.method-tooling-handover-not-agreed`: fix open: drop the code from `agent-tooling-from-methods`, or narrow it to Packaging & dissemination only, since the hand-over to Generalization & validation is on a row (Technical context map line 96) (source row tech-ai-agent-engineering-a:116).

## Glossary (not changed here)

- "Pipeline automation": no glossary entry; proposed for the Technical glossary (source row tech-ai-agent-engineering-a:126).
- "Licence clearance": no glossary entry checked; proposed (source row tech-ai-agent-engineering-a:128).
- "Off-boarding tools": proposed term, not in a glossary (source row tech-ai-agent-engineering-a:132).
- "Model change notice": in the Technical glossary as "Proposed name. Draft." (source row tech-ai-agent-engineering-a:142).
- "Team known to depend on a model": proposed term, not in a glossary (source row tech-ai-agent-engineering-a:143).
- "Security-relevant finding": proposed term (source row tech-ai-agent-engineering-a:150).

## Left open in the contracts (no plain fix in the record)

- agent-conducted-practitioner-interviews: "Not promised" sentence still says "how consent is obtained or recorded (open question 3)"; open question 3 is now partly decided (P-60) (row :35).
- agent-tooling-fault-notification: open question 7 (row :111).
- agent-tooling-from-methods: open question 4 (row :121).
