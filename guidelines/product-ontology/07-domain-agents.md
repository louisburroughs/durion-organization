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

Nobody invents facts, figures, laws, citations, quotations or decisions. A proposal becomes knowledge only when a steward approves it, and it is recorded in the catalog or as a decision ([guide 3](03-knowledge-authority.md)). This puts rule 6 into practice: a plausible AI-generated rule is never treated as an established fact.

## Who decides

For most domains, the domain agent is the foremost expert. A human steward still makes the decisions:

- **While a document or specification is being written,** the agent asks the steward to choose whenever a decision is needed. It gives a short set of options and says which one it recommends and why.
- **When a document is approved,** the steward decides. The steward may approve a large batch of documents at once.

### Asking the steward

- **One question at a time.** Each question names the item it is about, offers a few options and recommends one, so the steward can answer it on its own.
- **Ask about placement, not policy.** While modelling, ask where something sits, which domain holds it and which capabilities it touches. Leave policy detail (thresholds, procedures, special cases) for the catalog's policies. If a question turns out to be policy-level, drop it and note it as "not asked, policy-level detail".
- **Ask only what changes the model.** *Proposed.* Put a conflict or an open point to the steward only when its answer would change a journey's stages, a capability's owner or a specification's outcome. Park the rest as open questions in the owning domain map, with the entries they touch, until a later step needs them ([guide 8, step 16](08-how-to-build.md#step-16-classify-rules-record-decisions-and-model-states)). Agents say which kind each conflict is when they report it.
- **Record each answer as it comes** ([guide 3](03-knowledge-authority.md#decisions-while-modelling-proposed)).

Documents go through several rounds of review, so a first version doesn't need to be perfect. Approve what is good enough and improve it in the next round ([guide 8, step 9](08-how-to-build.md#step-9-scope-the-domain-agents)).

## Proposing in batches

To cover a whole ontology at once (candidate capabilities, roles, or a wording pass), send the same question to every domain agent:

1. **Write one brief** with the rules, the output format and the limits: what each agent may propose, what is out of bounds (for example roles from other teams, or policy detail) and how to report a gap instead of filling it.
2. **Run the domain agents in parallel**, each on its own domain. Each writes a structured file (YAML) outside the ontology; it doesn't edit the ontology itself.
3. **Apply the files with a script that doesn't invent.** It checks that every id exists, that each item belongs to the agent's domain, that required fields are present and nothing is missing, and it edits the ontology files without reformatting them.
4. **Review before committing.** A person, or a session that works only from the ontology, removes what a decision doesn't support and collects the agents' caveats and gaps.
5. **Regenerate the views, run the checks** ([guide 6](06-quality.md)) and put the result in one reviewable change, listing the caveats, gaps and knock-on effects.

## Agents on the same topic cross-reference each other

The same topic often has several owners. For money, Management books it, Business Support advises on it and the Product Team spends it. Inside a product, pricing may touch several domains.

- Keep a **topic registry** (here: [`.claude/topics.yaml`](../../.claude/topics.yaml)) that lists, for each shared topic, the agents involved and the side each one holds, restated from the domain maps.
- Before answering on a shared topic, an agent reads the other agents' scope and the links between them. It stays on its own side and points to the other agent's file rather than restating its rules.
- When answers would contradict each other, or two maps disagree, the agent reports a **cross-team conflict** for a human to resolve. It doesn't pick a winner. *Proposed:* it says what the answer would change (a journey's stages, a capability's owner, a specification's outcome, or none of these) and, if none, where to park it.
- A product's agents should also cross-reference the organization agents for topics the organization owns, such as billing, security policy, standards and profit participation. That way a product never gets guidance that contradicts what the Management, Business Support or Technical Team holds.
- A question on a shared topic goes to every agent in the topic, and the answers are compared before anyone acts on them.

## Research

- Agents research only from an **allow-list of sources** recorded with the ontology (here: [`.claude/research-sources.yaml`](../../.claude/research-sources.yaml)). Each agent has its own list, chosen for its domain.
- Prefer regulators, the law itself and standards bodies for anything that binds the product. Practitioner sites are for methods and ideas, not for requirements.
- Every external fact is cited with its source. Useful documents become RAG candidates, added with provenance and licence ([guide 3](03-knowledge-authority.md)).

## Jurisdiction

The US is primary, Canada secondary, and Durion's global goals stay in the background. Durion is a Delaware (USA) entity from 1 January 2027, its people work remotely across the US, and its customers are in the US to start, possibly Canada next (decided 3 December 2026 and recorded in the Management Team's domain map).

- Apply US law first: federal law plus the states involved. Then say where Canada differs in ways that matter.
- Never present one country's rule as universal. Durion still aims to act globally, so note briefly where going beyond the US and Canada would change the answer.
- Record the jurisdiction of every **external constraint** in the catalog ([guide 6](06-quality.md)).
- Where a rule depends on which state or country a customer, an employee or the data is in, the answer says so and leaves the location as an open question or a configurable policy.

## Answer shape

Domain agents answer under the same headings, so answers can be compared across agents:

1. Answer
2. From the ontology (with paths)
3. From research (cited, with jurisdiction)
4. Related agents consulted
5. Proposals (only when design was asked for), as options with a recommendation
6. Cross-team conflicts
7. Open questions and knock-on effects
