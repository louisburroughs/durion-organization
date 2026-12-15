---
id: pt:catalog/capability/practitioner-interviews-and-observation
status: accepted
steward: pt:role/practitioner-researcher
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/practitioner-interviews-and-observation]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - guidelines/product-ontology/04-practitioner-research.md
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - pt:catalog/capability/research-privacy-safeguards
  - tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 4)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 1)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-049)
---

# Practitioner interviews and observation

The team can run AI-assisted interviews and observation of domain practitioners to capture how the work is really done (graph description, meaning unchanged).

## Where it sits

Knowledge acquisition & practitioner research subdomain, Product Ontology domain, Product Team ("RAG sources and AI-assisted interviews and observation of practitioners, with the privacy safeguards", Product Team domain map). (A subdomain says where the responsibility lives; it does not act.)

- Practitioners are an external party: "Domain practitioners | Knowledge acquisition & practitioner research | interviews, observation | Two-way" (Product Team context map, external parties). Every external interface goes through an anti-corruption layer.
- The graph relates the capability to the Technical Team's Practitioner research methods ("source of practitioner research methods") and Domain agent methods ("source of domain agent methods"). Both arrive by rows into this subdomain ("practitioner research methods", "domain agent methods", Into the Product Team). The Technical Team owns the research methods and the interview-agent tooling; the Product Team runs the research (guide 4).
- Findings pass to Catalog stewardship & change control as evidence (row "evidence", inside one domain).

## Roles

- Accountable: Practitioner researcher (`pt:role/practitioner-researcher`).
- Contributing: Domain modeler (`pt:role/domain-modeler`; "Research questions drawn from open modeling choices").
- In the Technical Team's journey *Equipping a new product ontology*, stage 5 ("Set-up of practitioner research"), the Practitioner research methodologist (Technical Team) is named with this capability.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: "Practitioners give access and candour to people they trust; AI helps run, transcribe and analyse sessions but a person leads the relationship."

## Starts when

A question the model cannot yet answer has been framed from an open modeling choice, and the safeguards applied to the research have been recorded (`pt:journey/practitioner-research-round`, stages 1, 3 and 5; Research privacy safeguards). In `pt:journey/existing-product-ontology-build`, stage 14, "Gathering of evidence for unsupported rules".

## Ends when

The interviews and observation have been held, their findings (the business goal, value, decisions, inputs, outcomes, exceptions and constraints behind the work, and where what practitioners say differs from what they do) are recorded as attributed evidence, and the research records stay in Knowledge acquisition & practitioner research under the retention rules (guide 4, *Established*; journey outcome of `pt:journey/practitioner-research-round`).

## Exceptions

Settled by a catalog rule or an *Established* guideline:

- A finding is evidence, not a rule of the product; it becomes approved knowledge only through the catalog ([Evidence becomes approved knowledge only through the catalog](../policies/evidence-becomes-knowledge-only-through-the-catalog.md)).
- Interpretations drawn from findings are validated by human stewards and practitioners before they become approved catalog knowledge (guide 4, step 4, *Established*).
- Where what practitioners say differs from what they are observed doing, the difference is investigated; current software is not assumed to define the future process (guide 4, *Established*).
- A person leads the relationship with practitioners; AI helps run, transcribe and analyse sessions (graph mode reason).
- Personal details are kept out of the catalog and the graph (guide 4, Safeguards, *Proposed*; [practitioner research safeguards](../../../technical/knowledge-catalog/policies/practitioner-research-safeguards-consent-minimal-data-access-retention.md), point 5, Technical Team, draft).

Decided 7 December 2026 (steward survey):

- "Attributed" evidence names a pseudonymous research record in the RAG; names stay in the restricted research store (Product Ontology 4).
- Research privacy safeguards, including recording each practitioner's consent, come before the research method is chosen; recruitment, and any incentive, sit in this capability (Product Ontology 5).
- A person is always present in an AI-run session; a method version is piloted before it is offered; a round finishes on its chosen version unless the safeguards change, and the team is told (Product Ontology 6). Pilot records are for the Technical Team (`tech-knowledge-engineering`, Knowledge Engineering 7).

Decided 10 December 2026 (open register 2, tech2-049):

