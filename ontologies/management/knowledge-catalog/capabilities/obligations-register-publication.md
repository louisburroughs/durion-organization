---
id: mgmt:catalog/capability/obligations-register-publication
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/obligations-register-publication]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 12)
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Compliance; Decisions from review; open question 8)
  - ontologies/management/domain-models/context-map.md (sections 1, 2 and 3)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and mode; none agreed)
---

# Obligations register publication

Identifies the legal and regulatory obligations that bind the corporation and publishes them, with their required controls, once in a stable versioned form for every domain.

It publishes; it does not advise. Explaining to a team which legal constraints apply to what it wants to do, and helping the team meet them, sits in Business Support's Regulatory & compliance advisory (`bss:capability/legal-constraint-explanation`).

## Where it sits

Compliance subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Inside the domain, Compliance shares one model of risk, obligation and control with Enterprise risk and Disputes & claims (Management context map, section 2, shared kernel).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Compliance officer (`mgmt:role/compliance-officer`).
- Contributing: Trade compliance officer (`mgmt:role/trade-compliance-officer`: sanctions and export-control obligations for the register); Standards steward (`mgmt:role/standards-steward`: translation of published regulatory requirements into working standards).
- Outside the team: external legal counsel gives regulatory advice to Compliance (Management context map, external parties). In Business Support, the Regulatory advisor (`bss:role/regulatory-advisor`) exchanges legal obligations with Compliance, and the Privacy officer (`bss:role/privacy-officer`) privacy obligations.

## How it is done

Candidate. Mode: AI-led and human-approved. Provider: third-party. Reason given in the graph: identifying which legal obligations bind the corporation is legal judgement from outside counsel; a role holder approves each published version.

So the work has two parts: the question of which obligations bind is handed to outside counsel and its answer recorded; a version of the register is then drafted and is published only when the accountable role has approved it.

## Starts when

- A new or changed law, regulation or binding obligation is identified (`mgmt:journey/obligation-adoption`, stage 1; `bss:journey/legal-obligation-tracking`).
- A risk treatment creates an obligation or a control (`mgmt:journey/risk-treatment`, stage 4; context map, Enterprise risk and Compliance, "Risks create obligations; controls report back").
- A domain or journey needs the obligations that apply to something it is doing and none is published for it (for example `mgmt:journey/work-location-change`, stage 2; `mgmt:journey/tax-obligation-in-new-jurisdiction`, stage 2).

## Ends when

A version of the register is published: each obligation in it stands with its required controls, the version is approved, and it is available to every domain as it is. In `bss:journey/framework-or-law-change-realignment` the outcome that matters is that a changed employment obligation is published; that People Enablement learns of it is not yet secured (see Exceptions).

## Exceptions

Settled by the sources:

- An obligation is put forward without its required controls: it is not published (graph description; [policy](../policies/obligations-published-once-for-every-domain.md), point 1).
- Translation of an obligation into working standards starts only after the obligation is published (steward survey Risk & Compliance 12, 7 December 2026). In `mgmt:journey/obligation-adoption`, publication is to come before translation.
- A version is not approved, or is declined at approval: nothing is published and the last published version stands (graph mode, candidate).

Not settled; each is an open question:

- Outside counsel cannot say, or does not deliver, whether an obligation binds.
- The US states (and Canadian provinces) where people and customers are located are not listed, so state and provincial obligations cannot be identified.
- An obligation changes and nothing tells those who rely on the earlier version, beyond the links the context maps carry. No agreed message tells People Enablement (gap in `bss:journey/framework-or-law-change-realignment`, stage 1).
- An obligation is asked for and nothing is published for that subject and place. Absence from the register is not a statement that no obligation exists.
- Business Support's view of the obligations (`bss:capability/legal-obligation-tracking`) and the register differ.

## Rules it depends on

- [Obligations are published once, for every domain](../policies/obligations-published-once-for-every-domain.md) (Management Team, draft).
- "Compliance always leads" a government inquiry or audit, and Compliance owns the trade-compliance programme (Management domain map, Decisions from review). Recorded decisions about neighbouring capabilities; no catalog entry yet, and this capability does not enforce them.
- Laws themselves: none is stated here. The RAG holds research notes on hiring and new-hire employment only (US and Canada, federal level); they are evidence, and they are not a register.

## Used by

- `bss:journey/framework-or-law-change-realignment`, stage 1, "Receipt of the change".
- `mgmt:journey/obligation-adoption`, stages 1, 3 and 5 (its home journey).
- Also, per the journey maps: in the Management Team, hiring-procedure maintenance, role and pay framework publication, work-location change, benefits programme renewal, leave request, long absence, conduct complaint, wage complaint, termination, collective separation, risk treatment, customer data loss risk report, AI agent risk reporting, regulatory filing, the tax and statutory filing cycle, tax obligation in a new jurisdiction, technical standard approval, regulatory requirement to standard, standard exception request and operating rule revision; in Business Support, the privacy requirements lifecycle, contract template upkeep, compliant path design, legal obligation tracking and marketing rule change update.

## Specification

[`../specifications/obligations-register-publication.feature`](../specifications/obligations-register-publication.feature)

## Contract

[`../contracts/obligations-register-publication.md`](../contracts/obligations-register-publication.md) (draft). Cross-domain: [`../contracts/compliance-to-regulatory-compliance-advisory-legal-obligations.md`](../contracts/compliance-to-regulatory-compliance-advisory-legal-obligations.md) (draft).

## Open questions

1. **How a changed obligation reaches People Enablement.** The journey's trigger is "Compliance reports a changed employment obligation", but no context-map row carries obligations from Compliance to People-practice training & materials. The rows that exist go to Talent acquisition ("Employment rules") inside the Management Team and to Regulatory & compliance advisory ("Legal obligations") in Business Support. Whether People Enablement is told directly, through Talent acquisition's changed procedures, or through Regulatory & compliance advisory is not decided.
2. The form of the published language for an obligation is not yet a catalog entry (context map, Next steps, item 2; gap in `mgmt:journey/obligation-adoption`, stage 5). *Proposed (shape only):* each obligation in the register carries its jurisdiction, its source, the domains it applies to and its required controls. Nothing decides this.
3. Whether "the register" is the knowledge catalog itself ("Changes are versioned in the knowledge catalog") or a record of its own.
4. The US states and Canadian provinces where people and customers are located are not listed, so the register cannot be complete for state or provincial law, and no entry may assume a state.
5. How the register relates to Business Support's own "current view of the legal obligations that bind Durion" (`bss:capability/legal-obligation-tracking`): the link is two-way, and which side is the source when they differ is not stated.
6. Who engages outside counsel for this work. Business Support has `bss:capability/outside-counsel-engagement`; the Management context map links external legal counsel directly to Compliance. Not reconciled.
7. Who defines the required controls and their owners (stage 3 of `mgmt:journey/obligation-adoption` lists only this capability and the Compliance officer), and whether the domain that must operate a control has a say.
8. How the register and the published conditions of employment relate when a condition is required by law (Management domain map, open question 8, first item; parked).
9. What a role holder's approval of a version covers: that the version matches counsel's identification, or the legal judgement itself. The graph gives the mode only.
10. Whether a version takes effect when published or on a later date, and what a domain does between an obligation changing and the version being published. Nothing records it.
