---
id: tech:catalog/policy/engineering-principles-domain-modelling
status: accepted
steward: tech:domain/knowledge-engineering
version: 1.0.0
supersedes:
graph_nodes:
- tech:policy/ep-dom-01
- tech:subdomain/ontology-engineering-methods
- tech:capability/knowledge-graph-and-catalog-method
- tech:capability/ontology-consistency-checking
- pt:subdomain/domain-modeling-context-mapping
- pt:capability/bounded-context-mapping
- tech:policy/ep-dom-02
- pt:capability/glossary-drafting
- pt:capability/strategic-domain-modeling
- tech:policy/ep-dom-03
- tech:subdomain/specification-contract-methods
- tech:capability/capability-and-cross-domain-contract-method
- tech:capability/ontology-coverage-measurement
- pt:subdomain/contracts-mcp-tool-catalog
- tech:policy/ep-dom-04
- tech:capability/cross-context-validation
- tech:policy/ep-dom-05
- tech:subdomain/shared-semantic-model-registry
- tech:capability/semantic-model-registration
- tech:policy/ep-dom-06
- pt:capability/rule-classification-and-state-modeling
- tech:policy/ep-dom-07
- tech:policy/ep-dom-08
- pt:subdomain/business-analytics
- tech:policy/ep-dom-09
- pt:subdomain/catalog-stewardship-change-control
- tech:policy/ep-dom-10
- tech:policy/ep-dom-11
- tech:capability/registry-and-data-catalog-alignment
- tech:policy/ep-dom-12
- tech:policy/ep-dom-13
- tech:capability/ontology-rule-correction-method
- tech:policy/ep-dom-14
- tech:policy/ep-dom-15
- tech:policy/ep-dom-16
- pt:capability/model-decision-record
rule_kind: application-policy
sources:
- ontologies/management/domain-models/domain-map.md
- ontologies/technical/domain-models/domain-map.md
- ontologies/technical/domain-models/reviews/engineering-principles/principles-domain-modelling.md
- ontologies/technical/domain-models/reviews/engineering-principles/standards-review/OUTCOME.md
---

# Engineering principles: domain modelling

Approved standard, version 1 (The Board, 15 December 2026). Each rule below is one engineering principle, with its graph node `tech:policy/ep-dom-<nn>`.

These principles say how to model a product's business domain so that each fact has one meaning, one owner and an honest history. They are approved standards, drafted by the Technical Team's Knowledge Engineering domain (The Board, 15 December 2026; Management domain map, Decisions from review), and where one fits a product-ontology guide, "Applies to" names that guide as a Proposal without changing it.

## Statement

**General clause.** Legal obligations, legal holds, Business Support's security and privacy policies, and Durion's own accounting policies for its books and financial statements prevail over these rules. No rule allows a risk above the risk appetite the board of directors has approved, and each exception that leaves a risk is reported to Enterprise risk.

**Start date and transition.**
- The outcome a rule states binds from the start date, 15 December 2026, and a team meets it its own way.
- Where a rule asks a team to use a Technical Team deliverable that is not yet published, that use binds from the deliverable's publication.
- The transition never excuses a gap in a legal duty or a Business Support policy duty.
- Parts already built when the rules were approved are brought into line by a dated plan in the team's own backlog. A gap the plan lists is not a breach before the plan's date. Standards is told of the plan and does not approve it.

**Publication.** This set is published as version 1 through standards publication and versioning. A change to one rule makes a new version.

## The rules

### EP-DOM-01 One owner per fact, placed by meaning

**Principle.** Give every business fact, relationship and measure exactly one owning domain, which alone creates and changes it; every other domain holds only a reference or a read-only copy. Place it with the domain whose meaning it carries (the one that answers its questions and causes its effects), not the domain whose screen or story first mentions it.

**Why.** Two owners of one fact drift apart and give two answers. Placing a fact where it happens to appear in a story splits one concept across domains and makes the dependency run the wrong way.

**Technical Team.** Teach a placement test in the domain-modelling method ("whose rule changes this fact? whose question does it answer?"). Make the consistency check report any fact or capability with two owners or none.

**Product Teams.** Record the owner of each concept in the knowledge graph and catalog. When a story names a fact another domain owns, the story uses that domain's published contract; it does not copy the fact.

**Applies to.** `tech:subdomain/ontology-engineering-methods`, `tech:capability/knowledge-graph-and-catalog-method`, `tech:capability/ontology-consistency-checking`, `pt:subdomain/domain-modeling-context-mapping`, `pt:capability/bounded-context-mapping`. *Proposal:* guide 2 (context-mapping guidance) and guide 9 (where, not who). This principle covers *where* a fact belongs by meaning; how the owning part holds it and feeds copies is in EP-ARC-01 (see EP-ARC-01).

