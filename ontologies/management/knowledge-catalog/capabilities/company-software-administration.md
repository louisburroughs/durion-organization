---
id: mgmt:catalog/capability/company-software-administration
status: accepted
steward: mgmt:role/workplace-technology-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/company-software-administration]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations; Decisions from review, who runs workplace technology and buys for the corporation; who runs the HR/payroll and finance systems; is the standard billing service part of the finance system; where granting a new employee's access sits, 4 December 2026)
  - ontologies/management/domain-models/context-map.md (Procurement to Workplace technology & support; Workplace technology & support to Payroll & benefits, Accounting & financial reporting and Revenue collection & billing operations)
  - ontologies/management/domain-models/journey-map.md (Equipping a new joiner, stage 4; Resolving a workplace support request, stage 2)
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/contract/joiner-and-leaver-setup
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 13)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-081)
---

# Company software administration

Running the company software and services people use for work, and administering the platform of the HR/payroll and finance systems (accounts, integrations, vendor contact) and staff accounts and access to the billing provider's console, within Business Support's security and access policies.

**Scope of this draft.** Written for the journey *Equipping a new joiner* (`mgmt:journey/workplace-joiner-equipping`, stage 4, "Set-up of company software and licences"). It covers **setting up the company software for a new employee**. Running the software day to day, changes to a system, the platform work on the HR/payroll, finance and billing systems, retention and legal holds on workplace mail and chat, and the leaver side are other journeys and are described here only where a recorded decision limits what this capability may do.

## Where it sits

Workplace technology & support subdomain, Shared Operations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.)

What it does not hold, by recorded decision:

