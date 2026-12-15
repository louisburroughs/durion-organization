---
id: tech:review/buy-build-criteria
status: draft
owner: tech:domain/architecture-standards
version: 0.4.0
sources:
  - ontologies/technical/domain-models/domain-map.md (Decisions from review, "What should Durion's buy-or-build criteria weigh?", 14 December 2026)
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "Which of Durion's domains are core?", 14 December 2026)
  - guidelines/product-ontology/02-lifecycle.md (step 1, strategic domain modeling)
  - ontologies/technical/domain-models/domain-map.md (Component sourcing (build or buy); Decisions from review, "Must a product use a hosted decision service", 14 December 2026; "Where is a product's AI model dependency recorded", 14 December 2026)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 22)
  - ontologies/technical/knowledge-catalog/capabilities/build-or-buy-evaluation.md (open questions 1 and 6)
  - ontologies/technical/knowledge-catalog/specifications/build-or-buy-evaluation.feature
  - ontologies/technical/knowledge-catalog/contracts/build-or-buy-evaluation.md
  - ontologies/business-support/knowledge-catalog/policies/data-sent-to-a-hosted-ai-provider.md
  - guidelines/product-ontology/08-how-to-build.md (step 22, item 7, build-or-buy record per runtime component)
  - ontologies/technical/domain-models/reviews/buy-build-criteria/check/bss-legal.md (check of v0.3.0)
  - ontologies/technical/domain-models/reviews/buy-build-criteria/check/bss-procurement-advisory.md (check of v0.3.0)
  - ontologies/business-support/domain-models/domain-map.md (Decisions from review, "Is legal advice given in-house or by an outside expert service?"; Scope decisions, Procurement)
  - ontologies/technical/knowledge-catalog/capabilities/licence-clearance-record-keeping.md (licence advice from Intellectual property support)
---

# Criteria for buying or building: a draft

**Everything in this file is a Proposal**, except the section on The Board's inputs. It comes from Architecture & Standards (Component sourcing). Nothing here is decided until The Board records it in a "Decisions from review" table. It fills open question 6 of the capability entry *Build-or-buy evaluation*: what the options are weighed against.

## The Board's inputs (14 December 2026)

Recorded in the Technical domain map, Decisions from review, "What should Durion's buy-or-build criteria weigh?". Where this draft and these inputs differ, the inputs prevail.

1. **Judge on today's AI marketplace, not only on current market prices.** Building functionality is now much cheaper than it was.
2. **Lean to the buy side,** chiefly **open-source platforms and cheaper platforms with little functionality**, which Durion **augments in its own systems**.
3. **Avoid a big dependency on SaaS providers.**
4. **Where the work needs legal expertise, hire experts** rather than build that expertise into Durion's systems, above all where the law may shift.
5. **SaaS is fine where specialist, fast-moving expertise or a hard compliance burden calls for it:** billing and card processing under PCI, and identity and access management, where cybersecurity threats move fast and Durion should stay at the cutting edge. The aim is to lean away from outsourcing everything to SaaS providers and from carrying many subscriptions to manage, **not to rule SaaS out.**

## Words used here

- **Component:** a piece of software a product or Durion's own tooling runs, such as a library, a service or an application.
- **Build:** Durion writes and maintains the component itself.
- **Buy:** Durion pays a vendor for a product or a hosted service.
- **Thin platform:** a cheap product with little functionality of its own (a store, a queue, a form engine, a workflow runner). Durion adds the behaviour it needs in its own systems.
- **Full-featured SaaS:** a hosted service (software as a service) that does the whole job, holding the data and running the workflow inside the vendor's systems.
- **Specialist-service class:** work where a hard compliance burden or fast-moving security expertise makes a full-featured SaaS the normal choice (input 5). Its two members so far are **billing and card processing** (PCI, the card industry's data-security rules) and **identity and access management** (granting, reviewing and revoking access; Business Support's Identity & access management subdomain).
- **Subscription:** a recurring paid account with an outside service, which someone must manage, renew, review and eventually leave.
- **Core, supporting, generic:** The Board's classes of Durion's domains (14 December 2026). *Core* domains carry the mission of a software development shop and SaaS provider. *Supporting* domains are needed but do not set Durion apart. *Generic* domains are the same in most companies and are "candidates for bought or replaceable implementations".
- **Total cost of ownership:** everything a component costs over a stated period: licence or fees, building, hosting, upkeep, people's time and the cost of leaving.

