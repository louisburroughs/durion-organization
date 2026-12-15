# tech-knowledge-engineering: round 5a findings

## Stewards

| Rule id | Steward role |
| --- | --- |
| tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention | tech:role/practitioner-research-methodologist |
| tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies | tech:role/ontology-quality-toolsmith |
| tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them | tech:role/semantic-registry-curator |

## Findings

| Rule id | Kind (1-6) | Source | Proposal |
| --- | --- | --- | --- |
| tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention | 2 | Statement point 7 (pilots run inside a willing Product Team's research; Practitioner research methods keeps only de-identified findings); accepted node `tech:capability/research-method-piloting` | Proposal: add `tech:capability/research-method-piloting` to `graph_nodes`. |
| tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention | 5 | Open question 4 says itself "Settled 7 December 2026"; Technical survey decisions, Knowledge Engineering 1 (`ontologies/technical/domain-models/decisions-steward-survey.md`) | Proposal: remove open question 4. In open question 1, Old: "How informed consent is obtained and in what form it is recorded (gap in `pt:journey/practitioner-research-round`, stage 3). Settled 7 December 2026: the team doing the research records it (point 9); the form is still open." New: "In what form informed consent is recorded (gap in `pt:journey/practitioner-research-round`, stage 3). Who records it is settled in point 9." |
| tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies | 2 | Statement point 1 names "measurements and coaching" and point 3 "a measurement or check"; accepted nodes in Knowledge Engineering | Proposal: add `tech:capability/ontology-freshness-measurement`, `tech:capability/ontology-consistency-checking` and `tech:capability/ontology-method-coaching` to `graph_nodes` (and to "Governs"). |
| tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies | 5 | Technical survey decisions, Knowledge Engineering 9 (results feed the practice assessment only when the team chooses to share them, on the "ontology validation tooling" row) | Proposal: remove the first "Not settled" bullet (sharing results back) and state it as point 4: "**Sharing is the team's choice.** A Product Team's ontology quality results and method experience feed Knowledge Engineering's practice assessment only when the team chooses to share them." |
| tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies | 5 | Technical survey decisions, Knowledge Engineering 2 (a failed packaged check or stale entry is a finding the Product Team weighs; the team sets whether it blocks its own pipeline; a non-conformance only where an approved standard requires the check) | Proposal: remove the second "Not settled" bullet and add to point 3: "A failed check is a finding the Product Team weighs; the team sets whether it blocks its own pipeline, and it is a non-conformance only where an approved standard requires the check." |
| tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them | 2 | Statement point 1 (the building team governs; changing or withdrawing is that team's) and point 3 (a separate record); accepted nodes `tech:capability/semantic-model-registration` ("each with the team that built and governs it"), `tech:capability/model-adoption-record` ("kept apart from the Technical Team's register"), `tech:capability/shared-model-fault-notification` ("a notice from the team that governs a registered model") | Proposal: add `tech:capability/semantic-model-registration`, `tech:capability/model-adoption-record` and `tech:capability/shared-model-fault-notification` to `graph_nodes` (and to "Governs"). |

Kinds, titles and wording are otherwise sound: all three are application policies, and none states a law. The practitioner-research safeguards' jurisdiction gap (open question 2) is an open point that no decision settles, so it stays.

No other findings: I consent to the rest.
