---
id: mgmt:catalog/capability/corporate-bonus-rule-setting
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/corporate-bonus-rule-setting]
sources:
  - ontologies/management/domain-models/domain-map.md (Strategy & Governance, Governance; Payroll & benefits)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 3)
  - mgmt:catalog/capability/bonus-payout
  - mgmt:rag/research-note-bonus-pay-overtime-and-withholding
  - mgmt:rag/research-note-recovering-wages-and-bonuses-already-paid
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-050)
  - ontologies/management/domain-models/reviews/open-register/CONFIRMATIONS.md (point 25)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-056)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-025)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-26, P-47, P-58, P-59)
---

# Corporate bonus rule setting

Sets and maintains the corporate bonus rules against which a team's bonus is checked in Payroll & benefits when it is paid. (Proposed by open register item pt-050; a candidate, none agreed.)

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Finance 3 of the Product Team's survey decisions records that the corporate bonus rules are set in Governance; no capability existed. It is distinct from `mgmt:capability/profit-participation-rule-setting` (Accounting & financial reporting), which keeps the rules for each team's share. The profit rules the Management Team itself is paid under are a separate board-reserved matter (Strategy & Governance 1).

## Roles

Accountable role confirmed by The Board on 9 December 2026 (point 25): Governance rules steward, `mgmt:role/governance-rules-steward`.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason (*Proposal*): the rules decide what members earn, so people set them; AI models their effects.

## Starts when

Bonus rules are first needed or are due for review, or a team's bonus structure shows a rule no longer fits (stage 1 of `mgmt:journey/bonus-structure-and-payout` in Management and `pt:journey/bonus-structure-and-payout` in the Product Team).

## Ends when

The rules are decided and in force, and available to Payroll & benefits and to the teams.

## Exceptions

- The content of the rules is policy (pt-051). The Board set it as draft policy content on 10 December 2026 (open register 3, P-58, `pt-finance`'s recommended option): seven rules. Evidence, US federal only: rule 4 rests on `mgmt:rag/research-note-bonus-pay-overtime-and-withholding` (findings 8 to 11: a bonus is supplemental wages and is taxed), and rule 6 on `mgmt:rag/research-note-recovering-wages-and-bonuses-already-paid` (finding 1: recovering pay already paid may not take pay below the federal minimum wage or the overtime due). *Needs evidence:* rules 1 to 3, 5 and 7 have no source; rule 3 (leavers paid pro rata) is not addressed by the recovery note; state wage-deduction and final-pay law and Canadian provincial rules are not researched. (1) A bonus is paid only from the team's allocated bonus share. (2) The structure and the per-member split are decided by the team's consensus. (3) Current members and leavers are paid pro rata. (4) It is paid through Payroll with withholding. (5) The structure is published before the period. (6) No recovery except as decided. (7) Nothing is promised for a future period. With them: Payroll treats every corporate bonus as nondiscretionary and counts it in overtime rates for hourly staff, unless the plan is later shown to be a bona fide profit-sharing plan (P-59, Human Resources' part; US federal, `mgmt:rag/research-note-bonus-pay-overtime-and-withholding`, findings 2 and 5; whether a team's profit-share bonus is a bona fide profit-sharing plan was not read, per that note; Canadian provincial overtime law not researched); and a paid bonus is never recovered until state wage-deduction law and Canadian provincial rules are known, a difference only being recorded (P-47).
- **Who decides** (settled, open register 2, mgmt2-056, citing Strategy & Governance 1): the Management Team decides the corporate bonus rules by consensus, drafted in this capability; the board approves only where they are the profit rules the Management Team is paid under.
- **Teams read them at stage 1** (open register 2, pt2-025, Board answer 6): stage 1 of `pt:journey/bonus-structure-and-payout`, "Reading of the corporate bonus rules", uses this capability (with `bss:capability/role-and-pay-framework-alignment`), and the team designs its bonus structure within the corporate rules. Role and pay frameworks set roles and base pay only and hold no bonus rules.
- **How often they are reviewed** (The Board, P-26, 10 December 2026): once a year, with the operating budget and the pay-rate adjustment, and in between if the business model or the profit definitions change.

## Used by

- `pt:journey/bonus-structure-and-payout`, stage 1, "Reading of the corporate bonus rules" (open register 2, pt2-025: the use of `mgmt:capability/role-and-pay-frameworks` at that stage is dropped).
- `mgmt:capability/bonus-payout` `requires` it (Human Resources' capability; see the notes file).

## Specification

[`../specifications/corporate-bonus-rule-setting.feature`](../specifications/corporate-bonus-rule-setting.feature)

## Contract

[`../contracts/corporate-bonus-rule-setting.md`](../contracts/corporate-bonus-rule-setting.md) (draft)

## Open questions

1. *Draft content set* (The Board, P-58, with P-47 and P-59): see Exceptions. Evidence still needed (US state wage law; Canadian provincial rules).
2. *Settled* (open register 2, mgmt2-056; open register 3, P-26): Management Team consensus decides the rules; the board approves only the profit rules the Management Team is paid under; they are reviewed yearly.
3. *Settled* (9 December 2026, CONFIRMATIONS point 25): the accountable role is the Governance rules steward (a candidate role).
4. Whether `mgmt-finance-investor-relations` reads `profit-participation-rule-setting` as covering any of this; I keep them apart.
