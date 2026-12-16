---
id: mgmt:catalog/contract/company-software-administration
status: accepted
steward: mgmt:role/workplace-technology-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/company-software-administration
graph_nodes: [mgmt:capability/company-software-administration]
sources:
  - mgmt:catalog/capability/company-software-administration
  - mgmt:catalog/specification/company-software-administration
  - mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/contract/joiner-and-leaver-setup
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 13)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-081)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (A3, R-16, P-25)
---

# Company software administration: capability contract

Promises that, once the joiner setup has started for a new employee, the new employee has the standard software bundle, with no per-joiner approval (Shared Operations 13), set up within Business Support's security and access policies. It buys nothing, grants no access and changes no configuration or data of the HR/payroll, finance or billing systems. It covers the set-up for a new employee only (`mgmt:journey/workplace-joiner-equipping`, stage 4).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That the joiner setup has started | That a new employee is being equipped, with the accounts created for the person | Workplace technology & support (Joiner and leaver setup; same subdomain) | yes; held in Workplace technology & support | always |
| The company software the new employee is to have | The standard software bundle (Shared Operations 13). What the bundle holds is set by kind (The Board, P-25); whether software outside it is set up is open (entry, open question 3) | *Proposed:* Open | no | always |
| The security and access policies | Published policies | Security policy & risk and Identity & access management (Business Support Team), on the context-map row "Security and access policies" into Workplace technology & support | no | always |
| Whether a licence is available | For software that needs one, whether the corporation holds a licence the new employee can use | Procurement (Renewal and licence tracking; same domain) | no | when the software needs a licence |
| The approval of the set-up | That the proposed set-up may be carried out | For payroll, finance or billing access: the owning function's role (The Board, R-16, K-08); *Proposed:* for software outside the bundle: open | no | Not for the standard bundle (Shared Operations 13). Approval stays only for software outside the bundle and for payroll, finance or billing access (mgmt-081; the approver is the owning function's role, K-08); see open question 1 |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The proposed set-up | Which company software is to be set up for the new employee | Workplace technology administrator | yes |
| That the company software is set up | That the new employee has the company software | Workplace technology & support (Joiner and leaver setup; Workplace asset register). *Proposed:* Open: who else is told (entry, open question 8) | yes; held in Workplace technology & support |
| The need for company software or a licence | What the corporation does not hold and the set-up needs | Procurement (Renewal and licence tracking; Corporate purchasing). Context-map row Procurement to Workplace technology & support, "Devices and software" | no |
| *Proposed.* The use of a licence | That a licence has been taken into use | Procurement (Renewal and licence tracking). Open: whether it is reported directly or read from the asset register (tracking entry, open question 1) | Open |

## Preconditions

1. The joiner setup has started for the new employee (`mgmt:catalog/contract/joiner-and-leaver-setup`, guarantee 1; "A new employee gets the company software").
2. Business Support's security and access policies for workplace technology are published (`mgmt:catalog/policy/workplace-technology-within-security-and-access-policies`; "A new employee gets the company software"). Open: their content is not in the repository.
3. The software is in the standard bundle (Shared Operations 13; "The standard bundle is set up with no per-joiner approval"). Software outside the bundle is open.
4. The corporation holds the company software, and a licence for it where one is needed ("Company software that is not held is bought through Procurement"). The set-up waits for a missing licence (Shared Operations 13).

## Guarantees

