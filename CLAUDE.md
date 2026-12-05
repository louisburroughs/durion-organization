# CLAUDE.md

Guidance for AI agents working in this repository.

## What this repository is

The organization ontology of **Durion Support Services**: how the company is organized, written so that people and AI agents can both use it. It is owned by the **Management Team (Governance)**. It is not a product's ontology: product ontologies live with their Product Teams. It does hold the **rules and guidelines every product ontology follows**, in [`guidelines/product-ontology/`](guidelines/product-ontology/README.md).

Durion's operating model, in one paragraph: Durion is an industry-agnostic software company building AI-native products, each on a product ontology (RAG, knowledge graph, knowledge catalog and MCP tools). **Product Teams approximate autonomous enterprises**: they own a product end to end, have no managers, decide by consensus and share in their product's profits. Three teams make that autonomy work:

- **Management Team:** reserved authority, not line management. Strategy, governance, product portfolio, capital, finance transactions, investors, risk and compliance, standards approval, employment, payroll and benefits, and the corporation's own operations (workplace technology and procurement). Activities for the corporation belong here; advice and guidance for Product Teams belong to Business Support.
- **Business Support Team:** a back office that Product Teams use as customers. It provides advice and services (financial advice, legal, coaching and advice, people enablement, marketing and analytics methods, procurement advice, data and security). It enables rather than gates.
- **Technical Team:** a lab and talent pipeline. It owns practices and tooling, not execution, and runs nothing in production. It demonstrates rather than polices.

The source document is [`ontologies/management/rag/sources/Durion_Organizational_Operating_Model_Rev8.md`](ontologies/management/rag/sources/Durion_Organizational_Operating_Model_Rev8.md). It is a working draft, not ratified policy. Where it and a domain map disagree, the domain map records the later decision.

## Layout

```
ontologies/
  README.md                 how the five layers fit together
  _schemas/                 knowledge-graph format (README) and JSON Schema
  _templates/               domain-model.md, catalog-entry.md, contract.md, errors.md, tool-operations.yaml, tools-README.md
  <team>/                   management | business-support | technical | product-team
    README.md               team scope; domains, subdomains and domain agents from the domain map
    domain-models/
      domain-map.md         domains, subdomains, scope decisions, decisions from review
      context-map.md        subdomain links, coupling, external parties, other teams
      capability-map.md     candidate capabilities per subdomain (generated from graph.yaml)
      role-map.md           candidate roles per domain (generated from graph.yaml)
      journey-map.md        candidate journeys per domain (generated from graph.yaml)
      competency-questions.md  questions the ontology must answer, with the result of the last test (not for the Technical Team yet)
      diagrams/*.dot        Graphviz sources (edit these)
      diagrams/*.svg        rendered from the .dot files (never edit by hand)
    rag/manifest.yaml       every RAG document, with provenance
    rag/sources/            the documents
    knowledge-graph/graph.yaml
    knowledge-catalog/      index.md (generated), log.md, glossary.md, capabilities/, policies/, invariants/, state-models/, specifications/, contracts/
    tools/                  tool design (nothing implemented): operations/<capability-slug>.yaml (hand-written), permissions.yaml and access-capabilities.yaml (assembled), lexicon.yaml (generated)
guidelines/
  product-ontology/         rules for every product ontology (README + guides 01–07 and 09), how-to guide 08 and appendix
poster/                     v1 (original raster) and v2 (vector, current)
scripts/validate_graphs.py  checks every graph.yaml
scripts/generate_agents.py  writes the domain agents and .claude/README.md from the domain maps
scripts/generate_capability_maps.py  writes each team's capability-map.md, role-map.md and journey-map.md from its graph.yaml
scripts/validate_catalog.py  checks every knowledge catalog against the graphs, the RAG manifests and itself
scripts/generate_catalog_index.py  writes index.md for each knowledge catalog and each of its folders
scripts/journey.py          takes one journey through phases 5 to 8: `next` (which journey), `plan` (the worklist and agent runs), `apply` (carries the agents' notes into errors.md, the glossaries, the graphs and the tools files, runs every check, writes the review notes)
scripts/validate_tools.py   checks every tool design against the graphs, the contracts and the error vocabularies
scripts/generate_tools.py   assembles each team's permissions.yaml, access-capabilities.yaml and lexicon.yaml from its operations files
.claude/
  README.md                 index of agents, skills and the research allow-list (generated)
  research-sources.yaml     every external site agents may research, per agent
  topics.yaml               topics shared across teams, and which agents cover each
  agents/                   29 domain agents (generated) + 4 support agents (hand-written)
  skills/                   workflow skills
```

