---
id: tech:catalog/policy/engineering-principles-architecture
status: accepted
steward: tech:domain/architecture-standards
version: 1.0.0
supersedes:
graph_nodes:
- tech:policy/ep-arc-01
- tech:subdomain/reference-architectures-patterns
- tech:capability/reference-architecture-publication
- pt:subdomain/product-engineering
- pt:capability/architecture-and-framework-selection
- pt:subdomain/domain-modeling-context-mapping
- tech:policy/ep-arc-02
- tech:capability/pattern-catalog-curation
- pt:subdomain/pricing-subscriptions
- tech:policy/ep-arc-03
- tech:subdomain/technical-standards
- tech:subdomain/api-documentation-contract-tooling
- tech:capability/openapi-specification-generation
- pt:capability/api-documentation
- tech:policy/ep-arc-04
- tech:capability/standards-check-definition
- tech:capability/standards-exception-advice
- pt:subdomain/devops
- tech:policy/ep-arc-05
- tech:capability/architecture-demonstration
- tech:policy/ep-arc-06
- tech:subdomain/reusable-frameworks-components
- tech:subdomain/reliability-observability-practices
- pt:subdomain/sre
- tech:policy/ep-arc-07
- tech:capability/contract-compatibility-checking
- tech:capability/api-documentation-standards
- tech:subdomain/technology-portability-migration-methods
- tech:policy/ep-arc-08
- tech:capability/component-intake
- tech:capability/component-maintenance-and-release
- tech:capability/component-adoption-support
- pt:capability/shipped-component-inventory
- tech:policy/ep-arc-09
- tech:subdomain/component-sourcing-build-or-buy
- tech:capability/standard-billing-integration
- tech:capability/shared-vendor-selection
- pt:capability/customer-integration-building
- pt:capability/billing-integration-operation
- tech:policy/ep-arc-10
- tech:capability/billing-service-sourcing
- pt:capability/billing-service-configuration
- tech:policy/ep-arc-11
- tech:policy/ep-arc-12
- tech:policy/ep-arc-13
- tech:capability/standards-proposal-drafting
- tech:policy/ep-arc-14
- tech:policy/ep-arc-15
- tech:policy/ep-arc-16
- tech:policy/ep-arc-17
- tech:subdomain/architecture-decision-practice-adrs
- tech:capability/adr-and-ddr-practice
- tech:capability/adr-method-and-templates
rule_kind: application-policy
sources:
- ontologies/management/domain-models/domain-map.md
- ontologies/technical/domain-models/domain-map.md
- ontologies/technical/domain-models/reviews/engineering-principles/principles-architecture.md
- ontologies/technical/domain-models/reviews/engineering-principles/standards-review/OUTCOME.md
---

# Engineering principles: architecture, boundaries and integration

Approved standard, version 1 (The Board, 15 December 2026). Each rule below is one engineering principle, with its graph node `tech:policy/ep-arc-<nn>`.

These principles say how a product is divided into parts, how the parts and outside parties talk to each other, and how they stay correct when messages are late, repeated or lost. They are **approved standards** (The Board, 15 December 2026; Management domain map, Decisions from review) and bind under the conditions recorded with that decision.

A few words used throughout. A **part** is a separately owned piece of a product (a module or service). A **domain part** owns business data; a **shared service** offers a capability many parts need and owns little or no business data. A **customer** here means one organization a product serves, whose data is kept apart from every other customer's (EP-ARC-15).

## Statement

**General clause.** Legal obligations, legal holds, Business Support's security and privacy policies, and Durion's own accounting policies for its books and financial statements prevail over these rules. No rule allows a risk above the risk appetite the board of directors has approved, and each exception that leaves a risk is reported to Enterprise risk.

**Start date and transition.**
- The outcome a rule states binds from the start date, 15 December 2026, and a team meets it its own way.
- Where a rule asks a team to use a Technical Team deliverable that is not yet published, that use binds from the deliverable's publication.
- The transition never excuses a gap in a legal duty or a Business Support policy duty.
- Parts already built when the rules were approved are brought into line by a dated plan in the team's own backlog. A gap the plan lists is not a breach before the plan's date. Standards is told of the plan and does not approve it.

