# Standing brief: take your capabilities through phases 5 to 8 for one journey

You are a domain agent. Your prompt names a **journey**, the **capabilities** in your domain that it uses and what each still lacks, and a **notes file** to write. For each capability, write what it lacks, in this order, each from the one before: **catalog entry → specification → contract → tool design**. Finish one capability before starting the next. Everything is `status: draft`, `steward: TBD`; nothing is agreed until the steward approves it.

Read first: the journey in its team's `domain-models/journey-map.md`; your domain map and context map; your team's `knowledge-catalog/index.md` (what already exists, including rules and glossary terms to reuse); the four templates in `ontologies/_templates/` (`catalog-entry.md`, `contract.md`, `errors.md`, `tool-operations.yaml`), whose header comments govern. Finished examples: `ontologies/management/knowledge-catalog/capabilities/new-hire-intake.md` and the files of the same name in `specifications/`, `contracts/` and `../tools/operations/`.

## Rules that hold for every file

- **Sources.** State only what the graph, a domain, context or journey map, a recorded decision, a catalog entry or a RAG document supports, and cite it. You may invent only *shape* (how things are named and grouped), labelled *Proposed:*. Never invent a rule, number, time limit, law, threshold, citation or decision. Where nothing supports a line, write "Open" and list it under Open questions.
- **The operating model is evidence, not policy.** Where it and a domain map disagree, the domain map records the later decision.
- **No personal data, ever.** Name facts by kind ("the new employee's identity"), flag them, name the subdomain that holds them. No vendor or product names.
- **Where, not who.** A subdomain is where a responsibility sits; it does not act. Roles (graph `Actor` nodes) act; a role is not a person.
- **Jurisdiction.** US first (Delaware for the entity, federal plus the states involved, which are not listed), then where Canada differs. Name the jurisdiction of every legal point. If the RAG holds no source for a legal point, do not state the law: list it under `evidence_needed`.
- **Your team's folder only.** Never edit a graph, a domain or context map, a `glossary.md`, an `errors.md`, an `index.md`, a `README.md`, or another team's or another agent's files. Never run git.
- **Plain writing.** Follow `.claude/skills/write-plainly/SKILL.md`. Entries, scenarios, `when_to_use` and permission descriptions are read by people who are not specialists: short sentences, everyday words, the point first. Cite a law, standard or research note and say in a sentence what it means here; don't copy it.
- Vocabulary: Team (never Pod), TMLU, Durion Software Solutions.

## 1. Catalog entry: `knowledge-catalog/capabilities/<slug>.md`

Front matter `id: <prefix>:catalog/capability/<slug>`, `status`, `steward`, `version: 0.1.0`, `graph_nodes: [<capability id>]`, `sources`. Sections, as in the example: one or two sentences on what the business can do (from the graph description, meaning unchanged); Where it sits; Roles (accountable and contributing, from the graph, candidates); How it is done (mode and provider from the graph, candidates); Starts when; Ends when; Exceptions; Rules it depends on (links); Used by (journeys and stages); Specification (link); Contract (link); Open questions.

