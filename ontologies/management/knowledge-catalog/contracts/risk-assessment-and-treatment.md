---
id: mgmt:catalog/contract/risk-assessment-and-treatment
status: accepted
steward: mgmt:role/enterprise-risk-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/risk-assessment-and-treatment
graph_nodes: [mgmt:capability/risk-assessment-and-treatment]
sources:
  - mgmt:catalog/capability/risk-assessment-and-treatment
  - mgmt:catalog/specification/risk-assessment-and-treatment
  - mgmt:catalog/contract/capital-planning-to-enterprise-risk-financial-exposure
  - mgmt:catalog/contract/product-portfolio-management-to-enterprise-risk-product-and-delivery-risk
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 3)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 6)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-037)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance other 18)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-22, mgmt3-066)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-02, mgmt4-062)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-06, mgmt5-046)
---

# Risk assessment and treatment: capability contract

Promises the domain or team that owns a risk that the risk is assessed and ranked against the risk appetite, that a treatment is recorded only as agreed with it, and that nothing it owns is changed by Enterprise risk; and promises the corporation that an agreed treatment is followed up until done. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The risk | A risk in the enterprise risk register, in the enterprise risk taxonomy | Enterprise risk (`mgmt:capability/enterprise-risk-register`) | no; people risk in aggregate only | always |
| The risk appetite | What Governance has set (graph edge: "setting of the risk appetite the assessment is measured against"). Drafted in `mgmt:capability/risk-appetite-setting` and approved by the board; it arrives, with each revision, over the Management context-map row Governance to Enterprise risk, and Enterprise risk applies it and does not originate it (second open register, mgmt2-037). Its form: per category, six categories, each a plain sentence, a level (averse, cautious or open) and up to two measurable tolerances (third open register, P-22). The six categories (fourth open register, P-02, mgmt4-062; draft): delivery and product; financial (cash, capital, revenue concentration and fraud); technology and AI; security and privacy; legal and compliance; people and continuity (key-person risk in aggregate, well-being, the continuity plan). Each category's sentence, level and tolerance measures are set in draft (fifth open register, P-06, mgmt5-046; listed in `mgmt:catalog/capability/risk-appetite-reporting`); *Proposed:* the thresholds are not set and are for The Board to set after four quarterly team risk reports | Governance | no | to measure against the appetite |
| Control status | The state of the controls that bear on the risk | Compliance (context map, "Obligations; control status") | no | *Proposed:* Open: whether always |
| The owner's agreement to a treatment | That the owning domain or team agrees how the risk is to be treated | The owning domain or team: Product portfolio management, Capital planning, Security policy & risk (Business Support Team) and others (graph edges). *Proposed:* Open: how it arrives (entry, open question 5) | no | before a treatment is recorded as agreed |
| *Proposed.* Progress of the treatment | That the treatment is under way or done | The owning domain or team. Open: how it arrives | no | for follow-up |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The assessment and rank | How the risk stands against the appetite, and its rank among the risks | Enterprise risk (the register); risk appetite reporting | no |
| *Proposed.* The proposed treatment | How Enterprise risk proposes the risk be treated | The owning domain or team. Open: no context-map row carries it | no |
| The agreed treatment | The treatment as agreed with the owner | Enterprise risk (the register); the owning domain or team | no |
| An obligation a treatment creates | An obligation or control to be published | Compliance (context map, "Obligations; control status") | no |
| The risk's current state | Treated, transferred, accepted within appetite or closed (journey outcome) | Enterprise risk (the register) | no |
| Risk input to delegated limits | The assessment, against the appetite, of a candidate limit that has first been entered in the register (steward survey Risk & Compliance 6; domain map, Decisions from review, 7 December 2026). *Proposed:* Open: its form (entry, open question 1) | Governance. *Proposed:* Open: no context-map row | no |
| The conditions the risk position requires of hires | A condition of employment an agreed treatment calls for, with its source in the risk position | Talent acquisition, on the row "Enterprise risk to Talent acquisition" (`enterprise-risk-to-talent-acquisition-conditions-required`), from `record-agreed-treatment`; insurers' conditions go on the same event from Insurance programme management (second confirmation cycle, Q-031 and C-06, 10 December 2026) | no |

## Preconditions

1. The risk is in the enterprise risk register (`mgmt:capability/enterprise-risk-register`; scenario "A risk in the register is assessed and ranked against the risk appetite").
2. To measure against the appetite: Governance has set a risk appetite and it is known in Enterprise risk (same scenario). Not recorded today, so that part stops on `mgmt.undecided.risk-appetite-not-set`.
3. Before a treatment is recorded as agreed: the owning domain or team has agreed it (scenario "A treatment is agreed with the domain or team that owns the risk").

## Guarantees

