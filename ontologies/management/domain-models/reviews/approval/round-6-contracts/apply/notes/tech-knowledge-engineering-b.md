# Round 6 apply notes: tech-knowledge-engineering-b

done: tech:catalog/contract/ontology-rule-correction-method, 8 marked proposed, 3 changes
done: tech:catalog/contract/pipeline-ontology-checks, 3 marked proposed, 1 change
done: tech:catalog/contract/practitioner-observation-method, 4 marked proposed, 7 changes
done: tech:catalog/contract/practitioner-research-methods-to-domain-agent-methods-interview-observation-agents, 5 marked proposed, 1 change (open questions 1 and 4 left as they are: rows 36 and 37 are open)
done: tech:catalog/contract/practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods, 3 marked proposed, 7 changes (Required marked *Proposed.* and left as written: its fix is open, pt-product-ontology-b:155 and tech-knowledge-engineering-b:70; the pilot invitation and findings rows were not added to Exposed and Required, exact text open, needs consent of pt-product-ontology; the "two maps word identically" sentence replaced by a statement that both rows are two-way, with the rest left open)
done: tech:catalog/contract/practitioner-research-safeguards, 11 marked proposed, 4 changes
done: tech:catalog/contract/product-ontology-guideline-drafting, 3 marked proposed, 2 changes (whether a cross-domain contract is written for the row Ontology engineering methods to Technical standards: open, tech-knowledge-engineering-b:55)
done: tech:catalog/contract/registry-and-data-catalog-alignment, 4 marked proposed, 1 change
done: tech:catalog/contract/research-method-piloting, 8 marked proposed, 4 changes (the row on too few practitioners or a withdrawal is marked because its code is in the undecided class, though tech2-049 decides the behaviour; see the error-code note below)
done: tech:catalog/contract/reverse-engineer-existing-product, 3 marked proposed, 0 changes (guarantee 3 marked *Proposed:* for its first half only)
done: tech:catalog/contract/rule-correctness-review-method, 6 marked proposed, 2 changes
done: tech:catalog/contract/semantic-model-registration, 11 marked proposed, 0 changes (opening paragraph clause "by rule and without a person's approval" marked *Proposed:*)
done: tech:catalog/contract/shared-model-adoption-support, 10 marked proposed, 2 changes (registry entries input: version split out and marked *Proposed:*; "candidate outcome" -> "outcome")
done: tech:catalog/contract/shared-model-fault-notification, 6 marked proposed, 2 changes (output "The record of warnings sent": its decided part, notices of a proposed version, put first; the fault and withdrawal warnings and "no adopter" marked *Proposed:*)
done: tech:catalog/contract/shared-semantic-model-registry-to-catalog-stewardship-change-control-prefix-entry, 2 marked proposed, 0 changes
done: tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry, 3 marked proposed, 8 changes (both context-map quotes brought up to date, the Technical one too since it had also changed; "word identically" -> open, pt-product-ontology-b:159; the difference notice's place in Exposed or Required stays open beyond the row added from tech-knowledge-engineering-b:103; open question 1 left as it is)
done: tech:catalog/contract/specification-contract-methods-to-api-documentation-contract-tooling-capability-cross-domain-contracts, 3 marked proposed, 3 changes (Links: tech-delivery-practices-tooling-b:180 and tech-knowledge-engineering-b:111 merged, both contracts linked; open question 1 left open, tech-knowledge-engineering-b:112)
done: tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates, 2 marked proposed, 9 changes (pt-product-ontology-b:160 applied as accepted in CHANGES.md: ADR and DDR practice removed from the intro and the Exposed row deleted. Left as written, for the steward: the Owner line still lists `tech:capability/adr-and-ddr-practice` among the source capabilities, `sources` still names it, and the Shared meaning rows on decision records remain; whether they go with pt3-045 is open)
done: tech:catalog/contract/story-to-capability-decomposition-method, 8 marked proposed, 1 change

## Error codes

- `tech.undecided.observation-evidence-attribution-not-defined`: its only error row in `tech:catalog/contract/practitioner-observation-method` was removed (settled by the safeguards policy, point 10, and Product Ontology 4; tech-knowledge-engineering-b:26). The code has no user in that contract; check whether any other contract cites it before retiring it in the Technical `errors.md`.
- `tech.undecided.pilot-participation-shortfall-or-withdrawal` (`tech:catalog/contract/research-method-piloting`): the behaviour ("pilot incomplete") is decided by tech2-049, so the code's undecided class no longer fits. A code outside the undecided class is needed; which one is open (tech-knowledge-engineering-b:68). The row is marked *Proposed.* until then.

## Glossary

- "Prefix (of a product ontology)" has no glossary entry in either team (tech-knowledge-engineering-b:99).
- "AI-assisted interview method" and "Practitioner observation method" have no Technical glossary entry (tech-knowledge-engineering-b:33).

## Context-map rows

- No context-map row carries the published privacy requirements, the retention schedule or a changed privacy or retention rule from Business Support to Practitioner research methods (tech-knowledge-engineering-b:42 to 44). Open; nothing drawn.
- A team's request for a guideline change has no intake or context-map row (tech-knowledge-engineering-b:52). Open.
- Whether a cross-domain contract is written for the row Ontology engineering methods to Technical standards (tech-043) is open (tech-knowledge-engineering-b:55).

## Left open (no text given)

- `practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods`: the pilot invitation (Exposed) and the team's accept or decline and de-identified findings (Required) are not written in; exact text open, needs consent of `pt-product-ontology` (tech-knowledge-engineering-b:70; pt-product-ontology-b:155).
- `practitioner-research-methods-to-domain-agent-methods-interview-observation-agents`, open questions 1 and 4 (tech-knowledge-engineering-b:36, :37).
- `specification-contract-methods-to-api-documentation-contract-tooling-capability-cross-domain-contracts`, open question 1 (tech-knowledge-engineering-b:112).
- `shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry`: whether the two maps word the row alike (pt-product-ontology-b:159).