## 1. The default by domain class, and what overrides it

**In every class the usual answer is the same shape** (inputs 2 and 3): take an open-source platform, or a cheap thin platform, and add what Durion needs in its own systems. The class changes how much Durion adds and how strongly a full-featured SaaS is resisted. The aim is fewer outside dependencies and fewer subscriptions to manage, not no SaaS at all (input 5).

**The specialist-service class is the named exception** (input 5). For billing and card processing, and for identity and access management, a full-featured SaaS is a **normal choice in any domain class**, needing no special reason: a specialist provider carries the compliance burden or keeps pace with security threats better than Durion could. It still gets a build-or-buy record, an exit plan and the data and privacy checks. Other work joins the class only by a recorded decision (section 6, question 2).

| Domain class | Default | A full-featured SaaS (outside the specialist-service class) | Building from nothing |
| --- | --- | --- | --- |
| Core | **Open-source adopt or buy-and-extend**, with the distinctive behaviour built in Durion's own systems. | Needs a strong written reason. Never where it would own core data or a core workflow. | Fits when no open-source or thin platform is a sound base; cheap with today's AI tools (input 1). |
| Supporting | **Open-source adopt or buy-and-extend.** | Needs a written reason. | Fits when AI-assisted building costs less than adapting a platform. |
| Generic | **Open-source adopt or buy-and-extend**; **provider hand-over** where the work needs legal expertise (input 4). | Allowed with a reason, if the data can be taken out whole and an exit plan exists. | Rarely: generic work is what the market already does. |

**Legal expertise, in any class, comes from an outside expert, through Legal.** Business Support's Legal instructs the outside expert and works with the result, as the Business Support domain map already decides ("Is legal advice given in-house or by an outside expert service?"). Durion's own systems carry the hand-over, the record of the result and any rule the expert has given; never Durion's own reading of the law. Record-keeping and process work in Legal (recording IP, keeping the contract repository, running off-boarding) is not legal judgement and is weighed like any other work.

**What overrides the default,** in this order:

