---
id: mgmt:catalog/policy/bonus-and-the-regular-rate-of-pay
status: accepted
steward: mgmt:role/payroll-and-benefits-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/bonus-payout]
rule_kind: external-constraint
sources:
  - mgmt:rag/research-note-bonus-pay-overtime-and-withholding
  - mgmt:rag/law-29-207
  - mgmt:rag/law-29-778-211
  - mgmt:rag/dol-fact-sheets-56c-bonuses
  - mgmt:rag/law-29-778-209
  - mgmt:rag/law-29-541-602
---

# A bonus and the regular rate of pay for overtime (US federal)

Under the US Fair Labor Standards Act a bonus can change what is owed for overtime hours already worked, because overtime is a multiple of the "regular rate" and the regular rate includes most bonuses. This entry states only what the research note `mgmt:rag/research-note-bonus-pay-overtime-and-withholding` records (findings 1 to 7). The note paraphrases its sources as read through a fetch summary: check the wording against the source before anything is built on a point. **State law is not covered.** No multiple, number of hours or percentage is given here: the note holds them.

**Whether and to whom the rule applies at Durion is not known.** Which Durion roles are overtime-exempt is not recorded, and whether a team's bonus from its profit participation falls under one of the exclusions in point 2 was not read.

## US federal

1. **Overtime rests on the regular rate.** Overtime pay is at least the multiple of the regular rate the statute sets, for hours over the weekly number it sets (finding 1).
2. **What the regular rate includes.** All remuneration for employment except the exclusions the statute lists. The exclusions include gifts not measured by hours, production or efficiency; discretionary bonuses; payments under a bona fide profit-sharing plan that meets the regulations; and irrevocable employer contributions to benefit plans (finding 2).
3. **When a bonus is discretionary.** Only if the employer keeps discretion over both the fact and the amount of the payment until near the end of the period, with no prior promise or agreement that leads employees to expect it (finding 3). What the bonus is called does not decide the question (finding 4).
4. **Bonuses that are included.** A bonus announced in advance, promised at hiring, or meant to encourage production, quality, attendance or retention is included in the regular rate (finding 5).
5. **A bonus that covers more than one workweek.** It is apportioned back over the weeks in which it was earned, and the additional overtime pay is owed for the overtime hours in those weeks. Until the amount is known, overtime may be paid without it (finding 6).
6. **Exempt employees.** Nondiscretionary bonuses paid at least annually may count toward the required salary level, up to the share the regulation sets (finding 7).

## How Durion applies it (draft)

Payroll treats every corporate bonus as nondiscretionary pay and includes it in the overtime rate of hourly employees who are entitled to overtime, unless the plan is later shown to be a bona fide profit-sharing plan (third open register, P-59, pt3-063, The Board, 10 December 2026; recommended by `mgmt-human-resources`). This is Durion's choice, not part of the law; the evidence for the other option (keeping the plan outside the regular rate) is not gathered. It is carried by the [bonus payout contract](../contracts/bonus-payout.md), guarantee 10.

## Canada, where it differs

The note records no federal rule: overtime law for employers that are not federally regulated is provincial and was not researched (finding 14).

## Classification

`external-constraint`: law that binds Durion as an employer of any employee who is entitled to overtime, whatever a team or the Management Team decides about the bonus.

## Open questions

- Which Durion roles are overtime-exempt is not recorded (note, Gaps); the current exempt salary level was not checked. Points 1 to 5 bear only on employees entitled to overtime.
- Whether a Product Team's bonus from its profit participation meets the conditions of a "bona fide profit-sharing plan" (29 CFR Part 549) was not read. The note calls this a legal question for `bss-legal` and `mgmt-human-resources`; nothing here answers it. A bonus structure a team agrees in advance (`pt:journey/bonus-structure-and-payout`, stages 2 and 3) bears on points 3 and 4. Needs agreement from `bss-legal` and `pt-finance`.
- Where the additional overtime pay of point 5 would be worked out is not decided: the bonus payout contract pays "as allocated" and no entry covers the pay run or the recording of time worked for this purpose.
- State overtime law and Canadian provincial law are not covered; the US states where people work are not listed.
- The bonus payout entry and contract still say that no law on a bonus is in the RAG; they have not been brought into line with this entry. The contract now carries Durion's choice (guarantee 10; P-59) and its specification has a scenario for it.