### EP-DOM-02 One name, one concept

**Principle.** When a word covers several things, split it into named kinds, each with its own definition and record, and never merge or cross-write records that mean different things. Never reuse a name for a second concept; if a name is already taken twice and cannot change, record which meaning each use carries.

**Why.** An overloaded word (a "place" that is sometimes an address, sometimes a building, sometimes a shelf; a "time" that is sometimes attendance, sometimes time on a task, sometimes an estimate) leads to wrong joins, wrong totals and wrong permissions. A field shared by two kinds of thing passes one kind's rules to the other.

**Technical Team.** Add a step to the glossary method: list every meaning a candidate term carries in practice, then name each one. Make the consistency check flag a glossary term with two definitions or two terms with one definition.

**Product Teams.** Keep a glossary entry for each kind, say which kinds are never combined, and let a thing that sits in several hierarchies (physical, organizational, financial) have one parent per hierarchy, each named.

**Applies to.** `pt:capability/glossary-drafting`, `pt:capability/strategic-domain-modeling`, `tech:subdomain/ontology-engineering-methods`, `tech:capability/ontology-consistency-checking`. *Proposal:* guide 1 (the four components) and guide 3 (four kinds of rule).

### EP-DOM-03 Look-alike questions get separate answers and separate permissions

**Principle.** When two questions look alike but answer different needs (what is physically there versus what can be promised; what moved in a period versus what stands today), model them as two named questions with two definitions and two permissions, and holding one never grants the other. Where they are meant to give different numbers, say so at both places so nobody "unifies" them.

**Why.** If the difference is never written down, the two drift into meaning whatever the last change needed, and people end up with access to the wrong thing or with no access to the right one. A permission named for a question that nothing enforces grants nothing.

**Technical Team.** Add "look-alike questions" to the competency-question method and to contract review: for each pair, a definition, an input list and a permission each. Have the quality tooling report a permission that no operation requires.

**Product Teams.** Write each question as its own competency question and capability, with its own permission. Grant the narrower answer (a total) separately from the wider one (a list that shows where every item is).

**Applies to.** `tech:subdomain/specification-contract-methods`, `tech:capability/capability-and-cross-domain-contract-method`, `tech:capability/ontology-coverage-measurement`, `pt:subdomain/contracts-mcp-tool-catalog`. *Proposal:* guide 5 (backend contracts) and guide 6 (competency questions).

### EP-DOM-04 Our identifiers; outside codes are aliases

**Principle.** The domain that owns a record assigns its identifier. Codes that come from outside (a partner's item code, a supplier's operation code, a human-friendly reference) are stored as named aliases, resolved to the owner's identifier at the boundary, and never used as a key. Outside codes map onto ours, never the reverse, and a partner's vocabulary stays at the boundary.

**Why.** When one lookup uses an outside code and another uses the internal identifier, the two silently miss each other and totals go wrong. Two kinds of identifier treated as one (a login account taken for a person, say) break every rule that relies on them.

**Technical Team.** Put an "alias, not identifier" pattern and a translation-at-the-boundary pattern in the reference method, and a check that no contract uses an alias as a key.

**Product Teams.** Name alias fields as aliases in the catalog. Translate partner terms to the product's own terms in one place at the edge (the anti-corruption layer).

**Applies to.** `tech:capability/knowledge-graph-and-catalog-method`, `tech:capability/capability-and-cross-domain-contract-method`, `tech:capability/cross-context-validation`, `pt:capability/bounded-context-mapping`. *Proposal:* guide 1 (identifiers) and guide 2 (context-mapping guidance). This principle holds the alias rule; the identifier's form is in EP-ARC-13 and the adapter at the edge in EP-ARC-09.

### EP-DOM-05 One master record per party; connections hang off it

**Principle.** Keep one master record for each party the product deals with (a person, a supplier, a customer). Accounts, connections, logins and team-specific settings are separate records that belong to exactly one master record; business records name the master record, not the connection. Deactivate a party rather than delete it while its history is needed. When the retention schedule ends its record, or a valid deletion request applies and no legal hold or longer legal period stands, remove or de-identify the personal data in it and keep a stub with the identifier, so history still resolves. Keep inactive parties in every copy until then.

**Why.** A party recorded in three places under three identifiers gives wrong totals by party and lets a business record point at nothing. Deleting a party orphans its history.

**Technical Team.** Add a master-record pattern to the semantic model registry, with the rule that duplicates of a party are reconciled while duplicate logins are only limited (one active at a time). Have the consistency check report records that point at no master record.