Start with a team's `domain-models/domain-map.md`. It is the most up-to-date description of that team.

## How knowledge moves through the layers

1. **RAG** holds evidence. It is never policy on its own.
2. **Domain models** are where a model is drafted and discussed. Everything there is `status: draft` until the Management Team agrees it.
3. Once agreed, meaning goes into the **knowledge catalog** (authoritative) and concepts and relationships go into the **knowledge graph**.
4. **Tools** come last. Until something is built or bought they are a *tool design* written from the contracts (`tools/`, a Technical Team proposal): what a tool, a bought product or a provider hand-over must offer.

Don't skip steps. In particular, **don't change a `graph.yaml` to reflect a draft domain model** unless asked. The graphs hold each team's domains and subdomains (`Domain` and `Subdomain` nodes, decided in December 2026) and candidate capabilities (`Capability` nodes, `part_of` their subdomain, `relates_to` the nodes they span; candidates until agreed); when a domain map changes, the `change-subdomain` skill covers the graph too.

## Conventions

**Vocabulary:**
- **Team**, never "Pod". The member agreement is the **Team Member Letter of Understanding (TMLU)**, never "PMLU".
- **Portfolio** always means the *product* portfolio. Financial holdings are "investments" or "capital".
- **Durion Support Services** is the company name. "Durion Software Solutions" is wrong.

**Subdomains are not roles.** A domain or subdomain says where a responsibility lives; it is not a person and does not act. Write "X sits in" or "X is handled in" a subdomain, and ask "where does X sit", not "who does X". Who does the work is a role question. **A role is not a person or a position:** it is a named set of responsibilities that someone holds; one person may hold several roles and one role may be held by several people or rotate. Candidate roles are in each team's `role-map.md`, none agreed yet, so until a role is agreed, park role questions in the Management domain map's open questions instead of answering them with a subdomain.

**Jurisdiction: the US is primary, Canada secondary, global goals in the background.** Durion Support Services is a Delaware (USA) entity from 1 January 2027, its people work remotely across the US, and its customers are in the US to start, possibly Canada next. For legal, tax, employment, privacy or trade questions, apply US law first (Delaware for the entity; federal law plus the states involved for people and customers), then say where Canada differs. Always name the jurisdiction a rule comes from and never present one country's rule as universal. Durion still aims to act globally: note briefly where going beyond the US and Canada would change the answer, without researching it in depth unless asked. Which US state a rule depends on stays an open question when it isn't known. Published base pay for every role is benchmarked to the South Carolina market in the US, and to the market of the corporate headquarters in each other country or region; that is a pay benchmark, not a statement of where people work.

**Knowledge-graph ids:** `<prefix>:<kind>/<slug>` with prefixes `mgmt`, `bss`, `tech`, `pt` (the team node is `<prefix>:team`; domains are `<prefix>:domain/<slug>`, subdomains `<prefix>:subdomain/<slug>`, capabilities `<prefix>:capability/<slug>`, roles `<prefix>:role/<slug>` (type `Actor`) and journeys `<prefix>:journey/<slug>` (type `Journey`)). Ids are stable: rename the `label`, never the id. Only the node and edge types listed in [`ontologies/_schemas/README.md`](ontologies/_schemas/README.md) are allowed; add a type there and to the JSON Schema before using it.

**Front matter:** domain models and catalog entries start with YAML front matter (`id`, `status`, `owner`/`steward`, `version` or `sources`). Statuses: `draft`, `proposed`, `accepted`, `retired`.

**RAG:** add every document to the team's `rag/manifest.yaml` (id `<prefix>:rag/<slug>`, kind, path, owner, licence, reviewed date). Prefer adding a Markdown text copy next to binary documents for retrieval. Don't commit material you aren't licensed to store.

**Context-map design rules** (apply them when adding links):
- Subdomains inside one domain may share a model. Between domains, only agreed messages cross.
- External parties always connect through an anti-corruption layer.
- Product Teams are customers. Interfaces to them are services or published constraints with help to meet them, never routine approval gates.
- The only constraints a team must accept as they are: Management-approved standards, Business Support's security and privacy policies, and legal and financial obligations.