**Publication.** This set is published as version 1 through standards publication and versioning. A change to one rule makes a new version.

## The rules

### EP-ARC-01 One owner for every fact

**Principle.** Give every piece of business data exactly one owning part; only the owner creates, changes or deletes it, keeps it in its own durable store and announces its changes. Any other part that needs the data keeps a read-only copy fed by the owner's announcements, and a cache is only ever a faster copy whose loss loses nothing.

**Why.** Two writers of one fact drift apart, and nobody can say which is right. Data held only in memory or in a cache is lost on a restart.

**Technical Team.** Show the owner-and-copies pattern in a reference architecture, with how a copy is named so its owner is visible. Review designs for facts with two writers.

**Product Teams.** For each kind of record, name its owning part in the product's domain model. Never write to another part's store or copy, and never read another part's database directly. Where a fact belongs by meaning is EP-DOM-01; this principle covers how the owning part holds it and feeds copies. Identities and grants are the case EP-SEC-01 covers.

**Applies to.** `tech:subdomain/reference-architectures-patterns`, `tech:capability/reference-architecture-publication`, `pt:subdomain/product-engineering`, `pt:capability/architecture-and-framework-selection`, `pt:subdomain/domain-modeling-context-mapping`.

### EP-ARC-02 One authority for each business answer

**Principle.** Where a business question has one right answer (what a customer pays, the tax due, a converted amount), compute it in one place only. If two parts can answer the same question, name one as the authority and narrow the other to a clearly labelled reference role.

**Why.** Two implementations of one rule give two answers to the same question, and a customer is charged differently depending on which part was asked.

**Technical Team.** Include a check for overlapping authorities in architecture reviews. In the pattern catalog, show how to narrow a second model to a reference role instead of deleting it.

**Product Teams.** Record which part is the authority for each business calculation, and route new work on that calculation to it. A part that needs the answer asks the authority; it does not re-implement the rule.

**Applies to.** `tech:subdomain/reference-architectures-patterns`, `tech:capability/pattern-catalog-curation`, `pt:subdomain/product-engineering`, `pt:subdomain/pricing-subscriptions`.

### EP-ARC-03 Boundaries are written down and crossed only through a published contract

**Principle.** Document each part's responsibilities and what it publishes; everything else is internal. A part publishes an operation for others only when a recorded decision grants that use, the published contract depends on nothing internal, and consumers call it through a client generated from that contract, never through hand-built requests.

**Why.** Unwritten boundaries let logic land in the wrong place and create hidden dependencies. A surface that exposes internals cannot change without breaking its callers, and hand-built requests drift from the real contract.

**Technical Team.** Provide a template for a part's responsibility statement and a reference pattern for a granted contract surface. Contract generation and compatibility tooling sit with Delivery Practices & Tooling.

**Product Teams.** Keep a responsibility statement per part. Publish only granted operations (granted by a recorded decision of the team that owns the part), keep the published types separate from internal ones, and consume other parts and back ends only through generated clients.

**Applies to.** `tech:subdomain/reference-architectures-patterns`, `tech:subdomain/technical-standards`, `tech:subdomain/api-documentation-contract-tooling`, `tech:capability/openapi-specification-generation`, `pt:subdomain/product-engineering`, `pt:capability/api-documentation`.

### EP-ARC-04 Boundary rules are checked by the build, and every exception is an exception record

**Principle.** Express each boundary rule as an automated check that fails the build, not only as a review point. Keep every exception in one list, as an **exception record** with four fields: its reason, the recorded decision that allows it, its owner, and a date by which it is reviewed or expires; a record missing any field fails the check, and widening the list needs a recorded decision of whoever decides that exception (see Product Teams).

**Why.** Rules enforced only by review erode one change at a time. Scattered, unexplained or undated exceptions look like mistakes and quietly grow.