**Product Teams.** Identify the master record for each kind of party in the domain model and record status changes that must flow to dependent records (a disabled person disables their login).

**Applies to.** `tech:subdomain/shared-semantic-model-registry`, `tech:capability/semantic-model-registration`, `tech:capability/ontology-consistency-checking`, `pt:capability/strategic-domain-modeling`. Business data ownership sits in `bss:subdomain/data-governance-stewardship`; retention follows Business Support's retention schedule, which binds as it is.

### EP-DOM-06 Ledgers are never altered

**Principle.** A record of something that happened (a movement, a posting, a payment, a received document, a recorded estimate) is never edited or deleted once committed. A correction is a new record, linked both ways to the one it corrects; balances are worked out from the records, not stored as editable numbers.

**Why.** Editing history makes figures impossible to explain and audits impossible to trust. Deriving balances from the movements keeps the figure and its evidence in step.

**Technical Team.** Publish an append-only ledger pattern with a reversal record, and a check that a specification never allows update or delete on a ledger concept.

**Product Teams.** Mark each ledger concept in the catalog as append-only and write its correction as its own capability and scenario.

**Applies to.** `tech:capability/knowledge-graph-and-catalog-method`, `tech:subdomain/shared-semantic-model-registry`, `pt:capability/rule-classification-and-state-modeling`. *Proposal:* guide 3 (four kinds of rule: append-only as a domain invariant).

### EP-DOM-07 Values that change over time are dated and sourced

**Principle.** Store a value that changes over time (a price, a cost, a standard time) as dated entries, each with the date it takes effect, its source and the source's revision. Use one stated convention for the window (start included, end excluded) and a fixed tie-break, keep superseded entries, and record only the scope the source actually gives.

**Why.** Overwriting a dated value destroys the history that explains past quotes and invoices. Mixed date conventions shift results by a day. Inventing a finer scope than the source gives (per site when it is per market) produces numbers nobody supplied.

**Technical Team.** Add an effective-dating pattern (window convention, tie-break, supersede rule) to the registry and a check that a dated concept never has an "overwrite" operation.

**Product Teams.** For each dated concept, state in the catalog its window convention, tie-break, scope and source. Decide before ingesting an outside source whether its licence lets you store it or only look it up.

**Applies to.** `tech:subdomain/shared-semantic-model-registry`, `tech:capability/semantic-model-registration`, `pt:capability/glossary-drafting`. *Proposal:* guide 1 (the four components) and guide 3 (evidence is not policy: provenance on every value).

### EP-DOM-08 Corrections are dated when they happen

**Principle.** Date a correction on the day it is made and count it in that period; never restate a closed period. Report movement over a period so that the periods add up to the whole.

**Why.** Restating an old period changes figures people have already reported and closed. If a correction moves back in time, monthly figures no longer sum to the year.

**Technical Team.** Add the movement basis and the no-restatement rule to the measures method, with a competency question that checks periods add up.

**Product Teams.** State the basis of every period measure in its specification, with a scenario for a correction that crosses a period boundary.

**Applies to.** `tech:subdomain/specification-contract-methods`, `pt:subdomain/business-analytics`, `pt:capability/rule-classification-and-state-modeling`. *Proposal:* guide 6 (measures).

### EP-DOM-09 Approval freezes; a change makes a new version

**Principle.** This covers the business documents a product approves (quotes, contracts, specifications); for decision records, a dated amendment that keeps the replaced wording is the new version (EP-ARC-17). A document can change freely until it is approved. After approval, a change creates a new version linked to the old one, the old one is marked replaced, and everything that depended on it is moved to the new one by an explicit, recorded step. A refusal always records its reason, and the evidence of an approval (what was shown, when and how the approver was identified) is kept unchanged.

**Why.** Editing an approved document means what was agreed no longer exists. Silent updates to dependent records leave them pointing at terms nobody approved.

**Technical Team.** Add a "version after approval" state-model pattern to the specification method.

**Product Teams.** Model each approvable document's states, its replaced-by link, and what happens to its dependents, as a state model in the catalog.

**Applies to.** `tech:subdomain/specification-contract-methods`, `pt:capability/rule-classification-and-state-modeling`, `pt:subdomain/catalog-stewardship-change-control`. *Proposal:* guide 3 (change control) and guide 5 (backend contracts).

### EP-DOM-10 Unconfirmed is not yet a fact; one way in

**Principle.** Keep an unconfirmed reading (an imported line, a machine-extracted value, a draft) in its own record, separate from the business record, so it never counts in totals until a person confirms it. Every channel that creates a given business record goes through one creation path with one duplicate rule based on the business key.

