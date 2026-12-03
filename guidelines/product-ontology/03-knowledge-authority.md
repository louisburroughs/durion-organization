# 3. Knowledge authority and change control

Preserve business meaning independently of software implementation.

## Evidence is not policy (Established)

| | RAG | Knowledge catalog |
| --- | --- | --- |
| What it is | Reference evidence | The accepted product interpretation |
| Who adds to it | Anyone, with provenance | Stewards, after validation |
| Can an agent act on it as a rule? | No | Yes |

Research findings, interview notes and AI proposals are **evidence**. They become policy only when a steward approves them into the catalog.

## Four kinds of rule (Established)

The domain agent is a knowledge engineer: it researches what is possible and proposes how the application will behave. Every proposed rule should be classified as one of these:

| Kind | Meaning | Example |
| --- | --- | --- |
| **External constraint** | Imposed from outside: a regulation or standard | A tax rule, a certification requirement |
| **Domain invariant** | Always true in the domain, whatever the product chooses | A work order can't be closed before work is recorded |
| **Application policy** | One behavior the product selects among valid alternatives | How work orders are numbered |
| **Configurable policy** | An explicitly permitted choice, with its default and consequences | Whether a shop requires deposits |

Don't treat plausible AI-generated rules as established industry facts. An external constraint or invariant needs a cited source, and an external constraint also records the jurisdiction it applies in. The US is Durion's primary jurisdiction and Canada the second, but Durion aims to act globally, so one country's rule is never assumed to apply everywhere. AI proposals stay labelled as proposals until a steward approves them ([guide 7](07-domain-agents.md)).

## Human semantic stewardship (Established)

- The **Product Team is accountable** for its ontology.
- **Internal stewards** challenge assumptions, distinguish concepts and write precise definitions. They don't need to be practicing experts in the industry: AI-assisted interviews and observation connect them with practitioners.
- **Substantive changes** need approval under the team's agreed decision rights, which are reached by consensus, never by voting.
- **AI-generated work** stays subject to human accountability. AI must not make consequential decisions on its own.

## Decision records

- **ADRs** (Established): keep technical architecture decisions in ADRs, with links to the business decisions they implement.
- **DDRs** (Proposed: favored, not yet mandated): record material behavioral choices as Domain Decision Records in `knowledge-catalog/decisions/`. Record the context, the options, the choice, the reasons and the steward who approved it.

## Change control (Established)

When behavior is inconsistent, or business meaning needs to change, work knowledge-first:

1. Consult the catalog.
2. Resolve and approve the rule.
3. Update the catalog.
4. Trace the affected capabilities through the knowledge graph.
5. Update the specifications, backend contracts, tests, code and affected tool metadata.

Knowledge-first change control applies to changes in **business meaning**. Ordinary implementation fixes don't need a new domain rule.

## Intellectual capital (Established)

- Treat the curated catalog as **proprietary business intellectual capital** by default, subject to rights, licensing and explicit publication decisions.
- Reuse or share generic knowledge only where authorized.
- Don't assume rights to third-party reference material. Record its licence in `rag/manifest.yaml`.