**Technical Team.** Offer reusable checks for the common rules (layering, no reach into another part's internals, published types free of internal ones) and the exception record as one shared format. Advise on exceptions when asked.

**Product Teams.** Run the checks in every build. Add an exception only as a full exception record, and remove it when its reason ends or its date passes without renewal. An exception record under this principle is a way of meeting it: the product's team decides an exception to its own boundary rules. An exception to a requirement an approved standard states is asked of Management's Standards subdomain, which decides after the Technical Team's advice and keeps it in its exceptions register. An exception to a Business Support security or privacy control is granted only by Business Support's Security policy & risk (EP-SEC-15; The Board, 15 December 2026, answer 6). An exception to an approved standard or to a security or privacy policy stays within the risk appetite the board of directors has approved, and each one that leaves a risk is reported to Enterprise risk as a risk entry. Every one of them is kept as the same exception record, which EP-OPS-14 and EP-SEC-15 use.

**Applies to.** `tech:subdomain/technical-standards`, `tech:capability/standards-check-definition`, `tech:capability/standards-exception-advice`, `pt:subdomain/devops`.

### EP-ARC-05 Between domains, send messages, not calls

**Principle.** Parts that own business data do not call each other and wait for an answer: they publish facts, keep local read-only copies of others' facts, and ask an owner for a change by sending it a request that the owner answers with an accepted or refused result. Waiting calls are allowed to shared services (EP-ARC-08) and, by a recorded exception, only on a narrow path where a person needs the answer at once, such as moving money or a live lookup at an outside party.

**Why.** A chain of waiting calls turns one part's outage into many, forces a deployment order, and leaks one part's model into another.

**Technical Team.** Publish the reference pattern: fact and request channels, local copies, a pending state while a request is open, and the form of a recorded exception.

**Product Teams.** Design cross-domain flows with a visible pending state and accept that copies may lag by seconds. Record an exception, as the team's own decision, only for a path a person is waiting on, and state how it degrades (EP-ARC-12).

**Applies to.** `tech:subdomain/reference-architectures-patterns`, `tech:capability/reference-architecture-publication`, `tech:capability/architecture-demonstration`, `pt:subdomain/product-engineering`, `pt:subdomain/domain-modeling-context-mapping`.

### EP-ARC-06 A change and its message are recorded together, and no message is lost in silence

**Principle.** Record a state change and the message announcing it in the same transaction, and send the message afterwards. Receivers handle a repeated message harmlessly, a failed request is always answered to its sender, and each copy is compared against its owner on a schedule and repaired from a replay the owner provides.

**Why.** Sending before the change is saved, or saving without sending, leaves the two sides disagreeing. A request that fails without an answer leaves its sender waiting forever, and copies with no check drift unnoticed.

**Technical Team.** Supply the reference pattern and, where it pays, a reusable component for the outbox, duplicate handling, failure classification (retry or give up) and reconciliation. Observability of message lag and failures sits with Reliability & Observability.

**Product Teams.** Use the pattern for every cross-domain message. Prove with tests that a repeated message changes nothing, that a lost connection is retried and not marked done, and that every failed request reaches its sender.

**Applies to.** `tech:subdomain/reference-architectures-patterns`, `tech:subdomain/reusable-frameworks-components`, `tech:subdomain/reliability-observability-practices`, `pt:subdomain/product-engineering`, `pt:subdomain/sre`.

### EP-ARC-07 Message and interface contracts change by addition

**Principle.** Within a version, only add to a contract. A breaking change gets a new version that runs beside the old one until every consumer has moved, and a field is removed in place only under a recorded plan in which every consumer stops reading it in the same change and older messages stay readable.

**Why.** Published messages are the most rigid interface a product has; changing one in place silently breaks consumers that are not redeployed at the same moment, and old messages may still be replayed.

**Technical Team.** Make additive-only evolution and side-by-side versions part of the proposed contract standard, with a compatibility check.

**Product Teams.** Version every published message and interface. Plan breaking changes as a migration with a defined overlap, and keep older versions readable for as long as they can be replayed.

**Applies to.** `tech:subdomain/technical-standards`, `tech:capability/contract-compatibility-checking`, `tech:capability/api-documentation-standards`, `tech:subdomain/technology-portability-migration-methods`, `pt:subdomain/product-engineering`.

### EP-ARC-08 Shared capabilities are built once, as general services with no memory of callers

**Principle.** A capability many parts need (producing documents, computing tax or a price) is provided once, by a shared service whose contract uses general terms, never terms named after one caller. It keeps nothing between requests unless it owns that data, and people reach it only through the domain part that checks their permission.

**Why.** Each part building its own version duplicates work, gives inconsistent results and spreads libraries and credentials. A shared service that holds callers' content or is reachable directly becomes a second place to secure.

**Technical Team.** Identify candidates for shared services and components, and maintain the ones adopted, in the register of recommended components.

**Product Teams.** Use the product's shared service rather than embedding the capability. Store what you need from its answer yourself, and keep people's access at the domain part that owns their permission.

**Applies to.** `tech:subdomain/reusable-frameworks-components`, `tech:capability/component-intake`, `tech:capability/component-maintenance-and-release`, `tech:capability/component-adoption-support`, `pt:subdomain/product-engineering`, `pt:capability/shipped-component-inventory`.

### EP-ARC-09 Each outside party sits behind one adapter, and providers are interchangeable

**Principle.** Put all contact with an outside party (its credentials, message formats, versions and retries) in one owning part, translating to and from a provider-neutral internal model that changes only when the business need changes. Choose the provider by configuration per customer and country, and record which provider handled each transaction so its follow-ups go back to the same one.

**Why.** Without one owner, vendor formats and secrets leak into every part, and changing provider means rewriting callers. A follow-up sent to a different provider than the one that started the transaction fails or doubles it.

**Technical Team.** Publish the adapter pattern (one adapter per protocol family, versions selectable by configuration, fields the internal model cannot hold recorded rather than dropped, test files from the provider's specifications). Apply it to the standard billing integration.

**Product Teams.** Keep each outside party behind its adapter. Add a provider or a protocol version as new adapter code and configuration, never by forking business logic. Translating a partner's vocabulary and codes at the edge follows EP-DOM-04.

**Applies to.** `tech:subdomain/reference-architectures-patterns`, `tech:subdomain/component-sourcing-build-or-buy`, `tech:capability/standard-billing-integration`, `tech:capability/shared-vendor-selection`, `pt:capability/customer-integration-building`, `pt:capability/billing-integration-operation`.

### EP-ARC-10 Keep regulated data with the provider that is regulated for it

**Principle.** Design so that data carrying heavy legal or compliance duties, such as payment card numbers and identity or bank details collected at onboarding, never enters the product: the provider collects and holds it on its own pages or devices, and the product keeps only references and, for card data, only a provider's reference token, the last four digits and the card type, and only where a report needs them (Business Support's security policy point 6 and privacy requirements point 13, which bind now). Hold each provider's secret credentials in one platform account, in a secret store; where a customer takes payments, make the customer the merchant of record on its own account under that platform account. Money a customer collects as merchant of record is the customer's, and never passes through Durion's own accounts. The configuration and data of the billing service that collects Durion's own revenue sit in Management's Revenue collection & billing operations.

**Why.** Once such data passes through a product, the product inherits the whole compliance regime. Holding and forwarding other businesses' money brings obligations of its own.

**Technical Team.** Use this as a criterion in build-or-buy decisions, starting with the standard billing service. Show the server-first payment pattern, in which the provider collects the card and reports the outcome.

**Product Teams.** Use the provider's hosted collection for regulated data. Store only references, and never log or forward provider secrets or hand-over tokens.

**Applies to.** `tech:subdomain/component-sourcing-build-or-buy`, `tech:capability/billing-service-sourcing`, `tech:capability/standard-billing-integration`, `pt:capability/billing-service-configuration`, `pt:capability/billing-integration-operation`; Business Support's `bss:subdomain/security-policy-risk` and `bss:subdomain/privacy-data-protection` set the binding policy.

### EP-ARC-11 A retried request never repeats its effect

**Principle.** Every change a caller may need to retry after an unknown outcome carries a caller-made key: the same key with the same request returns the first answer without acting again, the same key with a different request or caller is refused, and the key is recorded with the change and kept longer than the longest retry window. When an outside party may or may not have acted, ask it for the status before any resend, never resend blindly, and send what cannot be settled to a person.

**Why.** Networks fail after a request has arrived but before its answer returns. A naive retry then charges twice, records time twice or orders goods twice.

**Technical Team.** Propose one convention for the key (where it travels, its scope, how a request is compared, what a repeat returns, how long it is kept) and a shared helper so every part compares requests the same way. Show the "about to send" pattern, in which the attempt is saved before it is sent, for outside calls.

**Product Teams.** Require a key on every request that moves money, stock or recorded time, or that a client may replay offline. Test crashes before, during and after sending, and give an owner to the cases left for a person.

**Applies to.** `tech:subdomain/technical-standards`, `tech:subdomain/reusable-frameworks-components`, `tech:capability/standard-billing-integration`, `pt:subdomain/product-engineering`, `pt:capability/billing-integration-operation`.

### EP-ARC-12 Say only what you know: degrade or refuse, never invent an answer

**Principle.** When a dependency is down or an answer cannot be given in full, return a clear status, show the value as missing (empty, never zero) with the time it was true, or refuse the whole request and name the reason. Never return a shortened result, a guessed default or a stale value where a wrong number would reach a customer.

**Why.** A plausible but invented answer, such as a zero stock level, a truncated document or an amount in an assumed currency, cannot be told apart from a real one and does more harm than an honest gap.

**Technical Team.** Make a degradation contract a required part of every recorded exception and every shared-service contract, with standard status values.

**Product Teams.** For each dependency, state what the screen or flow does when it fails. Let only the affected component degrade, and refuse outright where the result would be wrong rather than incomplete. This is the server's layer; the answer code for "not here yet" is EP-OPS-03 and what the screen shows is EP-UX-09.

**Applies to.** `tech:subdomain/reference-architectures-patterns`, `tech:subdomain/reliability-observability-practices`, `pt:subdomain/product-engineering`, `pt:subdomain/sre`.

### EP-ARC-13 Identifiers are unique, unguessable, owned and typed

**Principle.** Give every record an identifier that is globally unique, never reused, not guessable, assigned by the part that owns the record and ordered by creation time where order matters. Type identifiers as identifiers in every contract; outside codes follow EP-DOM-04.

**Why.** Counting identifiers reveal how many records exist and invite guessing. Locally unique ones collide when data is merged, and an identifier typed as free text lets invalid values travel deep into the product.

**Technical Team.** Include the identifier rule in the standards and supply a shared generator. Explain when a record legitimately takes its key from another record, and how to declare that with a reason.

**Product Teams.** Generate identifiers only in the owning part, never in clients.

**Applies to.** `tech:subdomain/technical-standards`, `tech:capability/standards-proposal-drafting`, `tech:subdomain/reusable-frameworks-components`, `pt:subdomain/product-engineering`.

### EP-ARC-14 The owning system sets system values, from one clock

**Principle.** Values the system assigns (identifiers, creation and change times, server-set statuses) are set by the owning part and are read-only to clients, which leave them out of requests entirely. Take every recorded time from one replaceable clock, and list the few deliberate uses of real time, such as checking whether another process is alive now, with their reasons.

**Why.** A client-sent or empty timestamp silently overwrites the true value. Times taken from several clocks disagree, cannot be fixed in tests and break ordering when the clock is shifted for simulation.

**Technical Team.** Show the pattern for marking system-set fields read-only in contracts and for injecting one clock, and supply checks that reject other time sources.

**Product Teams.** Mark system-set fields in the product's contracts, never send them from clients, and test with a fixed clock.

**Applies to.** `tech:subdomain/technical-standards`, `tech:capability/standards-check-definition`, `pt:subdomain/product-engineering`.

### EP-ARC-15 Customers sharing one system are kept apart at the lowest layer, and the check fails closed

**Principle.** Where one running system serves many customers, every record a customer owns carries its customer, and the data store itself refuses to show or accept another customer's records, showing nothing when no customer is set. Take the customer as EP-SEC-04 says. Carry it through messages, background jobs, caches, files and logs; keep shared data to an explicit list with reasons, where shared data holds no customer or personal data (Business Support's runtime access policy, rule 5) and another customer's data is never sent to a hosted AI provider (hosted-provider policy, rule 1), both binding now; and prove isolation with tests that try to cross it.