**Why.** A draft stored as a status of the real record leaks into totals unless every query remembers to exclude it. Several ways in with different duplicate rules cause lost or double-counted records (a debt paid twice).

**Technical Team.** Add a "staging record, then confirmation" pattern and a "single creation path" check to the reference method.

**Product Teams.** Model the staging record and its states separately from the business record, name the person who confirms, and write the duplicate rule (including how a legitimate re-issue after a cancellation gets through) in the specification.

**Applies to.** `tech:capability/knowledge-graph-and-catalog-method`, `tech:subdomain/specification-contract-methods`, `pt:capability/rule-classification-and-state-modeling`. *Proposal:* guide 3 (human semantic stewardship: AI output is a suggestion until a person confirms).

### EP-DOM-11 Match by confidence tiers; park ambiguity; a person's decision sticks

**Principle.** When matching records from different sources, match exact identifiers first. For scored matches, use tiers: attach automatically only above a high threshold and only if one candidate claims the record; park the middle tier for a person; record nothing below. Treat a hard disagreement (a different maker, say) as disqualifying, not as a lower score. Keep unmatched items with all their data and retry them later; never overwrite a person's decision automatically, and let a rejection stand until the source content changes. Attaching a match is linking, not merging: merging or discarding records always needs a person (EP-UX-11).

**Why.** One threshold with "last write wins" silently re-points records and leaves no trace of why. An automatic tie-break is a guess. Dropping unmatched items loses data.

**Technical Team.** Publish the tiered-matching pattern (thresholds as configuration, a review queue, a record of every scored candidate, a manual-decision marker) in the registry, and a review step for any matcher a product adds.

**Product Teams.** Record thresholds, the review queue's owner and the states of a match in the catalog; give "view the queue" and "decide a match" separate permissions.

**Applies to.** `tech:subdomain/shared-semantic-model-registry`, `tech:capability/registry-and-data-catalog-alignment`, `tech:capability/cross-context-validation`. *Proposal:* guide 3 (human semantic stewardship) and guide 5 (runtime decisions over the ontology: a score is only a proposal).

### EP-DOM-12 A measure says exactly what it counts

**Principle.** Define each measure by what it counts and what it excludes, by name, in its published description. Exclude an item at its source by what it is, rather than netting it out later; compute both sides of a ratio on one basis; a ranked, capped list also returns the total of the whole population; and a measure that needs two sources does not ship with only one.

**Why.** A measure built on the wrong basis is wrong in a way the answer's shape does not show (counting the same money twice, or a share whose parts come from different definitions). A half-fed figure reads as complete.

**Technical Team.** Use the measure-definition template (basis, inclusions, exclusions, period rule, sources) in the specification method, and add a coverage check that each measure names its sources.

**Business Support.** Keep the same template as a reporting standard in the analytics methods, and teach it in analytics training. One template serves both.

**Product Teams.** Write each measure as a catalog entry with that template, and a scenario per exclusion.

**Applies to.** `tech:subdomain/specification-contract-methods`, `tech:capability/ontology-coverage-measurement`, `bss:subdomain/business-analytics-methods-training`, `pt:subdomain/business-analytics`. *Proposal:* guide 6 (measures).

### EP-DOM-13 Rules about an item are declared data, with a safe default

**Principle.** When a rule differs between items (whether a quantity may be fractional, which costing method applies), declare it once as data on the item, owned by the domain that owns the item, rather than fixing it in code for everything. An undeclared item gets the safe default; the same declared rule applies on every side that uses it; every quantity carries its unit; and rounding never promises more than exists (money: EP-ARC-16).

**Why.** A rule fixed for the whole product has to be reversed across many places when the first exception arrives. A rule enforced on one side only lets the other side record what the first will refuse.

**Technical Team.** Add "declared per item, safe default" to the configurable-policy method and prefer, in design review, the choice that is cheap to widen later.

**Product Teams.** Classify each such rule as a configurable policy in the catalog, with its default, its owner and the sides that enforce it.

**Applies to.** `pt:capability/rule-classification-and-state-modeling`, `tech:capability/knowledge-graph-and-catalog-method`, `tech:capability/ontology-rule-correction-method`. *Proposal:* guide 3 (four kinds of rule: configurable policy).

### EP-DOM-14 Ownership is fixed; methods may vary; say who may set what

**Principle.** Who owns a fact is a decision, never a setting. How it is worked out may be configurable, but changing the method is a governed change-over, not a quiet switch. Say which values a person may set (and which role) and which are always derived and never edited, and give each configuration record one declared source; changes from any other source are refused.

