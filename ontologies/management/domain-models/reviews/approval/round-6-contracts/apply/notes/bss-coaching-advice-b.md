# Round 6 apply notes: bss-coaching-advice-b

done: bss:catalog/contract/kaizen-and-gemba-walk-organization, 2 marked proposed, 2 changes
done: bss:catalog/contract/mediation-conflict-resolution-to-consensus-decisions-escalation-conflict-coaching, 2 marked proposed, 2 changes
done: bss:catalog/contract/mediation-suitability-screening, 5 marked proposed, 6 changes
done: bss:catalog/contract/quarterly-tmlu-review-facilitation, 9 marked proposed, 2 changes
done: bss:catalog/contract/team-coaching, 9 marked proposed, 3 changes
done: bss:catalog/contract/team-individual-coaching-to-project-management-kaizen-and-gemba-walks, 1 marked proposed, 5 changes
done: bss:catalog/contract/team-individual-coaching-to-responsibilities-tmlus-coaching, 3 marked proposed, 1 change
done: bss:catalog/contract/tmlu-commitment-negotiation-support, 4 marked proposed, 4 changes
done: bss:catalog/contract/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews, 3 marked proposed, 7 changes
done: bss:catalog/contract/tmlu-needs-identification, 4 marked proposed, 1 change
done: bss:catalog/contract/tmlu-procedure-guidance, 5 marked proposed, 3 changes
done: bss:catalog/contract/unresolved-issue-handover, 7 marked proposed, 1 change

Not applied here: CHANGES.md item on bss-coaching-advice-b:89 (`mgmt:catalog/contract/governance-to-tmlu-facilitation-tmlu-procedures`, Error behaviour) is not on this worklist; that contract is Governance's to apply.

## Glossary

- Business Support glossary: add "Help has ended" (source: bss-coaching-advice-b:13; `bss:catalog/contract/mediation-conflict-resolution-to-consensus-decisions-escalation-conflict-coaching`, Shared meaning; event `bss:event/disagreement-mediation/help-ended`, bss4-041). Term stays proposed until added and agreed.
- Business Support glossary: add "Walk invitation" (source: bss-coaching-advice-b:48; `bss:catalog/contract/team-individual-coaching-to-project-management-kaizen-and-gemba-walks`, Shared meaning).
- Business Support glossary: add "TMLU commitment" and "Facilitation (of a TMLU negotiation)" (source: bss-coaching-advice-b:63, :64; `bss:catalog/contract/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews`, Shared meaning).
- Business Support glossary: "Coaching engagement" is a *Proposed* term there; agreeing it would settle bss-coaching-advice-b:53.

## Tool designs

- `ontologies/business-support/tools/operations/tmlu-commitment-negotiation-support.yaml`: confirm `pt:event/tmlu-negotiation/facilitation-requested` (emitted by `pt:operation/tmlu-negotiation/request-facilitation`) and add a `consumes` entry for it (source: pt-management-b:152; pt3-014).
- `pt:operation/tmlu-negotiation/request-facilitation` (Product Team tool design, `tmlu-negotiation.yaml`) marks the request personal data; the contract's Required row now says so too (pt-management-b:153). Check the Business Support consuming permission marks `personal_data: true` when the `consumes` entry is added.

## Error codes

- `bss.not-permitted.pattern-not-checked-for-walk` and `bss.declined.complaint-not-taken-in-conflict-coaching` and `bss.declined.ways-of-working-stay-with-team`: behaviour decided, code shape still *Proposed* in the contracts (bss-coaching-advice-b:9, :17, :40); the rows are marked proposed until the codes are agreed in `ontologies/business-support/knowledge-catalog/contracts/errors.md`.