**Why.** Separation enforced only in application code fails the first time one query forgets it, and a customer taken from a request can be forged. One deployment per customer does not scale in cost or operation.

**Technical Team.** Provide the reference architecture for shared and dedicated hosting from the same build, and the isolation tests. Record its relation to Business Support's security and privacy policies, which bind as they are.

**Product Teams.** Decide early whether customers share a system. If they do, keep customers apart as the principle states from the first table, using the reference pattern or the team's own design, and run the cross-customer test in every pipeline.

**Applies to.** `tech:subdomain/reference-architectures-patterns`, `tech:capability/reference-architecture-publication`, `pt:subdomain/product-engineering`, `pt:subdomain/devops`; Business Support's `bss:subdomain/security-policy-risk` sets the binding policy.

### EP-ARC-16 Every amount carries its currency

**Principle.** Store and send every money amount together with its currency code, with no assumed default anywhere. Round each amount by its currency's own rules, and keep conversion between currencies in one authoritative part (EP-ARC-02). This is the money case of EP-DOM-13.

**Why.** A hidden default currency works until the first customer in another country, and then amounts are booked at face value in the wrong currency. Fixed two-decimal rounding is wrong for currencies with other subdivisions.

**Technical Team.** Supply a shared money type and a single list of currencies with their decimal places, and include the rule in the standards.