## Agents, skills and the invention rule

There is one **domain agent** per domain (for example `mgmt-finance-investor-relations` or `pt-product-development`), generated from the domain maps. There are also four **support agents** (`research-librarian`, `context-map-cartographer`, `ontology-consistency-reviewer`, `knowledge-steward`) and a set of workflow **skills**. The full list is in [`.claude/README.md`](.claude/README.md).

- **Only domain agents may use imagination and invention**, only to answer the question put to them, and only inside their own domain. They label invented material as **Proposals**, kept apart from facts and cited evidence.
- **Everyone else works only from the repository and cited sources:** the main session, the support agents and every skill. When something is missing, report it as an open question. For a design question, use the `route-to-domain-agent` skill to send it to the agent that owns it.
- Nobody invents facts, figures, laws, citations or decisions. A proposal becomes a decision only when it is recorded in a "Decisions from review" table.
- **Agents on the same topic cross-reference each other.** `.claude/topics.yaml` groups agents from different teams that cover the same topic (money and books, pricing limits, billing, people, security and others). Each agent checks the others before it answers and reports contradictions as **Cross-team conflicts** instead of resolving them. For a topic question, consult every agent in the topic.
- External research uses only the hosts in `.claude/research-sources.yaml`.
- After changing a domain map, run `python3 scripts/generate_agents.py`. Never hand-edit a generated agent.

## Product ontology guidelines

- Each rule is tagged **Established** (current practice) or **Proposed** (needs ratification). Keep that distinction when editing: never upgrade a proposed rule to established without a recorded decision.
- The guidelines are approved by the Management Team's Standards subdomain and proposed by the Technical Team. Their wording comes from the operating model (sections 03–08) or from a recorded decision; cite the source when adding a rule. Rules 16–18 (agents, cross-referencing, jurisdiction) come from this repository's agent decisions, and guide 7 covers them. Rules 19–23 (where versus who, capabilities and roles, carrying decisions through, generated views, journeys) come from how this repository's ontology was built, and guides 3, 7 and 9 cover them. Rule 24 (abstract and concrete journeys) comes from the decisions of 4 and 5 December 2026, and guide 9 covers it.
- When working on a product's ontology elsewhere, follow these guidelines and the [one-page summary](guidelines/product-ontology/README.md#the-rules-on-one-page).

## Editing diagrams and tables

- The `.dot` files in `domain-models/diagrams/` are the source. After editing one, regenerate its SVG from that `diagrams/` folder:
  ```sh
  dot -Tsvg context-map.dot -o context-map.svg
  ```
  Then render it to a PNG and look at it before committing: overlapping labels and tangled layouts are common.
- Each `context-map.md` table mirrors a `.dot` file. Change both in the same commit, and keep the counts in the text and image `alt` attributes (subdomains, links, external parties) correct.
- A link between two teams appears in **both** teams' context maps. Update both.

## Checks

```sh
python3 scripts/validate_graphs.py         # needs PyYAML; uses jsonschema if installed
python3 scripts/generate_agents.py --check # domain agents match the domain maps
python3 scripts/generate_capability_maps.py --check # capability, role and journey maps match the graphs
python3 scripts/validate_catalog.py        # catalog ids, links, sources, graph nodes and error codes resolve
python3 scripts/generate_catalog_index.py --check # catalog index.md files match the entries
python3 scripts/validate_tools.py           # tool designs: ids, graph and contract references, error codes, approval rules per mode
python3 scripts/generate_tools.py --check   # permissions, access capabilities and lexicon match the operations files
```

The first checks the schema, id prefixes, duplicate ids and edges to missing nodes; run it before every commit that touches a graph. The second fails if a domain map changed without regenerating the agents. The third fails if a graph's capabilities, roles or journeys changed without regenerating the capability, role and journey maps (`python3 scripts/generate_capability_maps.py`; never hand-edit a `capability-map.md`, `role-map.md` or `journey-map.md`). The fourth checks every catalog entry: front matter and id against its path, links, sources (RAG and catalog ids), `graph_nodes`, that a capability entry has its specification, and that every error code a contract uses is defined; it prints coverage. The fifth fails if a catalog entry changed without regenerating the `index.md` files (`python3 scripts/generate_catalog_index.py`; never hand-edit an `index.md`). The sixth checks every `tools/operations/*.yaml`: its capability, contract, roles and error codes exist, its mode and provider equal the graph's, its precondition and guarantee numbers exist in the contract, and its approvals follow the rule for the capability's mode; it prints warnings (events the other side does not mirror) and coverage. The seventh fails if an operations file changed without reassembling `permissions.yaml`, `access-capabilities.yaml` and `lexicon.yaml` (`python3 scripts/generate_tools.py`; in the first two, edit only descriptions and mark them `described: true`; never hand-edit `lexicon.yaml`). All seven run in CI on every pull request and on pushes to `main` (`.github/workflows/checks.yml`).

