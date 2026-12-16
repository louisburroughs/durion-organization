---
id: mgmt:catalog/contract/finance-system-configuration
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/finance-system-configuration
graph_nodes: [mgmt:capability/finance-system-configuration]
sources:
  - mgmt:catalog/capability/finance-system-configuration
  - mgmt:catalog/specification/finance-system-configuration
  - mgmt:catalog/contract/funding-envelope-accounting
  - mgmt:catalog/contract/capital-allocation
  - mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 3)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-040)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (Confirmation 5)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-028)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-06)
---

# Finance system configuration: capability contract

Promises Accounting & financial reporting, and through it the rest of Finance & Investor Relations, that the finance system can hold a funding envelope against each product and team concerned, in a tested, reversible change a role holder approved, made only after the capital allocation is approved and only where an envelope needs new accounts or forms, by someone who does not post entries, with the data already in the system intact, and that configuration never sets or alters an envelope. It covers that change (`mgmt:journey/portfolio-capital-allocation`, stage 6) and one more duty on the finance system's data: on the outside fraud investigation, the records Compliance names are preserved under the legal hold, from an instruction that says only which records (Confirmation 5; second confirmation cycle, Q-028 and C-06, 10 December 2026). The capability's other configuration and data changes are not covered.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The change needed | That funding envelopes are to be recorded in the books for named products and teams, and what the finance system cannot yet hold. Open: what is configured for an envelope (entry, open question 3) | Accounting & financial reporting (funding envelope accounting; same subdomain) | no | always |
| That the platform work a change needs is done | A fact about the platform: accounts, integrations or vendor contact | Workplace technology & support | no | when a change needs platform work. Open: how the need reaches it (entry, open question 5) |
| The approval or the decline of a prepared change | A role holder's decision on the change | Financial controller (`mgmt:role/financial-controller`) | no | *Proposed:* always, before a change takes effect |
| That the capital allocation is approved | The board's approval after the Management Team's consensus (Finance & Investor Relations 2 and 3) | Capital planning (capital allocation; same domain) | no | always |
| The test result of a prepared change | That the change was tested before use (Finance & Investor Relations 3). Open: how a test is run and recorded | Accounting & financial reporting (same subdomain) | no | always, before a change takes effect |
| What to preserve | Only which records in the finance system are to be preserved under the legal hold; never the hold notice, which Compliance holds, and never who is implicated (Confirmation 5) | Compliance (`mgmt:operation/controller-fraud-outside-investigation/issue-investigator-instruction`), on the row Compliance to Accounting & financial reporting (Q-028) | no | when Compliance has requested a legal hold on the outside fraud investigation |
| The judgement that Accounting is not implicated | Only "implicated" or "not implicated", as the Compliance officer recorded it in the hold request; never who | Compliance officer (`mgmt:role/compliance-officer`), in the hold request (The Board, R-01, fourth open register, 11 December 2026) | no | with every instruction on what to preserve |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The configuration the finance system holds | Which products and teams it can hold a funding envelope against | Accounting & financial reporting (held there, with the system's configuration and data) | no |
| That the change is in effect | A fact funding envelope accounting can rely on | Accounting & financial reporting (funding envelope accounting; same subdomain) | no |
| The records under a preservation instruction | Which records are kept from change and disposal while the hold lasts | Accounting & financial reporting (held there, with the system's data) | no |

No input or output is a fact about a person. The finance system's other data may include personal data; it is held in Accounting & financial reporting and is outside this contract.

## Preconditions

1. The change needed is stated: funding envelopes are to be recorded in the books for the products and teams concerned (`mgmt:journey/portfolio-capital-allocation`, stage 6; `mgmt:journey/finance-system-change`, stage 1, "Statement of the change"; specification, "An approved change lets the finance system hold funding envelopes").
2. The change is a change to the system's configuration or data, not to its platform (Management domain map, Decisions from review, "Who runs the corporation's HR/payroll and finance systems?"; specification, "Platform work is not done as configuration").
3. Where a change needs platform work, Workplace technology & support has done it (Management context map, Workplace technology & support to Accounting & financial reporting). Open: what a change does while it waits (entry, Exceptions).
4. The capital allocation has been approved, and an approved envelope needs accounts or a form the finance system does not yet hold (Finance & Investor Relations 3; specification, "No change is made for an allocation that is not approved"; "No change is made when the envelope fits the accounts and forms already held").
5. For a change to take effect: it has been tested (Finance & Investor Relations 3; specification, "An untested change does not take effect").
6. For preserving records: Compliance has said which records to preserve under a legal hold it has requested, and the hold request records the Compliance officer's judgement that Accounting is not implicated (Confirmation 5; mgmt2-034; Q-028; R-27; R-01; specification, "Only which records to preserve is taken in from Compliance", "Preservation is not taken in here where Accounting may be implicated").

## Guarantees

1. After an approved change the finance system can hold a funding envelope against each product and team the change was stated for ("An approved change lets the finance system hold funding envelopes").
2. *Proposed.* A prepared change does not take effect until a role holder has approved it; until then the finance system holds what it held before ("A prepared change does not take effect until a role holder approves it"; rests on the capability's candidate mode).
3. A configuration change never sets or alters a funding envelope; an envelope comes only from the decided capital allocation ("Configuration does not set or alter a funding envelope").
4. The data already in the finance system, the actuals in the books among it, is as it was after a change takes effect ("The data in the finance system is intact after a change"; `mgmt:journey/finance-system-change`, outcome).
5. Platform matters (accounts, integrations, vendor contact) are not changed here ("Platform work is not done as configuration").
6. No change is made for an allocation that is not approved, or where the accounts and forms already held fit the approved envelopes (Finance & Investor Relations 3).
7. Every change in effect can be reversed to the configuration held before it ("A change in effect can be reversed").
8. The role holder who prepares or makes a configuration change does not post entries ("Whoever configures does not post entries").
9. The records Compliance names are kept from change and disposal while the hold lasts; a disposal still checks the legal hold when it takes effect (Data Management & Security 14; Q-028; "Records Compliance names are preserved").
10. Only which records to preserve is taken in: the hold notice stays with Compliance, and nothing about who is implicated is received or recorded here (Confirmation 5; Q-028; "Only which records to preserve is taken in from Compliance").
11. Where the hold request does not record that Accounting is not implicated, nothing is taken in or preserved here: the Records manager places the hold and the records-to-preserve instruction goes to Records management & retention (Business Support), not Accounting & financial reporting (The Board, R-01 and C-06, fourth open register, 11 December 2026; "Preservation is not taken in here where Accounting may be implicated").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A change is to be prepared and the change needed is not stated | `mgmt.not-ready.finance-system-change-not-stated` | Nothing is prepared | States which products and teams need an envelope held, then starts again |
| *Proposed.* A change was to take effect, or is relied on, and no role holder has approved it | `mgmt.not-ready.finance-system-change-not-approved` | The finance system holds what it held before (guarantee 2) | Takes the change to approval |
| *Proposed.* The role holder declines a prepared change | `mgmt.declined.finance-system-change-not-accepted` | The change does not stand; the finance system holds what it held before | Changes the prepared change and proposes it again |
| A prepared change would set or alter a funding envelope | `mgmt.not-permitted.funding-envelope-set-by-configuration` | The change is not made; each envelope stays as the capital allocation set it (guarantee 3) | Takes the envelope to Capital planning; prepares the change again without it |
| What is asked for is platform work | `mgmt.not-permitted.finance-platform-work-not-configuration` | Nothing is changed here (guarantee 5) | Takes it to Workplace technology & support |
| *Proposed.* A change needs platform work that is not done | `mgmt.not-ready.finance-platform-work-not-done` | The change does not take effect. Open: how the need reaches Workplace technology & support | Waits for the platform work |
| *Proposed.* What is to be configured for an envelope is needed and what a funding envelope contains is not defined | `mgmt.undecided.funding-envelope-content-not-defined` (existing) | Nothing is assumed about an envelope's content | Stops and raises the open question (entry, open question 3) |
| A change is put forward for an allocation that is not approved | `mgmt.not-ready.capital-allocation-not-decided` | No change is made (guarantee 6) | Waits for the approved allocation |
| A change is to take effect and has not been tested | `mgmt.not-ready.finance-system-change-not-tested` | The change does not take effect | Tests it, then proposes it again |
| The role holder who configures is to post an entry | `mgmt.not-permitted.configurer-posting-entries` | The entry is not posted by that role holder (guarantee 8) | Another role holder posts it |
| The hold notice, or more than which records to preserve, is sent to or asked for here | `mgmt.not-permitted.fraud-hold-notice-outside-compliance` (existing; raised here too, Q-028) | Nothing beyond which records to preserve is taken in; Compliance keeps the hold notice (guarantee 10) | Compliance sends only which records to preserve |
| An instruction on what to preserve arrives and the hold request does not record the Compliance officer's judgement that Accounting is not implicated | `mgmt.not-permitted.preservation-where-accounting-may-be-implicated` (*new*, proposed in the fourth open register apply notes) | Nothing is taken in or preserved here (guarantee 11) | Compliance sends the instruction to Records management & retention, where the Records manager places the hold (C-06); or records the Compliance officer's judgement and sends it again |

## Rules enforced

- Management domain map, Decisions from review, "Who runs the corporation's HR/payroll and finance systems?" (no catalog entry): precondition 2 and guarantee 5.
- `mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending` and the capital allocation contract (guarantee 5 there): guarantee 3 here. No envelope exists for the corporation's own capital spending, so none is configured.
- *Proposed.* The capability's candidate mode (graph: "a role holder approves each because configuration determines what the books record"): guarantee 2. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of the journey *Allocating capital and funding envelopes across the product portfolio*.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Finance system configuration | parallel_with | Funding envelope accounting (`mgmt:capability/funding-envelope-accounting`) | Both are used in stage 6. Whether recording an envelope always needs a configuration change first is open (entry, open question 4), so no `requires` is claimed |
| Finance system configuration | requires | Capital allocation (`mgmt:capability/capital-allocation`) | Precondition 4: a change is made only after the allocation is approved (Finance & Investor Relations 3). Replaces the earlier `precedes`; now in the graph. Configuration takes no envelope and sets none (guarantee 3) |

## Links

- Capability entry: [`../capabilities/finance-system-configuration.md`](../capabilities/finance-system-configuration.md)
- Specification: [`../specifications/finance-system-configuration.feature`](../specifications/finance-system-configuration.feature)
- Rules: [`../policies/portfolio-capital-apart-from-corporate-own-spending.md`](../policies/portfolio-capital-apart-from-corporate-own-spending.md)
- Decisions: Management domain map, Decisions from review, "Who runs the corporation's HR/payroll and finance systems?" and "Is the standard billing service part of the finance system?"
- Cross-domain contracts it relies on: none written. The context-map row Workplace technology & support to Accounting & financial reporting ("Platform administration of the finance system (accounts, integrations, vendor contact)") has no contract yet; it belongs to Workplace technology & support, which owns what is exposed.

## Open questions

1. Testing, reversal and segregation are settled (Finance & Investor Relations 3); how a test is run and recorded is not yet defined. `mgmt.undecided.finance-system-change-testing` and `mgmt.undecided.configuration-and-posting-segregation` are no longer raised here.
2. Settled: the Financial controller approves a change (specification, "An approved change lets the finance system hold funding envelopes").
3. What is configured for an envelope (entry, open question 3). A change is needed only when an approved envelope needs new accounts or forms, not in every round (Finance & Investor Relations 3).
4. How a need for platform work reaches Workplace technology & support: the context-map row runs one way (entry, open question 5).
5. The change needed and the result pass inside Accounting & financial reporting, one subdomain; no cross-domain contract is needed for them.
6. Whether the same contract holds for the capability's other uses (a new team's accounts, an accounting policy, a profit participation rule, billing set-up, a system brought into use): not written here. The funding envelope accounting contract (open question 6) expects this contract to take over the question of a product and team's accounts in the books; it does not yet.
7. Preservation under a legal hold (Q-028, C-06): who carries out the preservation is answered (The Board, R-27, 10 December 2026): the Financial controller approves and carries it out, unless Accounting may be implicated; then the Records manager places the hold. Who judges that Accounting may be implicated: *answered* (The Board, R-01, fourth open register, 11 December 2026): the Compliance officer, recorded in the hold request; where it is not ruled out, the matter counts as implicated and the records-to-preserve instruction goes to Records management & retention, not here (C-06; guarantee 11). The Board confirmed R-27 as K-11 (10 December 2026): it stands together with Compliance's request for the hold (Risk & Compliance 10, mgmt2-034). The instruction travels on the row Compliance to Accounting & financial reporting with no cross-domain contract or event yet; that contract is Compliance's to write, as the exposing side. How long the records stay preserved follows the hold, which Compliance ends.