**Rules.** Link existing policies and invariants (any team's catalog). Write a new `policies/<slug>.md` or `invariants/<slug>.md` only for a rule a domain map, a "Decisions from review" row or the operating model states, in the team whose domain owns it, with `rule_kind` (`external-constraint`, `invariant`, `application-policy`, `configurable-policy`) and `sources`. An external constraint or invariant must cite a source the repository holds. A rule you need and cannot source is an open question, not an entry.

## 2. Specification: `knowledge-catalog/specifications/<slug>.feature`

Gherkin, starting with the comment lines `# id: <prefix>:catalog/specification/<slug>`, `# status: draft`, `# steward: TBD`, `# capability: <capability id>`. Two to five scenarios, each a **business outcome** (no screens or clicks), using roles and glossary terms. Cover the normal case and the exceptions recorded decisions settle. Where behaviour depends on something undecided, write no scenario: it is an open question in the entry.

## 3. Contract: `knowledge-catalog/contracts/<slug>.md`

To `ontologies/_templates/contract.md`, `contract_kind: capability`. Number the preconditions and guarantees; each cites the scenario or entry behind it.

- **Error codes:** `<prefix>.<class>.<condition-slug>`; classes `not-ready`, `declined`, `not-permitted`, `not-found`, `withdrawn`, `provider-unavailable`, `undecided` (no rule exists yet: stop and raise the open question). Reuse a code that exists in a team's `contracts/errors.md`; put each new one in your notes (`errors`), and the main session adds it to `errors.md`. Give every failure your operations will need a code now, so the tool design has none missing.
- **Related capabilities:** edges to other capabilities of this journey, only where sources show them: `A requires B` (a precondition of A holds only because B produced it), `A precedes B` (mere order; not for a pair already `requires`), `A triggers B`, `A parallel_with B`. Report each in your notes (`edges`).
- **Cross-domain contracts.** Where your capability hands something to another domain **and a context-map row carries it**, and you are on the side that owns what is exposed, and no cross-domain contract for that row exists yet: write one, `contracts/<owner-subdomain>-to-<other-subdomain>-<what>.md`, copying the row exactly. Where no context-map row exists, do not invent the link: report it in your notes (`handovers_without_row`).

## 4. Tool design: `tools/operations/<slug>.yaml`

To `ontologies/_templates/tool-operations.yaml`; valid YAML (quote strings that hold a colon). Nothing is implemented: this is what a tool, a bought product or a provider hand-over must offer.

- `mode`, `provider`: copied exactly from the graph node. `realization: not_decided`, except `provider_handover` when the provider is `third-party`.
- The smallest set of operations that carries the contract out (usually 2 to 5). Operation id `<prefix>:operation/<slug>/<action>`, permission `<prefix>:permission/<slug>/<action>` (one each, same action). The action's verb is one of: query `read`, `list`, `check`; command `request`, `record`, `propose`, `approve`, `decline`, `issue`, `publish`, `hand-over`, `withdraw`, `dispose`; event `notify`.
- **By mode** (the validator checks): `ai-led-human-approved`: every command has `approval` with `required: true`, `moment: before_effect`, an `approver_role`; approving is its own `approve-…` operation, never `unattended`. `ai-autonomous`: commands `unattended`, approval `moment: after_effect`. `ai-assisted`: no command `unattended`. `human-only`: `ai_agent: none`. `deterministic`: no approval block needed. A query never has one. A provider hand-over has a `hand-over-…` operation and a `record-…` of what comes back.
- A request that another team's role makes of your capability is an **input fact or a consumed event, not a command with an approval**: an approval there would read as a gate.
- `preconditions`, `guarantees`: the contract's numbers. `errors`: full codes (existing, or new ones in your notes). `callers.roles`, `approver_role`: role ids in a graph. `from`/`to`: a subdomain id, a role id, `external party: <kind>`, or `open`.
- **Events:** only by reference to an existing cross-domain contract, and **only on the emitting side**: id `<your prefix>:event/<slug>/<fact-slug>`, `direction: emits`. Do not write `consumes` entries; name what you consume as input facts.
- `when_to_use` plus `when_not_to_use`: eight sentences at most. Where the contract is open, `open: true` with an `open_note`.

## 5. Notes file (required; valid YAML; quote every string)

```yaml
run: "<your run name>"
files: ["paths you wrote"]
glossary_terms:               # terms your files use that no glossary has
  - {team: "mgmt|bss|tech|pt", term: "...", definition: "...", related: "..."}
errors:                       # every NEW error code
  - {code: "...", meaning: "...", raised_by: ["contract ids"], caller_next: "...", retry: "yes|after change|no", basis: "catalog id or decision, or none (undecided)"}
edges:                        # capability to capability
  - {from: "...", type: "requires|precedes|triggers|parallel_with", to: "...", why: "...", basis: "file or decision"}
shared_terms:                 # cross-domain contracts only
  - {contract: "...", term: "...", glossary: "mgmt|bss|tech|pt"}
permission_descriptions:      # one per permission: a sentence a person reviewing access understands
  "<permission id>": "..."
access_capabilities:          # job-shaped bundles of YOUR permissions, described as work
  - {id: "<prefix>:access/<slug>", label: "...", description: "...", permissions: ["..."], roles: ["role ids"], basis: "owned_by|contributes|cross-team-caller"}
evidence_needed:              # legal or outside points with no source in the RAG
  - {point: "...", jurisdiction: "...", kind_of_source: "..."}
handovers_without_row:        # something crosses a domain boundary and no context-map row carries it
  - {from: "...", to: "...", what: "..."}
for_steward:                  # ONLY what would change a journey's stages, a capability's owner or a specification's outcome
  - {question: "...", would_change: "..."}
parked:                       # everything else, with the domain map whose open questions should hold it
  - {point: "...", park_in: "..."}
conflicts: ["cross-team contradictions you met; report, do not resolve"]
```

Reply in under 150 words: files written, and the one open question that matters most.