1. Once the joiner setup has started, the new employee has the standard software bundle ("A new employee gets the company software").
2. The company software is set up within Business Support's security and access policies (same scenario).
3. The standard bundle is set up with no per-joiner approval; only payroll, finance or billing access needs an approval, and it is not given here: the owning function's role approves, and Business Support's Identity & access management checks and grants it as a separate step; the Workplace technology administrator carries the change out and never approves it (Shared Operations 13; third open register, A3 and The Board's R-16, 10 December 2026; "The standard bundle is set up with no per-joiner approval"). R-16 replaces mgmt-081 on who approves (the owning function's role, not Identity & access management); Identity & access management still checks and grants the change as a separate step (The Board, K-08, 10 December 2026).
4. A need for company software or a licence that the corporation does not hold is passed to Procurement, a corporate purchase is started and the set-up waits for it; nothing is bought in Workplace technology & support ("Company software that is not held is bought through Procurement"; Shared Operations 13).
5. It grants no access: access is granted, reviewed and revoked in Identity & access management ("Setting up software grants no access").
6. It changes no configuration and no data of the HR/payroll system, the finance system or the billing service ("Platform administration leaves a system's configuration and data alone").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A set-up is asked for a person for whom no joiner setup has started | `mgmt.not-ready.no-joiner-signal` (existing) | Nothing is set up | Waits for the joiner setup, which starts on Talent acquisition's signal |
| *Proposed.* Whether software outside the standard bundle is set up is needed and no rule states it | `mgmt.undecided.company-software-for-a-new-employee-not-defined` | Open | Stops and raises the open question (entry, open question 3) |
| *Proposed.* The security and access policies are not published | `mgmt.undecided.security-and-access-policies-not-defined` (existing) | Open | Stops and raises the open question |
| *Proposed.* Software outside the standard bundle is to be set up, and the candidate mode's approval has not been given | `mgmt.not-ready.software-setup-not-approved` | Nothing outside the bundle is set up | Brings the proposed set-up to the Workplace technology administrator. Open: whether software outside the bundle is set up at all |
| *Proposed.* The Workplace technology administrator does not accept a proposed set-up outside the standard bundle | `mgmt.declined.software-setup-not-accepted` | Nothing outside the bundle is set up | Changes the proposal and proposes again |
| The software needs a licence and none is available, or the software is not held | `mgmt.not-ready.no-licence-available` | That software is not set up; the need is passed to Procurement and the set-up waits for the purchase (guarantee 4) | Waits for Procurement; see the [licence tracking contract](renewal-and-licence-tracking.md) and the [purchasing contract](corporate-purchasing.md) |
| It is asked to grant, change or remove access | `mgmt.not-permitted.access-granted-in-identity-access-management` | No access is changed (guarantee 5) | Asks Identity & access management (Business Support Team) |
| It is asked to change the configuration or the data of the HR/payroll system, the finance system or the billing service | `mgmt.not-permitted.system-configuration-or-data-change` | Nothing is changed (guarantee 6) | Asks the subdomain that owns the system's configuration and data |
| *Proposed.* The hire does not go ahead after the set-up has started | `mgmt.withdrawn.selected-person-withdrew` (existing), passed on | Open: releasing the software and the licence is the leaver side, not covered by this draft | Open (entry, open question 9) |

## Rules enforced

