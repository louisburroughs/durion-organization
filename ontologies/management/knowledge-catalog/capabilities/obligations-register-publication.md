---
id: mgmt:catalog/capability/obligations-register-publication
status: accepted
steward: mgmt:role/compliance-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/obligations-register-publication]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 12)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 14)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 14)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 17)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 3)
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Compliance; Decisions from review; open question 8)
  - ontologies/management/domain-models/context-map.md (sections 1, 2 and 3)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and mode)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 13)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-089)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-049)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-015, mgmt5-016)
---

# Obligations register publication

Identifies the legal and regulatory obligations that bind the corporation and publishes them, with their required controls, once in a stable versioned form for every domain.

It publishes; it does not advise. Explaining to a team which legal constraints apply to what it wants to do, and helping the team meet them, sits in Business Support's Regulatory & compliance advisory (`bss:capability/legal-constraint-explanation`).

## Where it sits

Compliance subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Inside the domain, Compliance shares one model of risk, obligation and control with Enterprise risk and Disputes & claims (Management context map, section 2, shared kernel).

## Roles

- Accountable: Compliance officer (`mgmt:role/compliance-officer`).
- Contributing: Trade compliance officer (`mgmt:role/trade-compliance-officer`: sanctions and export-control obligations for the register); Standards steward (`mgmt:role/standards-steward`: translation of published regulatory requirements into working standards).
- Outside the team: external legal counsel gives regulatory advice to Compliance (Management context map, external parties). In Business Support, the Regulatory advisor (`bss:role/regulatory-advisor`) exchanges legal obligations with Compliance, and the Privacy officer (`bss:role/privacy-officer`) privacy obligations.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: third-party. Reason given in the graph: identifying which legal obligations bind the corporation is legal judgement from outside counsel; a role holder approves each published version.

So the work has two parts: the question of which obligations bind is handed to outside counsel and its answer recorded; a version of the register is then drafted and is published only when the accountable role has approved it.

## Starts when

- A new or changed law, regulation or binding obligation is identified (`mgmt:journey/obligation-adoption`, stage 1; `bss:journey/legal-obligation-tracking`).
- A risk treatment creates an obligation or a control (`mgmt:journey/risk-treatment`, stage 4; context map, Enterprise risk and Compliance, "Risks create obligations; controls report back").
- A domain or journey needs the obligations that apply to something it is doing and none is published for it (for example `mgmt:journey/work-location-change`, stage 2; `mgmt:journey/tax-obligation-in-new-jurisdiction`, stage 2).
- A team refers a reserved matter that Business Support's compliant-path design has named reserved to Compliance (stage 6 of `bss:journey/compliant-path-design`). Every such matter is received here; a sanctions or export-control matter is passed on inside Compliance to `mgmt:capability/trade-compliance-programme` (fourth open register, bss4-049, 11 December 2026; draft). The referral arrives on one team-level row, "Any team (the subdomain that refers, named in the message) to Compliance", and is taken in by its own intake step, not by the hand-over to counsel; the trade matter is recorded for the Trade compliance officer (fifth open register, mgmt5-015 and mgmt5-016, 11 December 2026; draft).

## Ends when

A version of the register is published: each obligation in it stands with its required controls, the version is approved, and it is available to every domain as it is. In `bss:journey/framework-or-law-change-realignment` the outcome that matters is that a changed employment obligation is published; People-practice training & materials reads it there directly (People Enablement 3).

## Exceptions

Settled by the sources:

- An obligation is put forward without its required controls: it is not published (graph description; [policy](../policies/obligations-published-once-for-every-domain.md), point 1).
- Translation of an obligation into working standards starts only after the obligation is published (steward survey Risk & Compliance 12, 7 December 2026). In `mgmt:journey/obligation-adoption`, publication is to come before translation.
- A version is not approved, or is declined at approval: nothing is published and the last published version stands (graph mode, candidate).
- The register is the single source. Regulatory & compliance advisory watches the law and passes changes to Compliance, which updates the register and declares any mandatory change; Legal's obligation tracking only feeds the register, and Privacy & data protection reads it (steward survey, Business Support, Legal 14). *Decided 9 December 2026 (conflicts outcome, conflict 13, B):* Compliance declares a mandatory change that comes from a legal obligation and fixes its date; Shared services management publishes it to the teams, tracks progress and takes requests for a later date (Risk & Compliance other 19). Compliance does not run delivery tracking. A change that comes from a standard or a vendor exit is not declared here.
- *Decided 9 December 2026 (open register, mgmt-089):* the register is the single source for any condition of employment that the law requires. `mgmt:capability/conditions-of-employment-publication` in Talent acquisition publishes such a condition citing its register entry and does not restate the legal text (graph edge `relates_to` this capability, role "source of a legally required condition"). A condition Durion sets itself is published in Talent acquisition alone and is not in the register.
- People-practice training & materials reads the published register directly and asks Regulatory & compliance advisory only when it needs an explanation; its revision does not wait for one (steward survey, Business Support, People Enablement 3).

Not settled; each is an open question:

- Outside counsel cannot say, or does not deliver, whether an obligation binds.
- The US states (and Canadian provinces) where people and customers are located are not listed, so state and provincial obligations cannot be identified.
- An obligation changes and nothing tells those who rely on the earlier version, beyond the links the context maps carry and the direct readers above.
- An obligation is asked for and nothing is published for that subject and place. Absence from the register is not a statement that no obligation exists.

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

1. **How a changed obligation reaches People Enablement.** *Decided 7 December 2026 (steward survey, Business Support, People Enablement 3):* People-practice training & materials reads the published register directly. Proposed graph edges: this capability `triggers` `bss:capability/hiring-and-interviewing-training` and `bss:capability/onboarding-and-feedback-materials`.2. The form of the published language for an obligation is not yet a catalog entry (context map, Next steps, item 2; gap in `mgmt:journey/obligation-adoption`, stage 5). *Proposed (shape only):* each obligation in the register carries its jurisdiction, its source, the domains it applies to and its required controls. Nothing decides this.
3. Whether "the register" is the knowledge catalog itself ("Changes are versioned in the knowledge catalog") or a record of its own.
4. The US states and Canadian provinces where people and customers are located are not listed, so the register cannot be complete for state or provincial law, and no entry may assume a state.
5. *Decided 7 December 2026 (steward survey, Business Support, Legal 14):* the register is the single source, and Business Support keeps no view of its own beside it.
6. Who engages outside counsel for this work. *Decided in part:* there is one outside counsel relationship (steward survey, Business Support, People Enablement 17 and Legal 17), and counsel for disputes and inquiries is instructed from Disputes & claims (steward survey Risk & Compliance 14). Who instructs counsel for identifying obligations is not stated.
7. Who defines the required controls and their owners (stage 3 of `mgmt:journey/obligation-adoption` lists only this capability and the Compliance officer), and whether the domain that must operate a control has a say.
8. *Decided 9 December 2026 (open register, mgmt-089):* the register is the single source of a condition required by law; the published condition cites its register entry (see Exceptions). Closed here; the Management domain map's open question 8, first item, is closed by the same decision.
9. What a role holder's approval of a version covers: that the version matches counsel's identification, or the legal judgement itself. The graph gives the mode only.
10. Whether a version takes effect when published or on a later date, and what a domain does between an obligation changing and the version being published. Nothing records it.
