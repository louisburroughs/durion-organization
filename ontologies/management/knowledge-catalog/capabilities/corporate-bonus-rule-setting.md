---
id: mgmt:catalog/capability/corporate-bonus-rule-setting
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/corporate-bonus-rule-setting]
sources:
  - ontologies/management/domain-models/domain-map.md (Strategy & Governance, Governance; Payroll & benefits)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 3)
  - mgmt:catalog/capability/bonus-payout
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-050)
  - ontologies/management/domain-models/reviews/open-register/CONFIRMATIONS.md (point 25)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-056)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-025)
---

# Corporate bonus rule setting

Sets and maintains the corporate bonus rules that Payroll & benefits checks when a team's bonus is paid. (Proposed by open register item pt-050; a candidate, none agreed.)

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Finance 3 of the Product Team's survey decisions records that Governance sets the corporate bonus rules; no capability existed. It is distinct from `mgmt:capability/profit-participation-rule-setting` (Accounting & financial reporting), which keeps the rules for each team's share. The profit rules the Management Team itself is paid under are a separate board-reserved matter (Strategy & Governance 1).

## Roles

Accountable role confirmed by The Board on 9 December 2026 (point 25): Governance rules steward, `mgmt:role/governance-rules-steward`.

## How it is done

Candidate. Mode: AI-assisted. Provider: in-house. Reason (*Proposal*): the rules decide what members earn, so people set them; AI models their effects.

## Starts when

Bonus rules are first needed or are due for review, or a team's bonus structure shows a rule no longer fits (stage 1 of `mgmt:journey/bonus-structure-and-payout` in Management and `pt:journey/bonus-structure-and-payout` in the Product Team).

## Ends when

The rules are decided and in force, and available to Payroll & benefits and to the teams.

## Exceptions

- The content of the rules is policy, not set here (pt-051): eligibility as a current employee and team member and the bonus portion of a team's allocation are named as the kind of content only.
- **Who decides** (settled, open register 2, mgmt2-056, citing Strategy & Governance 1): the Management Team decides the corporate bonus rules by consensus, drafted in this capability; the board approves only where they are the profit rules the Management Team is paid under.
- **Teams read them at stage 1** (open register 2, pt2-025, Board answer 6): stage 1 of `pt:journey/bonus-structure-and-payout`, "Reading of the corporate bonus rules", uses this capability (with `bss:capability/role-and-pay-framework-alignment`), and the team designs its bonus structure within the corporate rules. Role and pay frameworks set roles and base pay only and hold no bonus rules.
- Not settled: how often the rules are reviewed (mgmt2-057, policy content).

## Used by

- `pt:journey/bonus-structure-and-payout`, stage 1, "Reading of the corporate bonus rules" (open register 2, pt2-025: the use of `mgmt:capability/role-and-pay-frameworks` at that stage is dropped).
- `mgmt:capability/bonus-payout` `requires` it (Human Resources' capability; see the notes file).

## Specification

[`../specifications/corporate-bonus-rule-setting.feature`](../specifications/corporate-bonus-rule-setting.feature)

## Contract

[`../contracts/corporate-bonus-rule-setting.md`](../contracts/corporate-bonus-rule-setting.md) (draft)

## Open questions

1. The content of the rules (pt-051, policy content).
2. *Settled in part* (10 December 2026, open register 2, mgmt2-056): Management Team consensus decides the rules; the board approves only the profit rules the Management Team is paid under. How often they are reviewed stays open (mgmt2-057, policy content).
3. *Settled* (9 December 2026, CONFIRMATIONS point 25): the accountable role is the Governance rules steward (a candidate role).
4. Whether `mgmt-finance-investor-relations` reads `profit-participation-rule-setting` as covering any of this; I keep them apart.
