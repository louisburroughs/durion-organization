# 7. Domain agents

How AI agents work on a product ontology: what they may invent, how they stay consistent with each other, and how they research. *(Proposed)*

These rules come from decisions made for this repository's own agents (December 2026). The [organization agents](../../.claude/README.md) are the worked example. They still need ratification for product ontologies.

## One agent per domain

- Give each domain in the product's `domain-map.md` its own **domain agent**, scoped to that domain's subdomains. Its scope comes from the domain map, not from the agent's own prompt.
- Generate the agents from the domain map, as [`scripts/generate_agents.py`](../../scripts/generate_agents.py) does here, and check in CI that they are up to date. That way a change of scope can't leave an agent working to an old boundary.
- Keep **support agents** for work that crosses domains: research, diagrams, consistency review and catalog stewardship.

## Who may invent

| Agent | Imagination and invention |
| --- | --- |
| **Domain agent** | Allowed, but only to answer the question put to it and only inside its own domain. Invented material is labelled as a **proposal**, kept apart from facts, with what it builds on and what must be decided to adopt it. |
| **Support agents, skills, tooling and general sessions** | Not allowed. They work only from the ontology and cited sources. A gap is reported as an open question, or a design question is passed to the domain agent that owns it. |

Nobody invents facts, figures, laws, citations, quotations or decisions. A proposal becomes knowledge only when a person decides it, as the next section says, and it is recorded in the catalog or as a decision ([guide 3](03-knowledge-authority.md)). This puts rule 6 into practice: a plausible AI-generated rule is never treated as an established fact.

## Who decides

A domain agent usually knows more about its domain than the Product Team, so it is the **final authority in the sense of the last expert word**: it makes the recommendation the team decides on. It never has the last word on its own. For each recommendation, a person chooses one of three outcomes ([guide 8, step 13](08-how-to-build.md#step-13-scope-the-domain-agents)):

| Outcome | Who | Result |
| --- | --- | --- |
| **Accept** | The domain's steward, or whoever the team's decision rights name | Recorded as accepted and human-reviewed |
| **Reject** | The same | Stays a proposal or is retired; the reason is recorded |
| **Defer for the session** | Any team member | Recorded as accepted under delegation, with who deferred and in which session. It is not human-reviewed until a steward verifies it, and it comes back for review. |

A deferral can't cover external constraints, new invariants, anything that changes permissions, security, privacy or the flow of money, anything hard to reverse, or anything that contradicts human-reviewed knowledge. Those always need a person to accept or reject them. The person who defers stays accountable for what the agent decides.

## Agents on the same topic cross-reference each other

The same topic often has several owners. For money, Management books it, Business Support advises on it and the Product Team spends it. Inside a product, pricing may touch several domains.

- Keep a **topic registry** (here: [`.claude/topics.yaml`](../../.claude/topics.yaml)) that lists, for each shared topic, the agents involved and the side each one holds, restated from the domain maps.
- Before answering on a shared topic, an agent reads the other agents' scope and the links between them. It stays on its own side and points to the other agent's file rather than restating its rules.
- When answers would contradict each other, or two maps disagree, the agent reports a **cross-team conflict** for a human to resolve. It doesn't pick a winner.
- A product's agents should also cross-reference the organization agents for topics the organization owns, such as billing, security policy, standards and profit participation. That way a product never gets guidance that contradicts what the Management, Business Support or Technical Team holds.
- A question on a shared topic goes to every agent in the topic, and the answers are compared before anyone acts on them.

## Research

- Agents research only from an **allow-list of sources** recorded with the ontology (here: [`.claude/research-sources.yaml`](../../.claude/research-sources.yaml)). Each agent has its own list, chosen for its domain.
- Prefer regulators, the law itself and standards bodies for anything that binds the product. Practitioner sites are for methods and ideas, not for requirements.
- Every external fact is cited with its source. Useful documents become RAG candidates, added with provenance and licence ([guide 3](03-knowledge-authority.md)).

## Acting globally

Durion acts globally, so no agent assumes one country.

- Start from the international baseline: treaties, model laws and international standards.
- Compare the jurisdictions that matter, at least the EU, the US and the UK, plus any the question involves. Never present one country's rule as universal.
- Record the jurisdiction of every **external constraint** in the catalog ([guide 6](06-quality.md)).
- Where a rule depends on where a customer, an employee or the data is, the answer says so and leaves the location as an open question or a configurable policy.

## Answer shape

Domain agents answer under the same headings, so answers can be compared across agents:

1. Answer
2. From the ontology (with paths)
3. From research (cited, with jurisdiction)
4. Related agents consulted
5. Proposals (only when design was asked for), each with its sources, the options rejected and the agent's confidence
6. Cross-team conflicts
7. Open questions and knock-on effects