**Product Teams.** Give each customer one base currency from the start, and refuse amounts in an unsupported currency instead of booking them as if they were in the base one. Check the rules of each new country (tax, payments, cash rounding) and the legal and trade-compliance obligations Compliance publishes for it (sanctions screening and export control) before going live there.

**Applies to.** `tech:subdomain/technical-standards`, `tech:subdomain/reusable-frameworks-components`, `pt:subdomain/product-engineering`, `pt:subdomain/pricing-subscriptions`.

### EP-ARC-17 Decision records say what is true now

**Principle.** Change an architecture decision record in place with a dated amendment that says what changed and why, and keep the replaced wording for the record. Label anything decided but not built as planned, correct the record wherever the system contradicts it, and fold retired documents into it rather than leaving parallel copies. A dated amendment that keeps the replaced wording is the new version of a decision record (EP-DOM-09).

**Why.** A record that describes intent as fact sends people to build against things that do not exist, and scattered or stale copies give conflicting answers.

**Technical Team.** Build these rules into the decision-record method and template, and link each record to the business decision it implements.

**Product Teams.** Keep the product's decision records current with the system, and when a check or a review finds a drift, fix either the record or the system in the same piece of work.

**Applies to.** `tech:subdomain/architecture-decision-practice-adrs`, `tech:capability/adr-and-ddr-practice`, `tech:capability/adr-method-and-templates`, `pt:subdomain/product-engineering`.