1. A risk in the register is assessed, ranked among the risks and set against the risk appetite ("A risk in the register is assessed and ranked against the risk appetite").
2. A treatment is recorded as agreed only when the owning domain or team has agreed it; until then the risk shows no agreed treatment ("A treatment the owner has not agreed is not recorded as agreed").
3. What the owning domain or team owns is changed only by that domain or team: this capability changes no team's plan, no cash forecast, no security policy and no product ("A treatment is agreed with the domain or team that owns the risk"; the two cross-domain contracts into Enterprise risk, Permitted interactions).
4. An agreed treatment is followed up until it is done, and the register shows the risk's current state ("An agreed treatment is followed up until it is done").
5. An obligation or control a treatment creates is made known to Compliance ("An obligation a treatment creates passes to Compliance").
6. *Proposed.* Ranking a risk and agreeing a treatment are done by people; an AI agent may score and chase follow-up, and never records an agreement nobody gave (graph mode reason; candidate).
7. Nothing is assessed until it is entered in the register: a candidate limit or a revenue concentration is entered first and assessed before funding envelopes are set ("A risk not yet in the register is not assessed"; steward survey Risk & Compliance 6; domain map, Decisions from review, 7 December 2026).
8. When an agreed treatment is a condition of employment, the condition is passed to Talent acquisition from here, with its source in the risk position and naming no person, on the same event Insurance programme management uses for insurers' conditions; a condition without its source is not passed on (second confirmation cycle, Q-031, which replaces the earlier route through Insurance programme management; steward survey Risk & Compliance 3). No scenario yet.
9. A treatment the owner and Enterprise risk do not agree goes to Governance on the row Enterprise risk to Governance, which gives direction; the direction returns the matter to the owning team, which then agrees the treatment by consensus, and no treatment is imposed. A treatment that meets a legal obligation binds the owner and is not put to Governance, and a risk above the appetite is never accepted (guarantee 10); if the team still does not treat a risk above the appetite, it stays open and goes at once to Governance and the board (`mgmt:catalog/contract/risk-appetite-reporting`, guarantee 7) (steward survey Strategy & Governance other 18; confirmations of 10 December 2026, point 16; second confirmation cycle, Q-030 option A and C-11 item 4). No scenario yet.
10. Nobody accepts a residual risk above the appetite: Enterprise risk keeps treating it with the owning domain or team until it is within appetite, and if it cannot be, Governance drafts a change to the appetite for the board to approve; a risk within appetite is accepted by the domain or team that owns it (Management domain map, Decisions from review, "Who accepts a residual risk that stays above the risk appetite after treatment?", 7 December 2026; Strategy & Governance other 18). No scenario yet.

## Error behaviour

