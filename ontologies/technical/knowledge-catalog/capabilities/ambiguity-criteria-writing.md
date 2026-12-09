---
id: tech:catalog/capability/ambiguity-criteria-writing
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/ambiguity-criteria-writing]
sources:
  - ontologies/technical/domain-models/domain-map.md (AI & Agent Engineering, Domain agent methods; Knowledge Engineering, Ontology engineering methods; purpose rules "Practices and tooling, not execution" and "Demonstrate, don't police")
  - ontologies/technical/domain-models/context-map.md (section 1, "Ontology engineering methods | Domain agent methods | knowledge-engineering method")
  - ontologies/technical/domain-models/journey-map.md (Releasing a domain agent method)
  - tech:catalog/capability/ambiguity-detection
  - tech:catalog/contract/ambiguity-detection
  - guidelines/product-ontology/07-domain-agents.md (Who may invent; Asking the steward; Proposed)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-040)
---

# Ambiguity criteria writing

**Proposed capability** (candidate, open-register tech-040, decided by The Board). Writes the criteria by which a domain agent recognizes a term or rule as ambiguous or as conflicting with another, before any version of the ambiguity-detection method is designed. It writes criteria; it detects no ambiguity, resolves none and decides no meaning in any team's catalog.

## Where it sits

Subdomain **Ontology engineering methods** (Knowledge Engineering). Its output goes to Domain agent methods (AI & Agent Engineering) on the existing row "knowledge-engineering method", where [Ambiguity detection](ambiguity-detection.md) `requires` it. Both domain agents take part: Knowledge Engineering holds the capability; AI & Agent Engineering uses the criteria.

## Roles

Proposals; none is agreed.

- **Accountable (proposed):** Ontology methodologist (`tech:role/ontology-methodologist`).
- **Contributing:** Agent methods engineer (`tech:role/agent-methods-engineer`), who reads the criteria in stage 3 of the journey.

## How it is done

Proposed mode: **AI-led and human-approved**; provider **in-house**. AI drafts candidate criteria from the knowledge-engineering method and from ambiguities already found; a person holding the Ontology methodologist role approves them before Domain agent methods may use them. The role and the mode are Proposals.

## Starts when

In `tech:journey/domain-agent-method-release`, stage 2 ("Alignment with the knowledge-engineering lifecycle"), where this capability is used (proposed use, open-register tech-040).

## Ends when

The criteria are approved and available to Domain agent methods; or declined, and they do not stand.

## Exceptions

- **Criteria are not a decision of meaning.** They say what to look for; a human steward resolves what is found (guide 2, step 6, Established; Product Team policy `domain-agents-propose-stewards-decide`).
- **No criteria are invented here.** What the criteria say is policy content (open-register tech-093) and is not recorded; this capability states only where they are written.
- **It binds no team and runs nothing.** The criteria are method content a team applies by its own choice.

## Rules it depends on

- Product ontology guidelines, rules 5 and 6 (Established); guide 7 (Proposed). No catalog entry.
- Technical domain map, purpose. No catalog entry.
- No law is stated here.

## Used by

- `tech:journey/domain-agent-method-release`, stage 2 (proposed).
- [Ambiguity detection](ambiguity-detection.md) `requires` it.

## Specification

[`../specifications/ambiguity-criteria-writing.feature`](../specifications/ambiguity-criteria-writing.feature)

## Contract

[`../contracts/ambiguity-criteria-writing.md`](../contracts/ambiguity-criteria-writing.md) (draft)

## Personal data

None.

## Open questions

1. **Content.** The criteria themselves and how the missed-ambiguity test is run are not written (policy content, open-register tech-093).
2. **Role and mode.** Both are Proposals; the role question is parked in the Management domain map's open questions.
3. **Agreement.** Needs agreement from `tech-knowledge-engineering`, which holds the subdomain.
