---
id: tech:catalog/capability/ambiguity-criteria-writing
status: accepted
steward: tech:role/ontology-methodologist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/ambiguity-criteria-writing]
sources:
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-040)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-041)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-071)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 10)
  - ontologies/technical/domain-models/domain-map.md (Knowledge Engineering, Ontology engineering methods; AI & Agent Engineering, Domain agent methods)
  - tech:catalog/capability/ambiguity-detection
  - tech:catalog/capability/product-ontology-guideline-drafting
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - pt:catalog/policy/domain-agents-propose-stewards-decide
  - ontologies/management/domain-models/reviews/open-register/CONFIRMATIONS.md (point 28)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-84, tech3-067)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-26)
---

# Ambiguity criteria writing

**Proposal; a candidate capability added by the decision of 9 December 2026 (`FINAL-SET.md` tech-040, Option A).** The role and mode below are Proposals, as that decision's condition requires. Nothing here is agreed. The Board kept it as `tech-040` set it, role and mode marked as Proposals, on 9 December 2026 (point 28).

Writes the criteria by which a domain agent recognizes an ambiguous or conflicting term or rule (a term with two meanings, two rules that contradict, two maps that disagree), from the ontology engineering methods, so that the ambiguity-detection method has criteria to be tested against. It writes criteria only: it resolves no ambiguity, decides no meaning and approves nothing in any team's catalog.

## Where it sits

Subdomain **Ontology engineering methods**, in the Technical Team's **Knowledge Engineering** domain (`tech:subdomain/ontology-engineering-methods`). The subdomain says where the responsibility sits; it does not act. The criteria go to **Domain agent methods** (AI & Agent Engineering) over the existing row "Ontology engineering methods | Domain agent methods | knowledge-engineering method" (Technical context map, section 1). `tech:capability/ambiguity-detection` `requires` this capability: its method is tested against these criteria, and no method version is approved until the criteria exist (decided 9 December 2026, `FINAL-SET.md` tech-040; AI & Agent Engineering 10).

## Roles

Candidates; none is agreed (**Proposals**).

- **Accountable:** Ontology methodologist (`tech:role/ontology-methodologist`).
- **Contributing:** Agent methods engineer (`tech:role/agent-methods-engineer`), who uses the criteria in the detection method.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

**Proposed** mode **AI-led and human-approved**; provider **in-house**. Reason (**Proposal**): "AI can draft criteria from the ontology engineering methods and past open questions; a role holder approves them, since criteria that miss a kind of ambiguity make the detection method miss it too." A person holding the Ontology methodologist role approves or declines each version of the criteria before the detection method uses it.

## Starts when

In `tech:journey/domain-agent-method-release`, stage 2 ("Alignment with the knowledge-engineering lifecycle"): a new or revised domain agent method needs ambiguity criteria, before the design of the ambiguity-detection step (stage 3), the sandbox trial (stage 4) and the missed-ambiguity test (stage 5).

## Ends when

*Proposed* boundary: the Ontology methodologist has approved a version of the criteria, and it is available to Domain agent methods; or has declined it, and it does not stand.

## Exceptions

- **Criteria are not decisions.** The criteria say what to raise as an open question; stewards resolve meaning (`pt:catalog/policy/domain-agents-propose-stewards-decide`).
- **The test belongs to ambiguity detection only.** The missed-ambiguity test applies to `tech:capability/ambiguity-detection` only; the other domain agent method capabilities are tried by the existing pilot and the stage 4 sandbox trial, and no test is invented for them from these criteria (decided 9 December 2026, `FINAL-SET.md` tech-041).
- **It binds no team and runs nothing.** A team applies the method by its own choice; only standards approved by the Management Team's Standards subdomain bind.
- **No gap filled by a plausible kind of ambiguity.** A kind of ambiguity with no support in the methods or in recorded open questions stays an open question, not a criterion.

Not settled; each is an open question:

- Which kinds of ambiguity the criteria must catch beyond the six set by P-84 (open question 1).
- Whether a revision of the criteria re-checks questions raised under an earlier version (open question 2).

## Rules it depends on

- [Domain agents propose; human stewards decide meaning](../../../product-team/knowledge-catalog/policies/domain-agents-propose-stewards-decide.md) (Product Team, draft).
- [Product Teams stay accountable for their own ontologies](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft).
- No law is stated here.

## Used by

- `tech:journey/domain-agent-method-release`, stage 2.

## Specification

[`../specifications/ambiguity-criteria-writing.feature`](../specifications/ambiguity-criteria-writing.feature)

## Contract

[`../contracts/ambiguity-criteria-writing.md`](../contracts/ambiguity-criteria-writing.md) (draft)

## Personal data

None. The criteria describe kinds of ambiguity in terms and rules, not people.

## Open questions

1. **What the criteria cover.** The three kinds named (a term with two meanings, two rules that contradict, two maps that disagree) are from `tech:catalog/capability/ambiguity-detection`. Since then the method's kinds have been set: at least six (a term with two meanings, an undefined term, a rule without an actor, condition or limit, a contradiction, "where" written as "who", and an unnamed jurisdiction; P-84, third open register, 10 December 2026, draft), and every seeded case of three of them (a contradiction, a rule without an actor, condition or limit, and an unnamed jurisdiction) must be found in the missed-ambiguity test (P-26, The Board, fourth open register, 11 December 2026, tech4-078, draft; written in `tech:catalog/contract/ambiguity-detection`, guarantee 8). The criteria written here therefore need to cover at least those six kinds. `tech-knowledge-engineering` was named to agree P-26 and has no objection. Whether the criteria name kinds beyond the six, and whether "two maps that disagree" is one of them or a case of a contradiction, is not recorded.
2. **Revision.** Whether open questions raised under an earlier version of the criteria are re-checked when the criteria change is not recorded (`ambiguity-detection`, open question 5).
3. **Role question, parked:** who holds the Ontology methodologist and Agent methods engineer roles belongs in the Management domain map's open questions.