All codes are new in this run and are reported for `errors.md`, except where marked.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The risk to be assessed or treated is not in the register | `mgmt.not-found.risk-not-in-register` | Nothing is assessed | Has the risk reported into the register first |
| *Proposed.* The risk is to be set against the appetite and none is set | `mgmt.undecided.risk-appetite-not-set` (new in this agent's run for `mgmt:journey/cash-and-payment-run-cycle`) | Nothing is measured against an assumed appetite | Stops and raises the open question |
| *Proposed.* The scale or method for scoring and ranking is needed and not defined | `mgmt.undecided.risk-ranking-method-not-defined` | No rank is recorded on an assumed scale | Stops and raises the open question (entry, open question 4) |
| A treatment is to be recorded as agreed and the owner has not agreed it | `mgmt.not-ready.risk-treatment-not-agreed` | The risk shows no agreed treatment (guarantee 2) | Takes the treatment to the owning domain or team |
| The owner and Enterprise risk do not agree a treatment that does not meet a legal obligation | `mgmt.declined.risk-treatment-disagreement-to-governance` (new, confirmations of 10 December 2026, point 16) | Nothing is imposed (guarantee 3); the disagreement goes to Governance, which gives direction (guarantee 9) | Takes the matter to Governance; on its direction the matter returns to the team, whose agreed treatment is then recorded |
| A condition of employment from an agreed treatment is to be passed on without its source | `mgmt.not-ready.condition-source-missing` (existing) | Nothing is passed to Talent acquisition (guarantee 8) | States the source in the risk position and passes it again |
| A residual risk above the appetite is to be accepted for the corporation, by the owner or anyone else | `mgmt.not-permitted.risk-above-appetite-accepted` (new, confirmations of 10 December 2026, point 16) | Nothing is accepted; the risk stays open in the register and treatment continues (guarantee 10) | Keeps treating it with the owner; if it cannot be brought within appetite, it reaches Governance, which drafts a change to the appetite for the board |
| *Proposed.* It is not clear which domain or team owns the risk | `mgmt.undecided.risk-owner-not-identified` | No treatment is put to an assumed owner | Stops and raises the open question (entry, open question 6) |
| *Proposed.* Risk input to the drafting of delegated limits is asked for in a form not yet defined (the candidate limit is entered and assessed first, guarantee 7) | `mgmt.undecided.risk-input-to-delegated-limits` | Nothing is passed as risk input on an assumption | Stops and raises the open question (entry, open question 1) |
| An assessment or a treatment would name a person | `mgmt.not-permitted.individual-data-in-risk-reporting` (new in the same run as above) | Nothing about a person is recorded | Supplies the aggregate |

## Rules enforced

- Context map, section 2 ("All domains to Risk & Compliance"; no catalog entry): guarantee 3.
- Context map, section 1, Enterprise risk and Compliance ("Obligations; control status"; no catalog entry): guarantee 5.
- Context-map design rule on Product Teams (`CLAUDE.md`; no catalog entry): guarantees 2 and 3 for a Product Team's risk.
- `mgmt:catalog/policy/obligations-published-once-for-every-domain`: guarantee 5 hands the obligation to where it is published; this capability publishes none.
- Graph mode (AI-assisted; candidate): guarantee 6.

## Related capabilities

Edges to capabilities of `mgmt:journey/delegated-limit-setting`, the edge to conditions of employment of the third open register (mgmt3-027), and the edge to the risk register of steward survey Risk & Compliance 6.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Delegated limit setting (`mgmt:capability/delegated-limit-setting`) | requires | Risk assessment and treatment | Delegated limit setting rests on the assessment of a candidate limit entered in the register first (steward survey Risk & Compliance 6; graph edge). Replaces the earlier order-only `precedes` from this capability |
| Risk assessment and treatment | requires | Enterprise risk register (`mgmt:capability/enterprise-risk-register`) | A risk is entered in the register before it is assessed (steward survey Risk & Compliance 6) |
| Risk assessment and treatment | precedes | Conditions of employment publication (`mgmt:capability/conditions-of-employment-publication`) | Condition: only where an insurer or the risk position requires a condition of employment. The agreed treatment's condition is published before a hire is approved (third open register, mgmt3-027 and mgmt3-064 A). The `relates_to` edge stays. Edge for the steward |

No edge is reported to `mgmt:capability/capital-allocation` (same stage): no source says whether the two inputs are given together or in an order.

## Links

- Capability entry: [`../capabilities/risk-assessment-and-treatment.md`](../capabilities/risk-assessment-and-treatment.md)
- Specification: [`../specifications/risk-assessment-and-treatment.feature`](../specifications/risk-assessment-and-treatment.feature)
- Rules: [`../policies/obligations-published-once-for-every-domain.md`](../policies/obligations-published-once-for-every-domain.md)
- Decisions: Management domain map, Decisions from review, "Must a risk be in the register before it is assessed, and does risk insight go back to every reporter?" (7 December 2026); steward survey Risk & Compliance 3 and 6.
- Cross-domain contracts it relies on: none of its own. The risks it assesses arrive on [`capital-planning-to-enterprise-risk-financial-exposure`](capital-planning-to-enterprise-risk-financial-exposure.md) and [`product-portfolio-management-to-enterprise-risk-product-and-delivery-risk`](product-portfolio-management-to-enterprise-risk-product-and-delivery-risk.md), through the register; [`enterprise-risk-to-talent-acquisition-conditions-required`](enterprise-risk-to-talent-acquisition-conditions-required.md) carries the conditions the risk position requires (guarantee 8). No row carries a proposed treatment to an owner, or risk input to Governance.

## Open questions

1. *Decided in part (steward survey Risk & Compliance 6):* the input is the assessment of a candidate limit entered in the register first, made before funding envelopes are set. Its form, and whether a context-map row to Governance carries it, are open (entry, open question 1). The decision supports `requires` from delegated limit setting to this capability (steward-survey knock-on notes).
2. *Settled (Management domain map, Decisions from review, 7 December 2026; confirmations of 10 December 2026, point 16):* nobody accepts a residual risk above the appetite (guarantee 10); `mgmt.undecided.risk-position-above-appetite` is no longer raised here. The specification has no scenario for it yet.
3. *Settled (steward survey Strategy & Governance other 18; confirmations of 10 December 2026, point 16):* a disagreement on a treatment goes to Governance for direction, and a treatment meeting a legal obligation binds (guarantee 9); `mgmt.undecided.risk-treatment-disagreement` is no longer raised here. *Decided (second confirmation cycle, 10 December 2026):* the disagreement goes up on the row Enterprise risk to Governance as widened (C-11 item 4), and Governance's direction comes back to a Product Team on the row between the Product Teams and Governance, widened for a risk treatment the team and Enterprise risk did not agree, which returns the matter to the team (Q-030 option A).
4. The scoring and ranking method, and the risk appetite (entry, open question 4).
5. How an agreed treatment reaches the owner and progress comes back (entry, open question 5): risk insight goes back on the two-way team-report rows (fourth open register, mgmt4-041); no row carries an agreed treatment or its progress.
6. Whether the capability is confirmed, since the graph marks it a proposal (entry, open question 8).
