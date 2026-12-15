# tech-knowledge-engineering: 27 capabilities, 2 flagged

| Id | Kind (1-5) | Source | Proposal |
| --- | --- | --- | --- |
| `tech:capability/model-adoption-record` | 4, 5 | The name is a document (the record), not an ability; the description repeats "record" three times and explains the record by what it is not. Technical domain map, Shared semantic model registry ("the Technical Team keeps the registry"). | Wording only, id unchanged. **Old name:** "Model adoption record". **New name:** "Model adoption recording". **Old description:** "Keeps the record of which teams have adopted each registered model and in which version, as a record of the registry that stays separate from the Technical Team's one register of recommended components and packaged innovations." **New description:** "Records which teams have adopted each registered model, and which version. This record belongs to the registry and is kept apart from the Technical Team's register of recommended components and packaged innovations." |
| `tech:capability/reverse-engineer-existing-product` | 5 | The name reads as an order to do one job ("Reverse engineer existing product"), while the description and the domain map's scope text ("the method and tooling for turning an existing product's code, decision records, stories and business-rule documents into ontology drafts") describe a method that is maintained. Technical domain map, Ontology engineering methods. | Wording only, id unchanged. **Old name:** "Reverse engineer existing product". **New name:** "Existing-product reverse-engineering method". Description unchanged. |

No other findings: I consent to the rest.

Notes, not flags:
- `tech:capability/adr-and-ddr-practice` keeps its old id while its label is "DDR practice". Ids are stable by repository rule, so no change is proposed.
- `tech:capability/ambiguity-criteria-writing` sits in Ontology engineering methods by a recorded decision (open register, `FINAL-SET.md`, tech-040), so its place is not flagged. It is distinct from `tech:capability/ambiguity-detection` (AI & Agent Engineering), which uses the criteria.
- `tech:capability/rule-correctness-review-method` (checking that a rule is right) and `tech:capability/ontology-rule-correction-method` (correcting a rule found wrong and tracing what was built on it) are not duplicates. Each one's description names the other as its source or destination.