## Working agreements

- Work on a branch and open a pull request against `main`. Don't push to `main`.
- When a decision changes something, look for its knock-on effects in the other teams' maps, the READMEs and the poster, and either fix them in the same PR or list them in the PR description.
- Ask rather than guess when a change shifts responsibility between teams. Record the answer in the domain map's "Decisions from review" table.
- When a decision is recorded, add the context-map links it implies (tables and diagrams, in both teams' maps) in the same piece of work, without waiting to be asked. Where a decision names a team but not a subdomain, use the subdomain the capability graph uses and list it in the PR for confirmation.
- **Use the `run-journey` skill** (`.claude/skills/run-journey/`: one plan, one standing brief, two agent passes, one apply step) for every journey, so each is done the same way. When a journey is taken through phases 5 to 8 of the how-to, run the phases in one piece of work, without stopping between them for a go-ahead. Put a question to the steward only where its answer would change a journey's stages, a capability's owner or a specification's outcome (how-to step 16); park the rest and carry on. Open the pull request at the end.
- Never store personal data here: no individual TMLUs, personnel records or coaching content. Teams keep their own TMLUs; the Management Team keeps originals for termination cases elsewhere.

## Known gaps

- The knowledge graphs hold teams, domains, subdomains and **candidate capabilities** (683 `Capability` nodes proposed by the domain agents, `props.status: candidate`; none is agreed yet; each carries a proposed degree of automation, `props.mode` (deterministic, AI-autonomous, AI-led and human-approved, AI-assisted or human-only, with optional `props.mode_secondary`) and `props.provider` (in-house or third-party expert service): 94 deterministic, 69 AI-autonomous, 264 AI-led and human-approved, 217 AI-assisted, 39 human-only; 33 third-party) and **candidate roles** (138 `Actor` nodes with ids `<prefix>:role/<slug>`, proposed by the domain agents, each `relates_to` the domains it works in; every capability but one is `owned_by` an accountable role, and contributing roles `relates_to` it; only the CEO, the CTO, the board member, the outside auditor and the registered agent are named in a domain map, and none is agreed yet) and **candidate journeys** (544 `Journey` nodes with ids `<prefix>:journey/<slug>`, proposed by the domain agents, each `relates_to` its home domain and `uses` capabilities from any team in ordered stages; every capability is used by at least one journey; 667 stages carry a *gap*, a missing capability or open question; none is agreed yet). Concepts and rules are in them only for the first slice (the journey *Hiring a team member*, below); entities are not in them yet, and links between teams appear only as the capabilities' `relates_to` edges and that slice's typed edges.
- `product-team/` is generic: it describes how every Product Team runs. No product's own ontology exists yet; Workshop (for Positivity) is the expected first one, and it lives with the product, not here.
- The knowledge catalogs hold only the first slice of phase 5: draft entries for the journey *Hiring a team member* (`pt:journey/member-hiring`): 19 capability entries, 19 Gherkin specifications (85 scenarios), 7 policies and 2 invariants across Management, Business Support and Product Team, all `status: draft` with no steward named; the agents' review notes are in `ontologies/product-team/domain-models/reviews/member-hiring-phase-5.md`. Outside evidence for the slice is in the Management and Business Support RAG (three research notes on employment eligibility, background checks, and selection and applicant records, with 53 linked sources; US and Canada at federal level only, no state or provincial law). The three teams' glossaries hold the slice's terms as drafts (36 added). No state model yet, and the limits for pricing, outside buying and delegated signature are not yet defined. The same journey is the first slice of phase 6: 25 draft contracts (19 capability contracts and 6 cross-domain contracts, written to the proposed `ontologies/_templates/contract.md`) and a draft error vocabulary per team (56 codes, `contracts/errors.md`); in the graphs, its 9 rules (`Rule`), 19 specifications and 25 contracts (`Document`) and the 43 glossary terms (`Concept`) are nodes, with `governed_by`, `documented_by` and `relates_to` edges and 43 typed edges between its capabilities (`requires`, `precedes`, `triggers`, `parallel_with`). The offer of employment (`mgmt:capability/offer-of-employment`, decided on 4 December 2026 to sit with the Management Team in Talent acquisition) was added from the contracts; whether it comes before or after the checks and approval is to be decided. The template, the error scheme and the graph representation are Technical Team proposals, not approved standards; the agents' questions for the steward, the hand-overs with no context-map row and the parked points are in `ontologies/product-team/domain-models/reviews/member-hiring-phase-6.md`.
- Phase 7 (check and keep current) has been run once, on the same journey: the catalog check and the generated indexes cover every catalog, each catalog has a `log.md`, and 24 competency questions for the journey were proposed and tested by three domain agents (5 answered, 16 partly, 3 not; `domain-models/competency-questions.md` in Management, Business Support and Product Team). Not done: no `stale_after` dates or verification records, no scheduled freshness check, no check that a contract's "Related capabilities" table matches the graph's typed edges, and no competency questions outside that journey.
- Phase 8 (tools) has been run once, on the same journey, **as a design only: nothing is implemented, built or bought.** Each of the 19 capabilities has `tools/operations/<slug>.yaml` (68 operations, 50 of them marked open where a contract is open; 68 permissions, 32 of which touch personal data; 28 access capabilities; a lexicon of the 43 glossary terms), all `status: draft` and written to a Technical Team proposal, not an approved standard. Each file carries a *proposed* `realization` from the Technical Team's Component sourcing agent (11 buy, 3 build, 2 manual, 1 provider hand-over, 2 not decided), grouped into four applications (a publishing application, a hiring and employment application, a team register Durion builds, a team budget application); none is decided. The proposal, the questions for the steward, 17 error codes the operations need and no contract defines, the 20 event references whose two sides do not yet use the same id, and the parked points are in `ontologies/product-team/domain-models/reviews/member-hiring-phase-8.md`. Not done: no OpenAPI, no MCP tool catalog, no graph nodes for operations or permissions, no review of the AI-agent and personal-data flags by Data Management & Security, and no tool design outside that journey.
- A second journey, *Employing a person a team has selected* (`mgmt:journey/new-hire-employment`), was taken through phases 5 to 8 in one standard run (`run-journey`), adding 14 capabilities across all four teams (the Technical Team's first catalog entries). **Totals for the two journeys:** 33 of 680 capabilities have an entry, a specification (136 scenarios), a contract and a tool design; 39 contracts (33 capability, 6 cross-domain), 15 policies and 2 invariants (4 of the policies are external constraints resting on two new research notes, US and Canada federal only), 111 error codes, 86 glossary terms, 82 typed capability edges, 117 operations (93 marked open) with 117 permissions (75 touch personal data) in 53 access capabilities, and 48 competency questions (11 answered, 30 partly, 7 not). Proposed realization: 21 buy, 7 build, 2 manual, 1 provider hand-over, 2 not decided, in five applications (the four above plus workplace access and devices). All draft, none agreed, nothing implemented. The second journey's review notes (`ontologies/management/domain-models/reviews/new-hire-employment.md`) hold 36 questions for the steward, 36 hand-overs with no context-map row (no cross-domain contract could be written for a non-Product team's own hire), 26 points of evidence still needed and 16 cross-team conflicts, the main one being where granting a new employee's access sits (Identity & access management or Workplace technology & support). Counts earlier in this list are those of the first journey alone.
- A third journey, *Hiring a Business Support Team member* (`bss:journey/member-hiring`), was taken through the same run, adding 12 Business Support capabilities and 1 policy. It was then decided (4 December 2026) that preliminary candidate screening and the hand-over of the screened shortlist are one capability; *Screened shortlist handover* was folded into screening and removed, leaving 679 candidate capabilities. **Totals for the three journeys (they replace the totals above):** 44 of 679 capabilities have an entry, a specification (184 scenarios), a contract and a tool design; 50 contracts (44 capability, 6 cross-domain), 16 policies and 2 invariants, 170 error codes, 111 glossary terms, 113 typed capability edges, 154 operations (124 marked open) with 154 permissions (88 touch personal data) in 75 access capabilities, and 54 competency questions (12 answered, 35 partly, 7 not). Proposed realization: 26 buy, 10 build, 4 manual, 1 provider hand-over, 3 not decided, in the same five applications. All draft, none agreed, nothing implemented. The review notes (`ontologies/business-support/domain-models/reviews/member-hiring.md`) hold the questions for the steward, several of them the same question from different agents: when the applicant record starts, whether the budget is confirmed once or twice, and what happens when consensus fails.
- **Abstract and concrete journeys** (decided 4 and 5 December 2026; the method is a Technical Team proposal, in `ontologies/_schemas/README.md` and guide 9): a journey several teams run is described once as an abstract journey in the Management graph (`mgmt:journey/common-<slug>`, `props.abstract: true`) whose stages use shared capabilities and *slots* (`mgmt:capability/common-<slug>`, abstract capabilities not counted among the candidate capabilities); a team's capability fills a slot with `is_a`, a team's journey `is_a` the shape, and every other difference is in the journey's `props.deviations` with a reason and a decision. `validate_graphs.py` fails on an unrecorded difference and warns on one with no decision. The first and only shape is *Hiring a team member* (`mgmt:journey/common-member-hiring`: 8 stages, 6 slots, the applicant record kept from application intake); the four teams' hiring journeys were aligned to it, with 12 differences recorded as proposed. It was decided on 5 December 2026 that hiring ends where the shape ends for every team: the Technical Team's placement stage was removed and the Management Team's onboarding and responsibilities stages moved to a new journey (`mgmt:journey/mgmt-new-member-onboarding`), leaving 9 differences, all capabilities a team adds to a stage, which were decided on the same day to be deliberate (no difference is undecided and the validator gives no warning) and, at first, 4 unfilled slots (need identification in the Product Team; vacancy definition in the Product, Technical and Management Teams). It was decided on 5 December 2026 that every team fills every slot: four candidate capabilities were added (683 in all; counts of 679 elsewhere in this list are from before), mirroring Business Support's fillers until each team's domain agent reviews them, and no slot is unfilled. It was decided on 5 December 2026 that a slot's entry, specification and contract are written once, in the Management catalog, and the shape was then taken through the standard run: the six slots each have a draft entry, specification (34 scenarios) and contract (`common-*`), drawn from the teams' existing versions with the Product Team's wording kept where they differ; 27 error codes, 7 glossary terms and 22 typed edges were added (totals now 197 error codes, 118 glossary terms, 138 typed edges, 218 scenarios, 56 capability contracts counting the slots), and 8 competency questions (2 answered, 5 partly, 1 not). Review notes with the questions for the steward: `ontologies/management/domain-models/reviews/common-member-hiring.md`; four were answered on 5 December 2026: the only consensus before selection is the one to open the vacancy, after the budget check; there is no budget confirmation (the budget check is self-managed by the hiring team, a check and not an approval); and the vacancy cannot be opened until the hire fits the existing budget (the result of the team's own check binds, so vacancy definition `requires` the budget check's result, and the hand-over has no budget condition of its own); and a hiring decision a team cannot reach by consensus follows the Product Team route in every team (Business Support's consensus facilitation, then escalation to Governance; for the Management Team's own hires, Business Support's coaching, then the CEO or the CTO), with the context-map links added in the Technical, Business Support and Management maps. The slots and their edges follow the four decisions; the teams' own budget, vacancy, selection and hand-over contracts, tool designs, error codes and edges do not yet. The main questions left are what a team does after a result of "does not fit", whether the outcome of an escalation counts as the team's own decision or selection, and (parked) Business Support facilitating its own disagreement. Not done: no tool design for a slot (it has no mode), the per-team entries already written for capabilities that fill a slot are not merged into the slots' (they stand until a consolidation), typed edges and review notes that cite the old stage numbers were not rewritten, and no other common journey has a shape. The proposal is in `ontologies/technical/domain-models/reviews/abstract-and-concrete-journeys.md`.
- Durion's locations are recorded (Delaware entity from 1 January 2027, remote US workforce, US customers and possibly Canada), but the corporate documents are not yet in the RAG or the knowledge catalog, and the US states where people and customers are located aren't listed.
