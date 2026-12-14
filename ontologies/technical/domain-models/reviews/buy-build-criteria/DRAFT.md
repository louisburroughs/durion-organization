---
id: tech:review/buy-build-criteria
status: draft
owner: tech:domain/architecture-standards
version: 0.1.0
sources:
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "Which of Durion's domains are core?", 14 December 2026)
  - guidelines/product-ontology/02-lifecycle.md (step 1, strategic domain modeling)
  - ontologies/technical/domain-models/domain-map.md (Component sourcing (build or buy); Decisions from review, "Must a product use a hosted decision service", 14 December 2026; "Where is a product's AI model dependency recorded", 14 December 2026)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 22)
  - ontologies/technical/knowledge-catalog/capabilities/build-or-buy-evaluation.md (open questions 1 and 6)
  - ontologies/technical/knowledge-catalog/specifications/build-or-buy-evaluation.feature
  - ontologies/technical/knowledge-catalog/contracts/build-or-buy-evaluation.md
  - ontologies/business-support/knowledge-catalog/policies/data-sent-to-a-hosted-ai-provider.md
  - guidelines/product-ontology/08-how-to-build.md (step 22, item 7, build-or-buy record per runtime component)
---

# Criteria for buying or building: a draft

**Everything in this file is a Proposal.** It comes from Architecture & Standards (Component sourcing). Nothing here is decided until The Board records it in a "Decisions from review" table. It fills open question 6 of the capability entry *Build-or-buy evaluation*: what the options are weighed against.

**Words used here:**

- **Component:** a piece of software a product or Durion's own tooling runs, such as a library, a service or an application.
- **Build:** Durion writes and maintains the component itself.
- **Buy:** Durion pays a vendor for a product or a hosted service.
- **Core, supporting, generic:** The Board's classes of Durion's domains (14 December 2026). *Core* domains carry the mission of a software development shop and SaaS provider. *Supporting* domains are needed but do not set Durion apart. *Generic* domains are the same in most companies and are "candidates for bought or replaceable implementations".
- **Total cost of ownership:** everything a component costs over a stated period: licence or fees, building, hosting, upkeep, people's time and the cost of leaving.

## 1. The default by domain class, and what overrides it

| Domain class | Default | Why |
| --- | --- | --- |
| Core | **Build** the part that sets Durion apart. Buy or adopt open source for the plumbing underneath it. | What makes Durion different should stay in Durion's hands and be easy to change. Plumbing (a database, a CI runner, a graph store) does not set Durion apart even inside a core domain. |
| Supporting | **No default.** Weigh the criteria in section 2. Prefer open source or a small bought product over a large build. | It must work well but does not differentiate. |
| Generic | **Buy** (or hand over to a provider). Build only when nothing on the market meets a binding constraint. | The Board named these domains as candidates for bought or replaceable implementations. |

**What overrides the default,** in this order:

