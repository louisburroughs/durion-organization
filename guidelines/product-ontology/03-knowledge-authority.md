# 3. Knowledge authority and change control

Preserve business meaning independently of software implementation.

## Evidence is not policy (Established)

| | RAG | Knowledge catalog |
| --- | --- | --- |
| What it is | Reference evidence | The accepted product interpretation |
| Who adds to it | Anyone, with provenance | Stewards, after validation |
| Can an agent act on it as a rule? | No | Yes |

Research findings, interview notes and AI proposals are **evidence**. They become policy only when a steward approves them into the catalog.

*Proposed:* **Every dated value names its source.** A value that changes over time (a price, a cost) records its source and the source's revision with each dated entry, so any past figure can be explained. Before taking in an outside source, check whether its licence lets you store it or only look it up. *Source: EP-DOM-07, Technical catalog policy [engineering-principles-domain-modelling](../../ontologies/technical/knowledge-catalog/policies/engineering-principles-domain-modelling.md), approved as a standard by The Board on 15 December 2026.*

## Four kinds of rule (Established)

The domain agent is a knowledge engineer: it researches what is possible and proposes how the application will behave. Every proposed rule should be classified as one of these:

| Kind | Meaning | Example |
| --- | --- | --- |
| **External constraint** | Imposed from outside: a regulation or standard | A tax rule, a certification requirement |
| **Domain invariant** | Always true in the domain, whatever the product chooses | A work order can't be closed before work is recorded |
| **Application policy** | One behavior the product selects among valid alternatives | How work orders are numbered |
| **Configurable policy** | An explicitly permitted choice, with its default and consequences | Whether a shop requires deposits |

Don't treat plausible AI-generated rules as established industry facts. An external constraint or invariant needs a cited source, and an external constraint also records the jurisdiction it applies in. The US is Durion's primary jurisdiction and Canada the second, but Durion aims to act globally, so one country's rule is never assumed to apply everywhere. AI proposals stay labelled as proposals until a steward approves them ([guide 7](07-domain-agents.md)).

*Proposed:* **A rule a program enforces has a formal form as well as its prose.** Whatever its kind, it gets a decision table or a typed expression in the product's rule language (chosen by an ADR), with examples that come out true, false, on the boundary and unknown. An external constraint may stay prose, with its evidence. [Guide 8](08-how-to-build.md) step 16 says how. *Source: The Board, 17 December 2026 (Technical domain map, Decisions from review, "What do the guidelines take from the backend and frontend ontology specifications?", point 6).*

*Proposed:* **Name each kind before writing its rules.** If a word covers several kinds of thing, split it into named kinds first, so one kind's rules never pass to another through a shared field. Say in the catalog which kinds are never combined. *Source: EP-DOM-02, Technical catalog policy [engineering-principles-domain-modelling](../../ontologies/technical/knowledge-catalog/policies/engineering-principles-domain-modelling.md), approved as a standard by The Board on 15 December 2026.*

*Proposed:* **Records of what happened are never altered.** Treat "append-only" as a domain invariant for every ledger concept (a movement, a payment, a received document): once recorded, it is never edited or deleted. A correction is a new record linked both ways to the one it corrects, and balances are worked out from the records. *Source: EP-DOM-06, same policy.*

*Proposed:* **A rule that differs between items is a configurable policy, declared on the item.** Record it once as data on the item, owned by the domain that owns the item, with a safe default for any item that declares nothing. Every side that uses the rule applies the same declared value. *Source: EP-DOM-13, same policy.*

## Human semantic stewardship (Established)

- The **Product Team is accountable** for its ontology.
- **Internal stewards** challenge assumptions, distinguish concepts and write precise definitions. They don't need to be practicing experts in the industry: AI-assisted interviews and observation connect them with practitioners.
- **Substantive changes** need approval under the team's agreed decision rights, which are reached by consensus, never by voting.
- **AI-generated work** stays subject to human accountability. AI must not make consequential decisions on its own.

*Proposed:* **Unconfirmed is not yet a fact.** Keep an imported line, a machine-extracted value or a draft in a staging record of its own, apart from the business record, so it never counts in totals until a named person confirms it. Every channel that creates a given business record goes through one creation path with one rule for spotting duplicates. *Source: EP-DOM-10, Technical catalog policy [engineering-principles-domain-modelling](../../ontologies/technical/knowledge-catalog/policies/engineering-principles-domain-modelling.md), approved as a standard by The Board on 15 December 2026.*

*Proposed:* **A person's matching decision sticks.** When records from different sources are matched by score, attach automatically only above a high threshold and when one candidate alone claims the record; send the middle tier to a person and keep unmatched items for a later try. Never overwrite a person's decision automatically, and merging or discarding records always needs a person. *Source: EP-DOM-11, same policy.*

