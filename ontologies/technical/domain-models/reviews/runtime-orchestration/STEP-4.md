---
id: tech:domain-model/review/runtime-orchestration-step-4
status: draft
owner: Technical Team (Knowledge Engineering)
version: 0.1.0
---

# Step 4: the proposed wording checked against the rules

The `ontology-consistency-reviewer` checked the team's proposed wording ([outcome](OUTCOME.md), `round-1/`, `round-2/`) against the rules in the guidelines' README and the recorded decisions (13 December 2026). It found nothing that breaks an Established rule outright, and no mention of `durion`, Positivity or Jev in proposed guideline text. It found these points to fix before the guides change. "R1" and "R2" are the `round-1/` and `round-2/` folders.

## Points against the Established rules

1. **Rules 2 and 5 (the catalog is authoritative; stewards decide meaning).** A decision definition's thresholds "give no figure until evaluation supplies one" (R1/tech-knowledge-engineering.md:57; R1/tech-delivery-practices-tooling.md:81) would let evidence set a rule. Fix: a steward approves each threshold; evaluation is evidence only.
2. **Rule 7 (APIs implement, they do not define).** Operation and permission nodes generated from OpenAPI (R1/tech-knowledge-engineering.md:61; R1/tech-delivery-practices-tooling.md:60) must never define relationships between capabilities, which stay in the authored graph. Only R1/tech-knowledge-engineering.md:69 says this, and only for tool metadata.
3. **Rule 15 (intellectual capital).** The guide 5 section (R2/tech-ai-agent-engineering.md:59) points to Business Support's policies but does not say that catalog content is proprietary and goes to a hosted provider only where authorized. The hosted-provider data policy is not written yet.

Rules 8 and 9 are kept.

## Points against recorded decisions

4. **The tooling is optional for a product (11 December 2026).** R1/tech-delivery-practices-tooling.md:52 ("Every check …") and the rule 26 wording in R2/tech-ai-agent-engineering.md:61 ("A runtime reads …") are unconditional. Architecture & Standards' wording (R2/tech-architecture-standards.md:37) is scoped to "a product that chooses tools at run time". Rule 26 needs one scoped wording.
5. **Exit codes and the clean-run count.** The members' wordings differ on which runs count as clean and which break the streak (R1/tech-delivery-practices-tooling.md:58; R1/tech-knowledge-engineering.md:41; OUTCOME.md, "For this repository"). This is a Governance choice for this repository.
6. **SWRL.** The outcome said "no SWRL" stands; the reviewer found no Decisions-from-review row that says so. It rests on the semantic-tooling proposal ("SWRL: none"), which The Board accepted on 11 December 2026; the outcome now says so.

## Tags and sources

7. Twelve lines inside proposed sections carry no *Proposed* tag of their own: R1/tech-knowledge-engineering.md:39, 49, 63, 65, 67, 69; R1/tech-delivery-practices-tooling.md:45, 46, 60, 61; R2/tech-architecture-standards.md:34 to 36 (items 8, 11, 12). No line is tagged Established.
8. Lines citing "proposal §…" (R1/tech-delivery-practices-tooling.md:41, 59, 62, 63; R1/tech-knowledge-engineering.md:35) cite a document that names Positivity and Jev many times. Cite it as evidence only, or drop the section numbers.

## Vocabulary and personal data

None found. "An IRI never contains personal data" is a safeguard, not a finding.