- **Access.** The new employee's accounts are created in [Joiner and leaver setup](joiner-and-leaver-setup.md); what an account may reach is granted, reviewed and revoked in Business Support's Identity & access management (Management domain map, Decisions from review, 4 December 2026).
- **Buying.** Company software is bought through Procurement ([Workplace technology stays within Business Support's security and access policies](../policies/workplace-technology-within-security-and-access-policies.md), point 3; [Buying for the corporation sits in Procurement](../policies/corporate-buying-sits-in-procurement.md)).
- **Configuration and data of the HR/payroll, finance and billing systems.** Workplace technology & support administers the platform (accounts, integrations, vendor contact); Payroll & benefits and Accounting & financial reporting own the configuration and the data of their own system, and the billing service's configuration and data sit in Revenue collection & billing operations (Decisions from review, "Who runs the corporation's HR/payroll and finance systems?", "Is the standard billing service part of the finance system?").

Graph relations (candidates): Procurement, "purchase of the software and subscriptions"; Identity & access management and Security policy & risk (Business Support Team), "the access policies" and "the security policies it works within"; Payroll & benefits, Accounting & financial reporting and Revenue collection & billing operations for the systems above; Records management & retention (Business Support Team), "the retention rules and legal holds carried out on workplace mail and chat".

## Roles

- Accountable: Workplace technology administrator (`mgmt:role/workplace-technology-administrator`).
- Contributing: Corporate buyer (`mgmt:role/corporate-buyer`; purchase of the software and subscriptions); Workplace support agent (`mgmt:role/workplace-support-agent`; first-line help with accounts and access problems).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic, with AI-led and human-approved as the secondary mode (confirmed 9 December 2026, mgmt-081). Provider: in-house. Reason given in the graph: routine administration can be scripted, but changes to access on payroll, finance and billing systems need a role holder's approval. A new employee's standard software bundle needs no per-joiner approval (decisions-steward-survey.md, Shared Operations 13); the approval blocks stay only on changes to payroll, finance or billing access, which the owning function's role approves, with Business Support's Identity & access management checking and granting them as a separate step (The Board, K-08, 10 December 2026, replacing mgmt-081 on who approves).

## Starts when

In this journey: the joiner setup has started for a new employee (stage 3, [Joiner and leaver setup](joiner-and-leaver-setup.md), which receives the joiner signal). No source gives this capability a signal of its own.

## Ends when

The new employee has the company software (part of the journey's outcome: "a working device, accounts with the access their role needs, and the company software, recorded in the asset register"). Recording in the asset register is the next stage ([Workplace asset register](workplace-asset-register.md)).

## Exceptions

None of these is settled by a recorded decision; each is an open question.

- The software is not set up by the first day.
- The hire does not go ahead after the set-up has started.

Settled by a recorded decision:

- The set-up would need company software that is not held: it is bought through Procurement, not in Workplace technology & support.
- A request to change the configuration or the data of the HR/payroll, finance or billing system is not carried out here: those sit with Payroll & benefits, Accounting & financial reporting and Revenue collection & billing operations.
- A request to grant access is not carried out here: access is granted in Identity & access management.
- A new employee gets a standard software bundle with no per-joiner approval; only payroll, finance or billing access needs an approval, granted in Identity & access management (Shared Operations 13).
- A piece of company software needs a licence and none is available: a corporate purchase is started and the set-up waits for it (Shared Operations 13).

## Rules it depends on

- [Workplace technology stays within Business Support's security and access policies](../policies/workplace-technology-within-security-and-access-policies.md) (Management Team, draft).
- [Buying for the corporation sits in Procurement and is paid through Payables](../policies/corporate-buying-sits-in-procurement.md) (Management Team, draft).
- [Access follows access policy](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md) (Business Support Team, draft).
- The split of platform administration from configuration and data (Management domain map, Decisions from review; Management context map, three rows from Workplace technology & support). Recorded, with no catalog entry: see Open questions.

## Used by

- `mgmt:journey/workplace-joiner-equipping`, stage 4, "Set-up of company software and licences".
- Also, per the graphs, and not covered by this draft: `mgmt:journey/workplace-support-request` (stage 2), `mgmt:journey/workplace-leaver-recovery` (stage 4), `mgmt:journey/corporate-system-access-request`, `mgmt:journey/internal-system-lifecycle`, `mgmt:journey/workplace-records-hold-and-retention`, `mgmt:journey/hr-payroll-system-change`, `mgmt:journey/finance-system-change`, `mgmt:journey/suspected-financial-fraud`, `mgmt:journey/shared-vendor-contracting`, `mgmt:journey/mgmt-member-long-absence-cover`, `bss:journey/security-testing-cycle`, `bss:journey/privacy-request-handling` and `bss:journey/legal-hold`.

## Specification

[`../specifications/company-software-administration.feature`](../specifications/company-software-administration.feature)

## Contract

[`../contracts/company-software-administration.md`](../contracts/company-software-administration.md) (draft)

## Open questions

1. **Whether setting up a new employee's ordinary company software needs a role holder's approval.** The graph's primary mode is AI-led and human-approved, but its reason names approval only for "changes to access on payroll, finance and billing systems" and calls routine administration scriptable. Decided (Shared Operations 13): the standard bundle needs no per-joiner approval, and the specification follows that. Closed on 9 December 2026 (mgmt-081): the graph's mode is deterministic with secondary ai-led-human-approved, and the tool design drops the approval blocks on the propose and record operations; approval stays only on changes to payroll, finance or billing access. Who approves those changes is settled (The Board, K-08, 10 December 2026): the owning function's role approves; Identity & access management still checks and grants them as a separate step; the Workplace technology administrator carries them out and never approves.
2. **Whose work the set-up is.** [Joiner and leaver setup](joiner-and-leaver-setup.md) promises that the new employee "has the company software" when the setup is complete, and this capability is a stage of its own in *Equipping a new joiner* but is not listed in stage 8 of *Employing a person a team has selected* (that entry's open question 8). This draft reads the joiner setup as the checklist and this capability as the work on the software.
3. **Which company software a new employee gets**: a standard bundle (Shared Operations 13). What the bundle holds, and whether anything outside it is set up, is not recorded.
4. **Whether set-up waits for a licence**: decided, it waits (Shared Operations 13). What happens when none is available by the first day is not recorded.
5. **Whether a new employee is set up on the HR/payroll, finance or billing platforms as part of this journey**, and who asks. The context map carries platform administration to the three owning subdomains; no source says a joiner's set-up uses those rows. No cross-domain contract exists for any of the three rows.
6. No catalog rule states the split of platform administration from configuration and data; it is recorded in the domain map and the context map only.
7. The content of Business Support's security and access policies is not in the repository; they reach Workplace technology & support on their own context-map row.
8. Who is told that the software is set up (the joiner setup, the asset register, the new employee) is not stated; the asset register's contract covers the leaver side only.
9. What happens to software set up for a hire that does not go ahead.