1. **A recorded decision or an approved standard.** Billing is bought, never built (*There is one standard billing service for every product*; Business Support decision Coaching & Advice 15). Such a decision wins over the default and over every criterion below.
2. **A binding constraint** (Management-approved standards, Business Support's security and privacy policies, legal and financial obligations). If buying would break one, the option falls away. If building would mean carrying a burden only a specialist can carry (card data, for example), building falls away.
3. **The criteria in section 2.** Their result can move a component away from its default. A move away from the default needs a short written reason in the build-or-buy record.

## 2. The criteria, in order

Ask them in this order. An early criterion that rules an option out ends the weighing for that option.

| # | Criterion | The question it asks | How it tips the answer |
| --- | --- | --- | --- |
| 1 | Recorded decisions and binding constraints | Does a recorded decision, an approved standard, a security or privacy policy, or a legal or financial obligation already settle it? | Settles it. Nothing below can undo it. |
| 2 | Regulatory burden | Would building make Durion carry a regulated duty that a provider is set up to carry (card data, sales tax across US states and Canadian provinces)? | Tips strongly to **buy** or **provider hand-over**. This is why billing is bought. |
| 3 | Data and privacy | What data would the component receive? Can a vendor hold it under Business Support's policies? | If the vendor cannot meet the policies, **buy** falls away. Personal or customer data sent to a hosted AI provider needs an approved data-handling entry with zero data retention in the contract (*Data sent to a hosted AI provider*, rules 2 to 5). Running a model inside the product's own environment avoids those conditions (rule 9). |
| 4 | Differentiation | Does this component set Durion or the product apart from competitors? | Yes tips to **build** (or buy-and-extend, building only the distinctive part). No tips to **buy** or **open-source adopt**. |
| 5 | AI-provider rules | Does the component call a hosted model? Is the provider on Business Support's list, with IP terms set? | A provider without an approved entry cannot receive catalog content, personal data or customer data. A refused entry returns the choice to the Technical Team. The aim recorded on 14 December 2026 (cut the cost of large-language-model calls, make responses predictable) favours a decision model the product runs itself where it does the job. |
| 6 | Lock-in and exit | Can Durion leave this component in a stated time without losing data or breaking products? Is there an exit plan? | No credible way out tips against **buy** for anything core. For a vendor every product depends on, the exit plan is already a condition of signing (conflict 22). |
| 7 | Maturity of the market | Are there several stable products or a healthy open-source project that do the job? | A mature market tips to **buy** or **open-source adopt**. No market, or one vendor only, tips to **build** or to waiting. |
| 8 | Total cost over a stated horizon | Over the horizon, which option costs less in total, including upkeep and leaving? | The cheaper option wins when criteria 1 to 7 leave a choice. No figure is set here: the horizon and any cost thresholds are set as section 6, question 2 says. |
| 9 | Team capacity | Do the people who would build and maintain it have the time and skill, now and for the horizon? | Too little capacity tips to **buy**, or to **build later** with buying as a bridge. |

## 3. The outcomes allowed

| Outcome | What it means | When it fits |
| --- | --- | --- |
| **Build** | Durion writes and maintains it. | Core and distinctive; no market answer meets a binding constraint; capacity exists. |
| **Buy** | A vendor's product or hosted service, used as it comes. | Generic or supporting; a mature market; the vendor meets the data and privacy policies; an exit plan exists. |
| **Buy-and-extend** | A bought product, with Durion building only the distinctive part on top through the vendor's published interfaces. | A core domain whose plumbing is generic. The extension stays portable: no changes inside the vendor's code. |
| **Open-source adopt** | Use an open-source component and keep it up to date, without paying a vendor for it. | A mature project with a licence Legal has reviewed (Business Support's licence clearance record). Durion's local graph tool (Oxigraph) is an example. |
| **Manual** | People do the work with ordinary tools; no component. | The capability is human-only, or too rare or too small to automate. |
| **Provider hand-over** | An outside expert service does the work, and Durion hands over and receives the result. | The work needs a licence or expertise Durion does not hold (third-party in the graph's `provider`), or a regulated duty belongs with a provider. |

"Not decided" is a state, not an outcome.

## 4. Who decides, and what record is kept

| Case | Who decides | Who else |
| --- | --- | --- |
| A Product Team's own product | **The Product Team**, within published constraints (approved standards, Business Support's policies, legal and financial obligations, its buying limits). | The Technical Team evaluates only when asked, by service request; the outcome obliges the team to nothing (Procurement Advisory 4). It demonstrates; it never gates. Needs agreement from `pt-product-development`. |
| A vendor every product depends on (billing, for example) | Conflict 22: **Component sourcing recommends, and its choice binds on technical fit.** | **Procurement** (Management Team) selects only among vendors the Technical Team evaluated, holds the contract and signs. The supplier risk assessment and the exit plan are conditions of signing. A failing vendor returns to the Technical Team. |
| Durion's own tooling (the tool designs in this repository) | Component sourcing proposes the route; whether that is a decision or a recommendation when money is spent is open (section 6, question 1). | Procurement buys and holds the contract for anything used across teams. |
| A component for shared use (the reusable set) | Component sourcing decides the route. | Procurement buys; Reusable frameworks & components takes it in. |

**The record.** Every outcome gets a build-or-buy record, the one guide 8 step 22 asks for each runtime component. It holds: the need; the domain class and the default; the options compared; each criterion's answer; the outcome and, where it differs from the default, why; the licence review by Legal; the data the component receives, checked against Business Support's policies (and the hosted-AI data-handling entry, if any); where it runs; its cost over the horizon; how to leave it; and the contract points a bought product must honour. A Product Team keeps its own records; Component sourcing keeps the records for shared and Durion-own components. A product's model dependency is also recorded in its shipped-component record (Technical decision, 14 December 2026).

## 5. What changes for the 695 proposed realizations

The current proposals (405 buy, 184 build, 54 manual, 33 provider hand-over, 19 not decided) were made without agreed criteria. They stay as they are until rechecked; **this draft does not recheck them.**

Once the criteria are adopted, a script could flag the following. Each flag means "look again", not "wrong". A flagged proposal is kept if its build-or-buy record gives a reason.

| # | Rule a script could apply | Data it needs |
| --- | --- | --- |
| F1 | A capability in a **core** domain proposed as `buy` is flagged unless it says it is buy-and-extend or plumbing. | The capability's domain (graph: capability `part_of` subdomain `part_of` domain) and the domain's class. |
| F2 | A capability in a **generic** domain proposed as `build` is flagged. | As F1. |
| F3 | A capability whose graph `provider` is third-party but whose realization is not `provider_handover` is flagged, and the reverse. | Graph `props.provider`. |
| F4 | A capability whose graph `mode` is human-only but whose realization is not `manual` is flagged; a `manual` capability whose mode is deterministic or AI-autonomous is flagged. | Graph `props.mode`. |
| F5 | Anything touching billing that is proposed as `build` is flagged as against a recorded decision. | A list of billing capabilities. |
| F6 | A `buy` or `provider_handover` whose operations touch personal data is flagged until its record names the privacy check and an exit plan. | The permissions' personal-data flag; the record. |
| F7 | Every `not decided` is listed for a first evaluation. | The realization field. |

**What is missing for the script:**

- The domains' classes are only in a table of the Management domain map, not in the graphs. A script needs them machine-readable, for example a `props.class` on each `Domain` node. That is a graph change and needs asking.
- The realization field has no value for buy-and-extend or open-source adopt. Adding them changes `scripts/tool_models.py`.
- A realization is set per capability, but a build-or-buy decision is made per component. The five proposed applications group capabilities into components; the recheck should be read per application as well as per capability.
- New checks start as reports that do not fail CI (Governance, 11 December 2026).

## 6. Questions for The Board

**Question 1. Is a build-or-buy outcome a decision or a recommendation?** (Capability open question 1.)

- A. A **decision** on the route and on technical fit. Spending still follows the buying limits and Procurement's role, which already gate money.
- B. A **recommendation** only. Someone else agrees it whenever money is spent.
- C. A decision below the outside-buying limit, a recommendation above it.

*Recommendation: A.* It matches conflict 22 (the choice binds on technical fit) and keeps money where it is already controlled. For a Product Team's own product, the Product Team decides in every option.

**Question 2. Who sets the cost horizon and any cost thresholds, and when?**

- A. One fixed horizon for every record, set now.
- B. A default horizon and thresholds set with the **first operating budget**, where the other figures wait; each record may state a different horizon with a reason.
- C. Each record states its own horizon; no default.

*Recommendation: B.* Who proposes the figures (Strategy & Governance, with Business Support Financial Advisory's advice) needs agreement from `mgmt-strategy-governance` and `mgmt-finance-investor-relations`.

**Question 3. How are the 695 proposals rechecked?**

- A. Add each domain's class to the graph and run rules F1 to F7 as a report; a flagged proposal is kept only with a reason in its tool design.
- B. As A, but the domain agents review only the flagged ones, team by team.
- C. No recheck until a capability is actually built or bought.

*Recommendation: B.* Flags first keep the work small. It needs the graph change and the new realization values described in section 5.

**Question 4. Do the defaults by domain class apply to Product Teams' own products?**

- A. Yes, as **published guidance** in the product-ontology guides (Proposed), which a Product Team may follow or not.
- B. Yes, as a **standard** proposed to the Management Team's Standards subdomain, binding once approved.
- C. No; they cover Durion's own tooling and shared components only.

*Recommendation: A.* Product Teams own their products end to end, and the Technical Team demonstrates rather than polices. Needs agreement from `pt-product-development`.

## Open points, not put to The Board

- Whether the domain classes decided for SilverGraph (Durion's own ontology) apply to a product for customers: each product's team classes its own domains.
- No outside research was done for this draft. If the criteria on card data or sales tax are to cite their sources, the card industry's standards body (`www.pcisecuritystandards.org`) is a candidate for the research allow-list.
- Files a decision would touch: the capability entry, specification and contract *Build-or-buy evaluation* (open questions 1 and 6), guide 8 step 22, guide 2, the Technical domain map's Decisions from review, every `tools/operations/*.yaml` (`realization`), `scripts/tool_models.py`, and the four `graph.yaml` files (domain class).