**Why.** Configurable ownership means two engines and two contracts for one fact, for ever. A value that is both derived and hand-edited cannot be trusted. Configuration that two sources can change ends up in a state neither intended.

**Technical Team.** Add these distinctions (owner, method, set-by-role, derived, single source of configuration) to the catalog-entry template guidance and the consistency check.

**Product Teams.** For each computed fact, record its owner, its method and how the method is changed; for each settable value, the role that may set it.

**Applies to.** `tech:capability/knowledge-graph-and-catalog-method`, `pt:capability/rule-classification-and-state-modeling`, `pt:subdomain/catalog-stewardship-change-control`. *Proposal:* guide 3 (four kinds of rule; change control) and guide 9 (roles and capabilities).

### EP-DOM-15 No silent lost update

**Principle.** A record that several people can change carries a version. A save made against an older version is refused and the person is shown what changed and by whom; overriding is a privileged, recorded act; and when one person deletes what another is editing, the delete wins and the editor is told.

**Why.** Without it, the second of two saves silently undoes the first, and nobody knows.

**Technical Team.** Put a "concurrent change" scenario set in the specification method, so every shared record's specification states its rule.

**Product Teams.** Write, for each shared record, which rule applies and a scenario for two people saving at once.

**Applies to.** `tech:subdomain/specification-contract-methods`, `tech:capability/capability-and-cross-domain-contract-method`. *Proposal:* guide 5 (backend contracts).

### EP-DOM-16 Write down what you chose not to build, and premises you withdrew

**Principle.** Record a deliberate non-goal as a decision, with the reason and an explicit trigger for revisiting it; never half-build it. When a decision's reason turns out false but its conclusion stands, record the correction with it. Rules that outlive a plan go into a lasting decision record, not the plan.

**Why.** Unrecorded non-goals are argued again in every review; half-built safeguards give false assurance; a false reason left in place invites someone to reach the opposite conclusion later.

**Technical Team.** Add "non-goal with revisit trigger" and "withdrawn premise" sections to the domain decision-record (DDR) template, and, with Architecture & Standards, a non-goals section to the architecture decision-record (ADR) template (The Board, 15 December 2026, answer 7).

**Product Teams.** Record non-goals and withdrawn premises as decision records in the product's catalog.

**Applies to.** `pt:capability/model-decision-record`, `tech:subdomain/specification-contract-methods`, `pt:subdomain/catalog-stewardship-change-control`. *Proposal:* guide 3 (decision records). Architecture decision records themselves sit with `tech-architecture-standards`.

## Where it comes from

The principles were drawn from architecture decision records of a product Durion's founders built, kept as general lessons without naming any technology (Technical domain map, "How do Positivity's architecture decision records (ADRs) become part of this ontology?"). The Management agents agreed them as standards in three consent rounds, with the changes listed in [`OUTCOME.md`](../../domain-models/reviews/engineering-principles/standards-review/OUTCOME.md); the CTO agent agreed; The Board approved them on 15 December 2026 (Management domain map, "Are the engineering principles approved as standards?"). The working file is [`principles-domain-modelling.md`](../../domain-models/reviews/engineering-principles/principles-domain-modelling.md).

## Standing of this entry

Accepted: an approved standard Durion chose for itself (an application policy, not an external constraint). It binds the Technical Team and Product Teams under the conditions above. A capability, subdomain or domain named in a rule's "Applies to" is `governed_by` that rule in the graph, except Business Support's own nodes, whose security and privacy policies prevail and which are named in the text only.

## Not settled by this rule


- EP-DOM-05: which US states and Canadian provinces apply is not recorded, so which deletion rights bind is open (Business Support's parked E-02 and E-03). Whether the California rules apply depends on thresholds not yet assessed.
- EP-DOM-09 and EP-DOM-11: settled. EP-ARC-17 and EP-UX-11 carry the matching wording (contradictions C1 and C2).
- EP-DOM-08: settled. Durion's own books are covered by the general clause in the theme policy, which names Durion's accounting policies.
- EP-DOM-06: Finance's suggested wording ("deleted only when the retention schedule ends it") waits on agreement from the records owner (Records management & retention) and is not in the approved text.
- EP-DOM-12: who drafts the shared measure-definition template first (the Technical Team's specification method or Business Support's analytics methods) is not recorded. Park it in the Business Support domain map's open questions.
- EP-DOM-16: settled (The Board, 15 December 2026): the ADR template gains a non-goals section, as domain decision records do. Whether the "withdrawn premise" section also goes into the ADR template is not recorded.