- In a pilot of a Technical Team research method that the team hosts, the team finds its practitioners here, after the safeguards and consent are recorded in Research privacy safeguards; the Technical Team's Practitioner research methods recruits nobody.
- A practitioner who withdraws: the withdrawal is recorded in Research privacy safeguards and nothing more is recorded from them, so no further session is recorded with them. In a pilot, a pilot with too few practitioners, or one weakened by a withdrawal, is recorded by the Technical Team's Research method piloting as "pilot incomplete", a finding against its success criteria, never a result about the method.

Decided 10 December 2026 (third open register, P-60; policy content, `status: draft`, recorded as needing evidence):

- Written or electronic consent before any session, saying what the research is for, what is recorded, who sees it, how long it is kept, and that it can be withdrawn. Recording, and an AI agent taking part, each need a separate yes.
- Incentive: none by default; where offered, a small fixed thank-you, the same for all. No amount is set.

Not settled (open questions):

- Which jurisdictions' law applies to interviewing and recording practitioners.
- What follows when too few practitioners take part in a round that is not a pilot, and what happens to records already made when a practitioner withdraws (Business Support's privacy policy, policy content).

## Rules it depends on

- [Evidence becomes approved knowledge only through the catalog](../policies/evidence-becomes-knowledge-only-through-the-catalog.md) (Product Team, draft).
- [Practitioner research safeguards: consent, minimal data, restricted access, defined retention](../../../technical/knowledge-catalog/policies/practitioner-research-safeguards-consent-minimal-data-access-retention.md) (Technical Team, draft; the safeguards themselves are *Proposed*; they are offered for adoption and bind the team only where Standards approves them or where they carry Business Support's privacy policy, Knowledge Engineering 1).
- [Privacy requirements are published once, for every team](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md) and [the retention schedule and legal holds reach everything](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft), applied through [Research privacy safeguards](research-privacy-safeguards.md).

## Used by

- `pt:journey/existing-product-ontology-build`, stage 14 (written for this journey).
- Also, per the journey maps: `pt:journey/practitioner-research-round` (stage 5), *Establishing a new product's ontology* (stage 5) and *Reviewing that approved rules are right in practice* (stage 2) in the Product Team; *Equipping a new product ontology* (stage 5), *Releasing a practitioner research method* (stage 6) and *Adapting practitioner interviews for agents* (stage 5) in the Technical Team. Not examined here.

## Specification

[`../specifications/practitioner-interviews-and-observation.feature`](../specifications/practitioner-interviews-and-observation.feature)

## Contract

[`../contracts/practitioner-interviews-and-observation.md`](../contracts/practitioner-interviews-and-observation.md) (draft)

## Open questions

1. Consent is recorded in Research privacy safeguards, before the method choice (Product Ontology 5). *Decided* (third open register, P-60, 10 December 2026): written or electronic, with a separate yes for recording and for an AI agent; `pt.undecided.practitioner-consent-recording` retires. The law behind it (US federal and state rules on recording a conversation; Canadian privacy law) is not checked.
2. *Decided (Product Ontology 5):* recruitment and any incentive sit here (stage 4 of `pt:journey/practitioner-research-round` gains this capability). *Decided* (P-60, 10 December 2026): none by default; where offered, a small fixed thank-you, the same for all; `pt.undecided.practitioner-recruitment` retires.
3. Which jurisdictions' law applies to interviewing, observing and recording practitioners: the US states where practitioners are, and whether Canadian federal or provincial law applies, are not recorded. The RAG holds no source on consent to record or on research participants' privacy, for the US or Canada.
4. *Partly decided 10 December 2026 (open register 2, tech2-049):* a withdrawal is recorded in Research privacy safeguards and nothing more is recorded from the practitioner; in a hosted pilot, a shortfall or withdrawal makes the pilot "pilot incomplete" in the Technical Team's Research method piloting. Still open: a shortfall in a round that is not a pilot, what happens to records already made (policy content), and a practitioner who asks about the data held about them (`pt:journey/research-participant-data-request`, not examined).
5. *Decided (Product Ontology 4):* a pseudonymous research record in the RAG.
6. Whether a practitioner may be a customer's staff, a Durion member or anyone else (Product Team glossary, "Practitioner").
7. Settled (Knowledge Engineering 1): the Technical Team's safeguards are offered for adoption and bind the team only where Standards approves them or where they carry Business Support's privacy policy.