- `mgmt:catalog/policy/workplace-technology-within-security-and-access-policies`: precondition 2, guarantee 2 and, for its point 3, guarantee 4.
- `mgmt:catalog/policy/corporate-buying-sits-in-procurement`: guarantee 4.
- The split of accounts and access (Management domain map, Decisions from review, 4 December 2026; no catalog rule): guarantee 5.
- The split of platform administration from configuration and data (Management domain map, Decisions from review; no catalog rule): guarantee 6.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Company software administration (`mgmt:capability/company-software-administration`) | requires | Joiner and leaver setup (`mgmt:capability/joiner-and-leaver-setup`) | Precondition 1 holds only because the joiner setup has started and created the accounts (its guarantee 1; stage 3 before stage 4). No source gives this capability a signal of its own |
| Company software administration | parallel_with | Renewal and licence tracking (`mgmt:capability/renewal-and-licence-tracking`) | Same stage, "Set-up of company software and licences"; the graph relates the tracking to Workplace technology & support for "use of the licences and reporting of the need". The set-up waits for a missing licence (Shared Operations 13); whether the edge should be `requires` is open |
| Company software administration | precedes | Workplace asset register (`mgmt:capability/workplace-asset-register`) | Order of the journey: software is set up at stage 4 and recorded in the register at stage 5. The register's contract covers the leaver side only, so no `requires` is reported |
| Workplace user support (`mgmt:capability/workplace-user-support`) | triggers | Company software administration | A support request that needs administrative access is passed on (graph: Workplace technology administrator contributes "resolution of requests that need administrative access"; *Resolving a workplace support request*, stage 2). Reported from the support contract |
| Legal hold handling (`bss:capability/legal-hold-handling`) | parallel_with | Company software administration | Business Support graph: both used at stage 4 of *Recovering technology from a leaver* (Management journey map); no source orders them |
| Access review (`bss:capability/access-review`) | parallel_with | Company software administration | Business Support graph (basis: Management journey map): both at stage 5; no source orders them |
| Records disposal (`bss:capability/records-disposal`) | parallel_with | Company software administration | Business Support graph (basis: Management journey map): both at stage 6; no source orders them |
| Billing provider management (`mgmt:capability/billing-provider-management`) | parallel_with | Company software administration | Management graph: both in stage 6 of *Contracting a vendor every product depends on* (Management journey map); no source says console access comes first |

## Links

- Capability entry: [`../capabilities/company-software-administration.md`](../capabilities/company-software-administration.md)
- Specification: [`../specifications/company-software-administration.feature`](../specifications/company-software-administration.feature)
- Rules: [`../policies/workplace-technology-within-security-and-access-policies.md`](../policies/workplace-technology-within-security-and-access-policies.md); [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md)
- Decisions: Management domain map, Decisions from review, "Who runs workplace technology and buys for the corporation?"; "Who runs the corporation's HR/payroll and finance systems?"; "Is the standard billing service part of the finance system?"; "Where does granting a new employee's access to company systems sit" (4 December 2026: split).
- Cross-domain contracts it relies on: none. Inside Shared Operations (Joiner and leaver setup, the asset register, Procurement) the subdomains may share a model. The three context-map rows from Workplace technology & support to Payroll & benefits, Accounting & financial reporting and Revenue collection & billing operations have no cross-domain contract; none was written here, because no source says a new employee's set-up uses them (open question 4).

## Open questions

1. Decided (Shared Operations 13): the standard bundle needs no per-joiner approval. Closed (9 December 2026, mgmt-081): the mode pair is deterministic with secondary ai-led-human-approved; approval stays only on changes to payroll, finance or billing access; the tool design has no approval block on the propose and record operations. Who approves those changes: the owning function's role, with Identity & access management checking and granting it as a separate step (The Board, R-16, third open register); mgmt-081 said Identity & access management approves; The Board confirmed R-16 on 10 December 2026 (K-08), and Identity & access management still checks and grants the change as a separate step. Settled.
2. Decided (The Board, P-25, third open register, 10 December 2026): the standard bundle is a short list by kind with no product names: an operating system with updates and disk encryption, an endpoint protection agent, a password manager with a second factor, email, calendar and documents, chat and video, a browser, and the self-service HR/payroll and expense tools. Still open: whether software outside it is set up for a new employee (entry, open question 3).
3. Decided (Shared Operations 13): set-up waits for a missing licence. What follows when none is available by the first day is open (entry, open question 4).
4. Whether a new employee is set up on the HR/payroll, finance or billing platforms in this journey; the cross-domain contracts for those three context-map rows are still to be written (entry, open question 5).
5. Whose work the set-up is, this capability's or the joiner setup's own (entry, open question 2). Shared Operations 13 says "joiner and leaver setup installs a standard software bundle"; whether that leaves the install itself here is not recorded.
6. Who is told that the software is set up, and what happens when the hire does not go ahead (entry, open questions 8 and 9).
