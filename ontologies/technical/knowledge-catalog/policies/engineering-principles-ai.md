---
id: tech:catalog/policy/engineering-principles-ai
status: accepted
steward: tech:domain/ai-agent-engineering
version: 1.0.0
supersedes:
graph_nodes:
- tech:policy/ep-ai-01
- tech:subdomain/automation-agent-tooling
- tech:capability/model-integration
- pt:capability/agent-tool-exposure
- tech:policy/ep-ai-02
- tech:capability/agent-evaluation-tooling
- tech:policy/ep-ai-03
- tech:capability/agent-confirmation-and-halt-controls
- pt:capability/permissions-catalog-maintenance
- pt:capability/production-ai-agent-oversight
- tech:policy/ep-ai-04
- tech:policy/ep-ai-05
- tech:capability/agent-tooling-fault-notification
- tech:policy/ep-ai-06
- tech:capability/agent-action-trail-tooling
- tech:capability/agent-action-observability
- tech:policy/ep-ai-07
- tech:capability/model-provider-watch
- tech:capability/agent-framework-evaluation
- tech:policy/ep-ai-08
- tech:subdomain/mcp-tool-generation
- tech:capability/mcp-tool-catalog-generation
- tech:capability/mcp-catalog-refresh
- tech:capability/tool-catalog-refresh-in-pipelines
- pt:capability/mcp-catalog-generation
- tech:capability/knowledge-graph-and-catalog-method
- tech:capability/ontology-consistency-checking
- pt:capability/glossary-drafting
- tech:policy/ep-ai-09
- tech:policy/ep-ai-10
- tech:capability/business-decision-traceability
- tech:policy/ep-ai-11
- tech:policy/ep-ai-12
- tech:policy/ep-ai-13
- tech:policy/ep-ai-14
rule_kind: application-policy
sources:
- ontologies/management/domain-models/domain-map.md
- ontologies/technical/domain-models/domain-map.md
- ontologies/technical/domain-models/reviews/engineering-principles/principles-ai.md
- ontologies/technical/domain-models/reviews/engineering-principles/standards-review/OUTCOME.md
---

# Engineering principles: AI and agent tools

Approved standard, version 1 (The Board, 15 December 2026). Each rule below is one engineering principle, with its graph node `tech:policy/ep-ai-<nn>`.