1. **A recorded decision or an approved standard.** Billing is a bought third-party service, never built (*There is one standard billing service for every product*; Business Support decision Coaching & Advice 15). It is a full-featured SaaS in the specialist-service class, and it agrees with inputs 4 and 5. Two burdens make it so. **PCI DSS** is the card industry's data-security standard, not a law: it binds Durion through its contract with the card processor, which makes it a contractual obligation and so a binding constraint. (Whether any US state's law refers to it is not researched; the states involved are open.) **Sales tax** is law, set by each US state (and by Canada's federal and provincial rules, if Durion sells there), and it shifts. The provider does the work, but Durion may still be the merchant and the seller, so the provider contract must say who carries which duty. It still needs an exit plan (conflict 22).
2. **A binding constraint** (Management-approved standards, Business Support's security and privacy policies, legal and financial obligations). If an option would break one, it falls away.
3. **The criteria in section 2.** A move away from the default needs a short written reason in the build-or-buy record.

## 2. The criteria, in order

Ask them in this order. An early criterion that rules an option out ends the weighing for that option.

| # | Criterion | The question it asks | How it tips the answer |
| --- | --- | --- | --- |
| 1 | Recorded decisions and binding constraints | Does a recorded decision, an approved standard, a security or privacy policy, or a legal or financial obligation already settle it? | Settles it. Nothing below can undo it. |
| 2 | Legal expertise | Does the work need legal judgement, or carry a duty set by law or by a binding contract (card data under the processor contract, sales tax, privacy, employment law), especially where the law may change? | Tips to **provider hand-over**, with Legal instructing the outside expert (input 4). Durion holds the hand-over, the record of the result, and any rule the expert has given, with its source, jurisdiction and a review trigger (a change in the law). It never holds its own reading of the law. **A hand-over moves the work, not the duty:** Durion may still be the merchant, the seller, the employer or the business responsible for the data, so the provider contract must set out who carries which duty, with Legal's Contract support advising on the terms. |
| 3 | Data and privacy | What data would the component receive? Can a vendor hold it under Business Support's policies? | If the vendor cannot meet the policies, that option falls away. Personal or customer data sent to a hosted AI provider needs an approved data-handling entry with zero data retention in the contract (*Data sent to a hosted AI provider*, rules 2 to 5). A model run inside the product's own environment avoids those conditions (rule 9). |
| 4 | SaaS dependency and subscriptions | Is this work in the specialist-service class? If not: would a SaaS provider hold Durion's core data or run a core workflow, so that Durion could not work or leave without it? And would it add one more subscription to manage where a platform Durion runs would do? | **A strong criterion** (inputs 3 and 5). In the specialist-service class, a full-featured SaaS is a normal choice and this criterion asks only for an exit plan. Outside it, holding core data or running a core workflow rules out a full-featured SaaS for core domains, and needs a written reason elsewhere; each new subscription counts against the option. It favours a platform Durion runs or can replace, with the data in Durion's hands and the extension portable. Paid support, a hosted edition or a commercial licence for an open-source project counts as a subscription. For a Product Team's own vendor, the exit plan is the team's own record (Procurement Advisory's checklist on request); nobody else's result is needed. |
| 5 | An open-source or thin platform exists | Is there a healthy open-source project, or a cheap thin platform, that does the plumbing? | Yes tips to **open-source adopt** or **buy-and-extend** (input 2). A licence on a published list of pre-cleared licences needs no review; Legal (Intellectual property support) reviews a licence outside the list, or any licence on request. No tips to **build**. |
| 6 | Differentiation | Which part sets Durion or the product apart? | That part is built in Durion's own systems, on top of the platform. |
| 7 | AI-provider rules | Does the component call a hosted model? Is the provider on Business Support's list, with IP terms set? | A provider without an approved entry cannot receive catalog content, personal data or customer data. A refused entry returns the choice to the Technical Team. The aim recorded on 14 December 2026 (cut the cost of large-language-model calls, make responses predictable) favours a decision model the product runs itself where that works. |
| 8 | Total cost on today's AI marketplace | Over the stated horizon, which option costs less in total, with building costed at what AI-assisted building costs now (input 1), not at older estimates? | The cheaper option wins when criteria 1 to 7 leave a choice. No figure is set here: the horizon and any thresholds wait for the first operating budget (section 6, open points). |
| 9 | Team capacity | Do the people who would build and maintain the extension have the time and skill for the horizon? | Too little capacity tips to a platform that does more out of the box, with a reason under criterion 4. |

## 3. The outcomes allowed

| Outcome | What it means | When it fits |
| --- | --- | --- |
| **Open-source adopt** | Use an open-source platform and keep it up to date, adding Durion's behaviour in Durion's own systems. | **The usual outcome.** A healthy project whose licence is on the pre-cleared list, or which Legal has reviewed (recorded in Business Support's licence clearance record). Durion's local graph tool (Oxigraph) is an example. |
| **Buy-and-extend** | Buy a cheap thin platform and build the distinctive behaviour on top, through its published interfaces only. | **The usual outcome** when no open-source platform fits. The extension stays portable and the data stays exportable. |
| **Build** | Durion writes and maintains the whole component. | No sound platform exists, or AI-assisted building is clearly cheaper than adapting one. |
| **Buy** (full-featured) | A vendor's product or SaaS used as it comes. | **A normal choice in the specialist-service class** (billing and card processing; identity and access management), with an exit plan. Elsewhere, only with a written reason under criterion 4, an exit plan and exportable data, and never where it owns core data or a core workflow. |
| **Provider hand-over** | An outside expert service does the work; Durion hands over and keeps the result. | **Work that needs legal judgement** (input 4), instructed through Legal, or a licence or expertise Durion does not hold (third-party in the graph's `provider`). An outside AI that gives legal advice is a provider hand-over too, and criterion 7 applies to it. |
| **Manual** | People do the work with ordinary tools; no component. | The capability is human-only, or too rare or too small to automate. |

"Not decided" is a state, not an outcome.

## 4. Who decides, and what record is kept

| Case | Who decides | Who else |
| --- | --- | --- |
| A Product Team's own product | **The Product Team**, within published constraints (approved standards, Business Support's policies, legal and financial obligations, its buying limits). | The Technical Team evaluates only when asked, by service request; the outcome obliges the team to nothing (Procurement Advisory 4). It demonstrates; it never gates. Needs agreement from `pt-product-development`. |
| A vendor every product depends on (billing, for example) | Conflict 22: **Component sourcing recommends, and its choice binds on technical fit.** | **Procurement** (Management Team) selects only among vendors the Technical Team evaluated, holds the contract and signs. The supplier risk assessment and the exit plan are conditions of signing. A failing vendor returns to the Technical Team. |
| Durion's own tooling (the tool designs in this repository) | Component sourcing proposes the route; whether that is a decision or a recommendation when money is spent is open (question 1). | Procurement buys and holds the contract for anything used across teams. |
| Outside legal expertise | **A Product Team brings its legal need to Legal as a service request. Legal instructs the outside expert** and works with the team on the result (Business Support domain map, outside-expert decision). The team decides what it does with the advice; Legal enables, it does not gate. For the corporation's own matters, the recorded decisions on who instructs counsel apply. | Procurement (Management Team) buys outside legal services for the corporation. Who buys those Business Support uses to serve Product Teams is open (needs agreement from `mgmt-shared-operations`). |

**The record.** Every outcome gets a build-or-buy record, the one guide 8 step 22 asks for each runtime component. It holds: the need; the domain class and the default; the platform used as a base, if any; the options compared; each criterion's answer, including whether the work is in the specialist-service class, the SaaS-dependency answer, whether the option is a new subscription and its renewal date; the outcome and, where it differs from the default, why; the licence (pre-cleared, or Legal's review); the data the component receives, checked against Business Support's policies (and the hosted-AI data-handling entry, if any); where it runs; its cost over the horizon, with building costed at today's AI-assisted rates; how to leave it and take the data out; and the contract points a bought product must honour. A Product Team keeps its own records, including its own exit plans and subscriptions, which nobody reviews; Component sourcing keeps the records for shared and Durion-own components. A product's model dependency is also recorded in its shipped-component record (Technical decision, 14 December 2026).

## 5. What changes for the 695 proposed realizations

The current proposals (405 buy, 184 build, 54 manual, 33 provider hand-over, 19 not decided) were made without agreed criteria and before The Board's inputs. Many of the 405 `buy` proposals are likely to be full-featured products, which input 3 now resists outside the specialist-service class; together they would also mean many subscriptions to manage. They stay as they are until rechecked; **this draft does not recheck them.**

Once the criteria are adopted, a script could flag the following. Each flag means "look again", not "wrong". A flagged proposal is kept if its build-or-buy record gives a reason.

| # | Rule a script could apply | Data it needs |
| --- | --- | --- |
| F0 | Before any flag: a capability in the **specialist-service class** (billing and card processing; identity and access management) is exempt from F1, F2 and F4. A full-featured `buy` there is expected; only F6's exit-plan and privacy check applies. | A machine-readable list of the class's capabilities, for example by subdomain (Business Support's Identity & access management; the billing capabilities). |
| F1 | Outside the class, every `buy` is flagged until it says whether it is open-source adopt, buy-and-extend or full-featured; a full-featured `buy` in a **core** domain is flagged as a SaaS dependency needing a strong reason. | The capability's domain (graph: capability `part_of` subdomain `part_of` domain), the domain's class, and the new realization values. |
| F2 | Outside the class, a full-featured `buy` in a supporting or generic domain with no exit plan or no data export is flagged. The report also counts the subscriptions the proposals add, per application and in total, so the number to manage can be seen. | The record's exit and export fields; which proposals are separate subscriptions. |
| F3 | A `build` is flagged for provider hand-over when the capability's graph `provider` is third-party, or when its owning domain agent marks it as needing legal judgement: privacy (Privacy & data protection, confirmed by `bss-data-management-security`), tax and employment work, and Risk & Compliance's own part (confirmed by `mgmt-risk-compliance`). Legal's record-keeping and process work is not flagged. | Graph `props.provider`; a legal-judgement mark set by each owning agent. |
| F4 | Outside the class, a `build` with no record that an open-source or thin platform was looked for is flagged. (In the class, a `build` is flagged instead for a specialist SaaS to be considered.) | The record's base-platform field. |
| F5 | The graph and the realization disagree: `provider` third-party but not `provider_handover` (or the reverse); `mode` human-only but not `manual`; `manual` with mode deterministic or AI-autonomous. | Graph `props.provider` and `props.mode`. |
| F6 | Anything touching billing proposed as `build` is flagged as against a recorded decision; a `buy` or `provider_handover` whose operations touch personal data is flagged until its record names the privacy check and an exit plan. | A list of billing capabilities; the permissions' personal-data flag. |
| F7 | Every `not decided` is listed for a first evaluation. | The realization field. |

**What is missing for the script:**

- The domains' classes are only in a table of the Management domain map, not in the graphs. A script needs them machine-readable, for example a `props.class` on each `Domain` node. That is a graph change and needs asking.
- The specialist-service class has no machine-readable list yet.
- The realization field has no value for open-source adopt or buy-and-extend, and no way to mark a `buy` as full-featured or as a separate subscription. Adding them changes `scripts/tool_models.py`.
- F3 needs a legal-judgement mark that does not exist yet; each owning domain agent sets and confirms its own. F3 and F5 overlap on third-party capabilities; the report shows such a finding once.
- F2's subscription count covers Product Teams' subscriptions only from their own build-or-buy records, as a report; nothing is reviewed.
- A realization is set per capability, but a build-or-buy decision is made per component. The five proposed applications group capabilities into components; the recheck should be read per application as well as per capability.
- New checks start as reports that do not fail CI (Governance, 11 December 2026).

## 6. Questions for The Board

The inputs settle the old question on cost (judge on today's AI marketplace; figures wait for the first operating budget, as elsewhere in the record), so it is dropped. Input 5 and the two checks (`check/bss-legal.md`, `check/bss-procurement-advisory.md`) settle most of the old question 2: a SaaS outside the specialist-service class needs a reason when it holds core data or runs a core workflow that Durion cannot take out within a stated time; there is **no cap** on subscriptions; the subscription register covers only the corporation's subscriptions and the vendors every product depends on, never a Product Team's own; and work joins the specialist-service class by a recorded Board decision, proposed by Component sourcing with `bss-data-management-security` for security work. What is left is who keeps the register, a cross-team conflict, which is now question 2.

**Question 1. Is a build-or-buy outcome a decision or a recommendation?** (Capability open question 1.)

- A. A **decision** on the route and on technical fit. Spending still follows the buying limits and Procurement's role, which already gate money.
- B. A **recommendation** only. Someone else agrees it whenever money is spent.
- C. A decision below the outside-buying limit, a recommendation above it.

*Recommendation: A.* It matches conflict 22 (the choice binds on technical fit) and keeps money where it is already controlled. For a Product Team's own product, the Product Team decides in every option.

**Question 2. Who keeps the register of the corporation's subscriptions?** (Cross-team conflict: it changes a capability's owner.)

- A. **Procurement (Management Team)** keeps it, because a subscription's renewal date, notice period, cost and contract holder are procurement records. The Technical Team's Recommendation and adoption register points to it for the technical dependency.
- B. **The Technical Team** keeps it inside the Recommendation and adoption register, and Procurement reads it.
- C. Two registers: Procurement keeps the commercial facts, the Technical Team keeps the dependency facts, linked by vendor.

*Recommendation: A.* The commercial facts are Procurement's, and the Technical Team keeps no contracts (conflict 22). Needs agreement from `mgmt-shared-operations`.

**Question 3. How are the 695 proposals rechecked?**

- A. Add each domain's class to the graph, list the specialist-service class's capabilities, add the new realization values, and run rules F0 to F7 as a report; a flagged proposal is kept only with a reason in its tool design.
- B. As A, but the domain agents review only the flagged ones, team by team.
- C. No recheck until a capability is actually built or bought.

*Recommendation: B.* Flags first keep the work small. It needs the graph change and the new realization values in section 5.

**Question 4. Do these criteria apply to Product Teams' own products?**

- A. Yes, as **published guidance** in the product-ontology guides (Proposed), which a Product Team may follow or not.
- B. Yes, as a **standard** proposed to the Management Team's Standards subdomain, binding once approved.
- C. No; they cover Durion's own tooling and shared components only.

*Recommendation: A.* Product Teams own their products end to end, and the Technical Team demonstrates rather than polices. Needs agreement from `pt-product-development`.

## Cross-team conflicts

From the checks in `check/`. Each is named with both sides and what its answer would change.

| # | Conflict | Sides | What it changes | State |
| --- | --- | --- | --- | --- |
| X1 | Who keeps the register of the corporation's subscriptions | This draft (v0.3.0: Recommendation and adoption register, Technical Team) and `check/bss-procurement-advisory.md` (Procurement, Management Team; `mgmt-shared-operations`) | A capability's owner | **Open: question 2.** |
| X2 | Where a Product Team's legal need goes | This draft (v0.3.0: the team chose provider hand-over itself) and `check/bss-legal.md` with the Business Support domain map's outside-expert decision (through Legal) | A capability's owner | **Met:** the draft now follows the recorded decision; no Board question needed. |
| X3 | Whether open-source licence review gates a Product Team's adoption | This draft (v0.3.0: "needs Legal's review") and `check/bss-procurement-advisory.md` (no routine gates) | A specification's outcome | **Met in the draft** with a pre-cleared licence list and review on request. Needs agreement from `bss-legal`, who owns licence advice and would publish the list. |

## Open points, not put to The Board

- **Who buys outside legal services that Business Support uses to serve Product Teams**: Business Support's own budget or Procurement. Raised by `bss-legal`; not this domain's to decide. Park in the Business Support domain map's open questions, with `mgmt-shared-operations`.
- **PCI and state law:** which US states' laws refer to PCI DSS, and which states' privacy laws apply, depend on where customers and data are (open in the record). Canada's federal privacy law (PIPEDA) keeps a business responsible for personal data it passes to a provider; this needs a research note before it is relied on.
- **Exit-plan checklist** from Procurement Advisory, offered on request and referenced (not required) by the build-or-buy record: Business Support's own decision.
- **The cost horizon and any thresholds** wait for the first operating budget, as other figures in the record do. Who proposes them (Strategy & Governance, with Business Support Financial Advisory's advice) needs agreement from `mgmt-strategy-governance` and `mgmt-finance-investor-relations`.
- Whether the domain classes decided for SilverGraph (Durion's own ontology) apply to a product for customers: each product's team classes its own domains.
- No outside research was done for this draft. If the criteria on card data or sales tax are to cite their sources, the card industry's standards body (`www.pcisecuritystandards.org`) is a candidate for the research allow-list.
- Files a decision would touch: the capability entry, specification and contract *Build-or-buy evaluation* (open questions 1 and 6; the specification's billing scenario stays), guide 8 step 22, guide 2, every `tools/operations/*.yaml` (`realization`), `scripts/tool_models.py`, and the four `graph.yaml` files (domain class).

## The Board's answers (14 December 2026)

These settle the questions above. Where they differ from the Proposals, they prevail.

1. **Recommendation, not decision.** What the criteria point to is a recommendation. The owning team weighs it and may go another way, recording why.
2. **Management's Procurement keeps the subscription register** (the corporation's subscriptions and the vendors every product depends on). Product Teams' own subscriptions stay off it.
3. **Every existing buy-or-build proposal is reviewed again** against the criteria, each by its team's agent. The flags F0 to F7 help the review; they do not limit it.
4. **Guidance only for Product Teams.** Binding constraints (billing, security and privacy policies, law) still bind.

5. **Conflict 22 still stands.** For a vendor every product depends on, the Technical Team's choice binds on technical fit; Procurement selects and signs. The criteria only recommend everywhere else.

**Pre-cleared open-source licence list:** `bss-legal` agrees, with conditions (`check/bss-legal-licences.md`): Legal's Intellectual property support keeps and publishes the list; a review is triggered by a licence not on the list, any request, a licence change, or a use the entry does not cover (distribution, modification, hosting); strong or network copyleft, source-available, unusual-term and dual licences always come to Legal. Still a Proposal until The Board confirms the criteria.