## Decision records

- **ADRs** (Established): keep technical architecture decisions in ADRs, with links to the business decisions they implement.
- **DDRs** (Proposed: favored, not yet mandated): record material behavioral choices as Domain Decision Records in `knowledge-catalog/decisions/`. Record the context, the options, the choice, the reasons and the steward who approved it.

*Proposed:* **Write down what you chose not to build, and reasons you withdrew.** Record a deliberate non-goal as a decision, with its reason and what would make you revisit it; never half-build it. When a decision's reason turns out false but the choice stands, record the correction with the decision. *Source: EP-DOM-16, Technical catalog policy [engineering-principles-domain-modelling](../../ontologies/technical/knowledge-catalog/policies/engineering-principles-domain-modelling.md), approved as a standard by The Board on 15 December 2026.*

## Decisions while modelling (Proposed)

Before the catalog holds much, most decisions are about structure: where a capability sits, which domain holds a link, what a domain covers. Record them where they are owned, and carry each one through at once.

1. **Record it** in the owning domain map's "Decisions from review" table: the question as asked and the steward's answer. The answer is the decision; a proposal only becomes one here (or in a DDR).
2. **Carry it through in the same change:** the domain map's text, the context-map links it implies (tables and diagrams, on both sides of a link that crosses teams or products), the graph, and the generated views ([guide 9](09-capabilities-and-roles.md)). Don't wait to be asked.
3. **Don't stretch it.** Add only what the decision supports. If it names a team or domain but not a subdomain, use the subdomain the graph already uses and flag it for confirmation. If it names something the ontology doesn't model (an outside body, say), don't turn that into a link to a subdomain.
4. **List the knock-on effects** in the change description: other maps, READMEs, diagrams and documents the decision affects, fixed or left for later.

Decisions that change product behaviour later become DDRs (above).

## Derived edges are not authored facts (Proposed)

A derived edge is one a query or rule computes, such as "A requires B by way of C". It is not an authored fact. It lives only in the export's separate inferred graph, never in the authored graph. To adopt one as an authored edge, propose it like any other change, for the steward to decide. *Source: The Board, the Technical domain map's Decisions from review, 11 December 2026.*

*Proposed:* **Inference runs after the asserted graph is checked, and its results stay separate.** Write a derivation as an approved SPARQL `CONSTRUCT` query or a SHACL rule first. Each derivation has an id, a version and an owner, and every derived fact records which derivation and which source revision produced it. A model's judgement (a score, a chosen candidate) is never written into the asserted or the inferred graph. Missing facts are not negative facts: a query with no answer does not prove absence.

*Proposed:* **SWRL rules are optional,** and only where a SPARQL `CONSTRUCT` query or a SHACL rule cannot express the inference. Record the choice in a decision record with its limits, and keep the results in the separate inferred graph.

*Source for these two paragraphs: The Board's decision of 14 December 2026 on the runtime orchestration proposal (Technical domain map, Decisions from review); the open-world point is in the Technical Team's semantic-tooling addendum.*

> **Reference: this repository.** This repository's own plan leaves SWRL out (the semantic-tooling proposal, accepted by The Board on 11 December 2026). The paragraphs above are for products and do not change that.

## Change control (Established)

When behavior is inconsistent, or business meaning needs to change, work knowledge-first:

1. Consult the catalog.
2. Resolve and approve the rule.
3. Update the catalog.
4. Trace the affected capabilities through the knowledge graph.
5. Update the specifications, backend contracts, tests, code and affected tool metadata.

Knowledge-first change control applies to changes in **business meaning**. Ordinary implementation fixes don't need a new domain rule.

*Proposed:* **Approval freezes a business document; a change makes a new version.** After a quote, contract or specification is approved, a change creates a new version linked to the old one, which is marked replaced. Records that depended on the old version move to the new one only by a recorded step, and the evidence of the approval is kept unchanged. *Source: EP-DOM-09, Technical catalog policy [engineering-principles-domain-modelling](../../ontologies/technical/knowledge-catalog/policies/engineering-principles-domain-modelling.md), approved as a standard by The Board on 15 December 2026.*

*Proposed:* **Who owns a fact is a decision, never a setting.** How a fact is worked out may be configurable, but changing the method goes through change control, not a quiet switch. For each value, say whether a person may set it (and which role) or whether it is always derived and never edited. *Source: EP-DOM-14, same policy.*

## Intellectual capital (Established)

- Treat the curated catalog as **proprietary business intellectual capital** by default, subject to rights, licensing and explicit publication decisions.
- Reuse or share generic knowledge only where authorized.
- Don't assume rights to third-party reference material. Record its licence in `rag/manifest.yaml`.