These principles say how a product should use AI models and agent tools so that the model helps without taking control: what it may decide, what it may see, and how a change to it is proven safe. They are approved standards, drafted by the AI & Agent Engineering domain (The Board, 15 December 2026; Management domain map, Decisions from review), bind under the conditions recorded with that decision, and follow rule 26 of the product-ontology guidelines (a runtime reads a published, generated revision; a model's choice is only a proposal).

A few terms used below. A *turn* is one request from a user to an AI assistant and its answer. A *classifier* is a step that labels the request (for example "is this about orders?") before the main model runs. *Confidence* is how sure a classifier says it is, from 0 to 1. *Shadow mode* means a new step runs and is recorded, but nothing acts on its result. A *customer* is one organization a product serves, whose data is kept apart.

## Statement

**General clause.** Legal obligations, legal holds, Business Support's security and privacy policies, and Durion's own accounting policies for its books and financial statements prevail over these rules. No rule allows a risk above the risk appetite the board of directors has approved, and each exception that leaves a risk is reported to Enterprise risk.

**Start date and transition.**
- The outcome a rule states binds from the start date, 15 December 2026, and a team meets it its own way.
- Where a rule asks a team to use a Technical Team deliverable that is not yet published, that use binds from the deliverable's publication.
- The transition never excuses a gap in a legal duty or a Business Support policy duty.
- Parts already built when the rules were approved are brought into line by a dated plan in the team's own backlog. A gap the plan lists is not a breach before the plan's date. Standards is told of the plan and does not approve it.

**Publication.** This set is published as version 1 through standards publication and versioning. A change to one rule makes a new version.

## The rules

### EP-AI-01 Make each pre-model decision once, in one place, as a typed record

**Principle.** Before the main model runs, make every decision about the request (its kind, topic, risk, which tools may help) in one shared step that returns one record. Each entry holds a value, a confidence and the source that produced it. Every later step reads that record and never re-reads the raw text to guess again.

**Why.** Decisions spread across many small keyword checks disagree, cannot say how sure they are, and drift apart between the different ways a request arrives (for example a streamed and an unstreamed reply).

**Technical Team.** Publish a reference pattern for the shared decision step and its record, with a test that every entry point calls the same step at the same point.

**Product Teams.** Put request classification behind one interface. Treat a new decision as a reviewed code change, not a runtime setting.

**Applies to.** `tech:subdomain/automation-agent-tooling`, `tech:capability/model-integration`, `pt:capability/agent-tool-exposure`.

### EP-AI-02 Read only typed values from a model's decisions, never its text

**Principle.** Where a model makes a decision, ask for a typed answer (yes or no, one of a fixed list of options, or a level on a scale) and read only that value. Never place text a model returned into a prompt, a log message pattern or a tool's input.

**Why.** Free text has to be parsed, can be malformed, and can carry instructions into the next step. A typed answer has nothing to parse and nothing to inject.

**Technical Team.** Prefer models and interfaces that return typed answers for classification. Show, in the reference pattern, that the parser rejects anything outside the allowed values.

**Product Teams.** Define each decision's allowed values from a closed list the product owns (see EP-AI-08), and test that out-of-range answers are rejected.

**Applies to.** `tech:capability/model-integration`, `tech:capability/agent-evaluation-tooling`.

### EP-AI-03 A model's choice never widens access

**Principle.** Check permissions first, without the model, and let the model choose only among what the caller is already allowed to use. A model's answer may add a permitted option; it may never remove a ranked one, grant an unpermitted one, or override state the system already holds.

**Why.** A classifier that can change what a caller may reach turns a wrong guess into a security breach. Permission checks are the security boundary and must not depend on a model being right.

**Technical Team.** Make "permission check first, model choice second" part of the reference pattern and of design review. Provide a test template that proves a model's answer cannot add an unpermitted tool or document.

**Product Teams.** Keep every tool call authorized on its own, even when a model suggested it. Follow Business Support's access policy for runtime reads (`bss:catalog/policy/runtime-access-to-a-published-ontology`), which binds as it is.

**Applies to.** `tech:capability/agent-confirmation-and-halt-controls`, `pt:capability/agent-tool-exposure`, `pt:capability/permissions-catalog-maintenance`, `pt:capability/production-ai-agent-oversight`.

### EP-AI-04 When the model is unsure, choose the cautious path

**Principle.** Set a confidence threshold for each decision. Below it, use the deterministic rule's answer, and where the decision is about risk, assume the highest risk. A model may stop a sweeping shortcut (one that would hide every other option) but may never trigger one on its own.

**Why.** A model that is wrong but confident does less harm when the costly mistakes are the ones it cannot cause alone. Uncertainty must never lower the care a request gets.

**Technical Team.** Name, for each decision in the reference pattern, which direction is the cautious one, and review that thresholds fall back that way.

**Product Teams.** Write the cautious default for every decision before it goes live. Have the product's steward approve each threshold; evaluation results are evidence for the threshold, not the approval.

**Applies to.** `tech:capability/model-integration`, `tech:capability/agent-confirmation-and-halt-controls`, `pt:capability/production-ai-agent-oversight`.

### EP-AI-05 Keep a deterministic fallback, and never let the model fail the request

**Principle.** Keep a rule-based answer for every model-made decision. On any error, timeout, overload or malformed reply, use the rule-based answer for the whole request. Give the model call one overall time limit and no retries on the user's path, and do not raise the limit to fit a slow model.

**Why.** A model added to make answers better must not become a new way for answers to fail or slow down. A fallback that is kept and tested also gives a baseline to measure the model against.

**Technical Team.** Provide the fallback structure and a test kit that covers timeout, overload, error and malformed replies.

**Product Teams.** Keep both paths answering every decision, and budget for the cost of keeping them in step. If no model meets the time limit on the real host, record the choice: raise the limit openly, change the host, or keep the rules.

**Applies to.** `tech:capability/model-integration`, `tech:capability/agent-tooling-fault-notification`.

### EP-AI-06 Send a model provider only what the decision needs

**Principle.** Send a model only the text it must judge and the fixed questions. Never send identity, account or customer identifiers, history or retrieved content it does not need. Do not log the text sent, unless the product's decision definition says why and Privacy & data protection agrees; then mask it and keep it no longer than 30 days (AI agent log retention, rules 2 and 5). Run the model inside the product's own environment where that is practical; any hosted provider receives data only as Business Support's policy allows.

**Why.** Each extra field sent is data another party may keep. A request that does not depend on who asked is also easier to move between providers.

**Technical Team.** Show the smallest request in the reference pattern, with a test that checks the request body and a test that a log holds no message text unless the decision definition allows it, and then only masked.

**Product Teams.** Follow `bss:catalog/policy/data-sent-to-a-hosted-ai-provider` and `bss:catalog/policy/ai-agent-log-retention`, which bind as they are: no customer or personal data to a hosted provider without an approved data-handling entry, and test environments use synthetic data until there is one.

**Applies to.** `tech:capability/model-integration`, `tech:capability/agent-action-trail-tooling`, `tech:capability/agent-action-observability`.

### EP-AI-07 Depend on an interface, not a vendor, and watch the models you depend on

**Principle.** Code to a published interface for each kind of model call, and make the provider and the model configuration. Give each model call its own setting, so one call cannot follow another to a different provider by inheritance. Pin the version of the software that serves the model, and record every model the product depends on so that a model's retirement is noticed before it breaks the product.

**Why.** Models and providers change quickly and retire old versions. A product tied to one vendor's library, or one that inherits another call's provider, cannot switch safely and may send data somewhere nobody chose. A retired model that nobody notices fails silently.

**Technical Team.** Evaluate early, community-maintained client libraries before recommending them. Watch providers for model changes and end of support, and tell the teams that depend on the model.

**Product Teams.** Record each model dependency in the product's shipped-component record, naming the provider's data-handling entry (Technical domain map, Decisions from review, 14 December 2026).

**Applies to.** `tech:capability/model-provider-watch`, `tech:capability/agent-framework-evaluation`, `tech:capability/model-integration`.

### EP-AI-08 Build the model's map of the product from reviewed sources, never by a model at build time

**Principle.** Give the AI the product's structure (its business concepts, their names in each language, tools, documents, screens and permissions) as a graph generated from reviewed sources that already exist: the product's knowledge catalog and glossary, interface descriptions and permission lists. Keep the node and link types a closed, reviewed set. A model may propose a concept or a link, but only a person's confirmation puts it in a source. Keep the few hand-written inputs small and reviewed as code, and fail the build on any gap: an unlinked tool, an unlabelled document, a name that resolves to nothing, or a concept missing a term in a supported language.

**Why.** A map a model extracts from documents is costly, changes from run to run and cannot be reviewed. A map drawn by hand drifts from the product. One built from the sources stays true and can be checked.

**Technical Team.** Generate the tool and permission part of the map from interface descriptions and permission files, from the files EP-SEC-06 and EP-OPS-06 require, as the MCP tool generation subdomain does, and provide the build-time checks. The concept vocabulary method (how a concept, its owning domain, its terms per language and its related concepts are recorded in the glossary and turned into graph concepts) sits with Knowledge Engineering, and the build-time concept checks sit with Ontology quality & validation tooling.

**Product Teams.** Keep each concept once, in the product's glossary in its knowledge catalog, with its owning domain, its definition, its terms per language and its related concepts. Generate the map's concepts and the agents' lexicon from that glossary, and never keep a second concept list. This line binds only once `pt-product-ontology` agrees; until then it is guidance.

**Applies to.** `tech:subdomain/mcp-tool-generation`, `tech:capability/mcp-tool-catalog-generation`, `tech:capability/mcp-catalog-refresh`, `tech:capability/tool-catalog-refresh-in-pipelines`, `pt:capability/mcp-catalog-generation`, `tech:capability/knowledge-graph-and-catalog-method`, `tech:capability/ontology-consistency-checking`, `pt:capability/glossary-drafting`.

### EP-AI-09 The map holds definitions, never records

**Principle.** Let the model's map describe kinds of things (a customer, an order, the states an order can be in), never actual records or anything read from another service's data.

**Why.** A map of real records copies data its owner already holds, crosses customer and service boundaries, and goes stale. Remembering which record a conversation is about is a separate, customer-scoped decision.

**Technical Team.** Reject instance data in reference designs for the map, and review any proposal for conversation memory as its own decision.

**Product Teams.** Keep live data flowing through tools, each authorized per call.

**Applies to.** `tech:subdomain/mcp-tool-generation`, `pt:capability/agent-tool-exposure`.

### EP-AI-10 Serve the map as a read-only, versioned snapshot

**Principle.** Build the map into an unchangeable snapshot, replace it whole when its sources change, and do not store what can be rebuilt. Stamp each snapshot with a version, and record on every request which version it used.

**Why.** A map edited in place can be half-changed while it is read, and a request that cannot be tied to the map it used cannot be explained afterwards. This is rule 26's "published, generated revision" applied inside a running product.

**Technical Team.** Include snapshot build, atomic swap and version stamping in the reference pattern.

**Product Teams.** Read the map only, never write to it at run time, and keep the version in each request's trace.

**Applies to.** `tech:capability/model-integration`, `tech:capability/agent-action-trail-tooling`, `tech:capability/business-decision-traceability`.

### EP-AI-11 Narrow by adding, and fall back when the narrowing is unsure

**Principle.** Use the map to decide where to look, not to forbid looking. Add the tools it finds on top of the ranked ones, within a cap, rather than removing any. Keep the documents for the prose the map cannot hold, and let each step that uses the map fall back to its earlier behaviour when the map's confidence is low or absent.

**Why.** A missing tool fails the request, while an extra one costs a little prompt space. A wrong guess about scope should cost precision, not the answer.

**Technical Team.** Give each map-using step a defined fallback and a cap in the reference pattern.

**Product Teams.** Set the confidence rule for each step and keep shared documents always reachable.

**Applies to.** `tech:capability/model-integration`, `pt:capability/agent-tool-exposure`.

### EP-AI-12 Show the model only what the caller may see, and never let that grant anything

**Principle.** Work out scope without regard to the caller, then remove everything the caller cannot reach, using each source's own permission rule. Any summary given to the model contains only what passed that filter, never repeats the user's text, never holds records, and grants nothing.

**Why.** Filtering before the walk would make the result depend on the caller in hidden ways; not filtering would leak the names of things the caller may not see. A summary that grants nothing keeps permission checks where they belong.

**Technical Team.** Provide tests that an unpermitted item never appears in scope or in the summary, and that a permitted item reached only through an unpermitted one still does.

**Product Teams.** Keep the summary within a fixed size and authorize every action it mentions on its own.

**Applies to.** `tech:capability/agent-confirmation-and-halt-controls`, `pt:capability/permissions-catalog-maintenance`, `pt:capability/production-ai-agent-oversight`.

### EP-AI-13 Roll out each model-driven step by measurement: off, shadow, then on

**Principle.** Start every model-driven step off, then run it in shadow mode and record its answers beside the current ones. Turn it on one decision or one step at a time, only after a recorded run shows it at least as good as what it replaces in every supported language, with no new access violations. Choose the smallest model that meets the bar on the host that will run it, set thresholds from shadow data, and repeat the test when the model changes.

**Why.** Published accuracy and speed rarely hold on another host, in another language or on another product's questions. Shadow data shows the real effect before anyone depends on it.

**Technical Team.** Provide the evaluation harness, the shadow recording and the format of a promotion record.

**Product Teams.** Record each promotion and its evidence with the decision it changes. Say plainly when a check could not be run (for example, a test run as one user cannot show per-role visibility).

**Applies to.** `tech:capability/agent-evaluation-tooling`, `tech:capability/model-integration`, `pt:capability/production-ai-agent-oversight`.

### EP-AI-14 Trace every pre-model decision and alert on real failures

**Principle.** Record, for every request, each decision's value, confidence, source and fallback reason, and the map version used, keyed by the request's correlation id (EP-OPS-05). Alert when the provider fails often, not when a designed low-confidence fallback happens.

**Why.** Without a trace nobody can tell why a request went the way it did or whether the model is drifting. Alerting on designed fallbacks would page people for the system working as intended.

**Technical Team.** Provide the trace fields, the metrics (latency, fallback rate by reason, agreement in shadow mode) and alert rules in the observability tooling.

**Product Teams.** Keep the traces for the time Business Support's log-retention policy sets, and watch the fallback rate as a sign of provider trouble.

**Applies to.** `tech:capability/agent-action-observability`, `tech:capability/agent-action-trail-tooling`, `tech:capability/agent-tooling-fault-notification`.

## Where it comes from

The principles were drawn from architecture decision records of a product Durion's founders built, kept as general lessons without naming any technology (Technical domain map, "How do Positivity's architecture decision records (ADRs) become part of this ontology?"). The Management agents agreed them as standards in three consent rounds, with the changes listed in [`OUTCOME.md`](../../domain-models/reviews/engineering-principles/standards-review/OUTCOME.md); the CTO agent agreed; The Board approved them on 15 December 2026 (Management domain map, "Are the engineering principles approved as standards?"). The working file is [`principles-ai.md`](../../domain-models/reviews/engineering-principles/principles-ai.md).

## Standing of this entry

Accepted: an approved standard Durion chose for itself (an application policy, not an external constraint). It binds the Technical Team and Product Teams under the conditions above. A capability, subdomain or domain named in a rule's "Applies to" is `governed_by` that rule in the graph, except Business Support's own nodes, whose security and privacy policies prevail and which are named in the text only.

## Not settled by this rule


1. **EP-AI-08, Product Teams line.** Settled (15 December 2026): the Product Ontology agent agreed the line, so it binds.