## Where it comes from

The principles were drawn from architecture decision records of a product Durion's founders built, kept as general lessons without naming any technology (Technical domain map, "How do Positivity's architecture decision records (ADRs) become part of this ontology?"). The Management agents agreed them as standards in three consent rounds, with the changes listed in [`OUTCOME.md`](../../domain-models/reviews/engineering-principles/standards-review/OUTCOME.md); the CTO agent agreed; The Board approved them on 15 December 2026 (Management domain map, "Are the engineering principles approved as standards?"). The working file is [`principles-architecture.md`](../../domain-models/reviews/engineering-principles/principles-architecture.md).

## Standing of this entry

Accepted: an approved standard Durion chose for itself (an application policy, not an external constraint). It binds the Technical Team and Product Teams under the conditions above. A capability, subdomain or domain named in a rule's "Applies to" is `governed_by` that rule in the graph, except Business Support's own nodes, whose security and privacy policies prevail and which are named in the text only.

## Not settled by this rule


1. **Billing scope.** Settled (The Board, 15 December 2026): the standard billing decision also covers card payments a product takes from its own customers, the case EP-ARC-10 describes; they go through a bought, processor-neutral payment service and card data stays with the provider.
2. **Shared or dedicated hosting by default.** Settled (The Board, 15 December 2026): whether a product serves its customer organisations from one shared system or dedicated ones is decided per product and recorded; both are reference patterns, and neither is the default.
3. **Who decides an exception to a security policy other than the runtime access policy.** Settled (The Board, 15 December 2026): every security and privacy policy has one exception route; Security policy & risk decides, using one exception record (reason, recorded decision, owner, review or expiry date), and Standards is told where an exception touches an approved standard.
