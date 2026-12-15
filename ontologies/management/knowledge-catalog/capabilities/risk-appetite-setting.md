---
id: mgmt:catalog/capability/risk-appetite-setting
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/risk-appetite-setting]
sources:
  - ontologies/management/domain-models/domain-map.md (Strategy & Governance, Governance; Risk & Compliance, Enterprise risk)
  - ontologies/management/domain-models/context-map.md (Enterprise risk to Governance, "Risk appetite reporting")
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 5)
  - mgmt:catalog/capability/risk-appetite-reporting
  - mgmt:catalog/capability/delegated-limit-setting
  - mgmt:catalog/capability/board-reporting
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-066)
  - ontologies/management/domain-models/reviews/open-register/CONFIRMATIONS.md (point 23)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-009)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-037)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-038)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-06, mgmt5-046)
---

# Risk appetite setting

Drafts the corporation's risk appetite from Enterprise risk's input, and drafts it again when a risk cannot be brought within the appetite, and submits it for the board's approval. (Proposed by open register item mgmt-066; a candidate, none agreed.)

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The risk appetite is in the board's reserved set (Strategy & Governance 1): it is drafted in Governance and the board approves it. [Risk appetite reporting](risk-appetite-reporting.md) stays in Enterprise risk and only reports the risk position against it.

The capability relates to Enterprise risk (`mgmt:subdomain/enterprise-risk`), which gives the input the appetite is drafted from and applies the approved appetite, and does not originate it (open register 2, mgmt2-009). Two context-map rows join the subdomains: Enterprise risk to Governance, "Risk appetite reporting" (row 42), which carries the input and a risk that cannot be brought within the appetite; and Governance to Enterprise risk, which carries the risk appetite set in Governance and approved by the board, and each revision; it is applied in Enterprise risk and not originated there (mgmt2-037).

## Roles

Accountable role confirmed by The Board on 9 December 2026 (point 23).

- Accountable: Governance rules steward (`mgmt:role/governance-rules-steward`).
- Contributing: Enterprise risk officer (`mgmt:role/enterprise-risk-officer`), as the source of the input on the risk position and on a risk that cannot be brought within the appetite; Board member (`mgmt:role/board-member`), who approves.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason (*Proposal*): the board approves the appetite; people decide, and AI models the effect of candidate values.

## Starts when

The risk appetite is first needed, is due for review, or Enterprise risk reports that a risk cannot be brought within the appetite (open register item mgmt-066; candidate).

## Ends when

The board has approved a risk appetite and it is recorded as the one in force (through [Board reporting](board-reporting.md)). A draft is never the appetite.

## Exceptions

Settled by a recorded decision:

- The risk appetite is in the board's reserved set; the board approves it (Strategy & Governance 1).
- The appetite is never taken as authored in Enterprise risk: Enterprise risk gives input and applies the approved appetite in its assessment, and does not originate it (open register item mgmt-071, condition).
- Delegated limit setting waits for the board-approved appetite (Strategy & Governance 5).

Not settled; each is an open question:

- What a risk appetite states: its form is set in draft (third open register, P-22, mgmt3-066): for each of six categories, one plain sentence, a level (averse, cautious or open) and up to two measurable tolerances. The six categories and, for each, its sentence, level and tolerance measures are set in draft (fifth open register, P-06, mgmt5-046; the wording is the agent's Proposal that The Board accepted; as in `risk-appetite-reporting`): (1) delivery and product: "We accept risk in trying new products, never in what we committed to customers"; level open; measure: committed releases late beyond a margin. (2) financial: "We protect runway and accept no fraud"; level cautious, fraud averse; measures: months of runway, share of revenue from the largest customer, fraud losses. (3) technology and AI: "We adopt new technology and AI agents where the risk is reported and reversible"; level cautious; measure: high-rated AI agent incidents per quarter. (4) security and privacy: "We accept the least risk practical"; level averse; measures: notifiable breaches, overdue critical findings. (5) legal and compliance: "We do not knowingly breach an obligation"; level averse; measures: overdue regulator or audit findings, open sanctions hits. (6) people and continuity: "We keep the company running if any one person is lost"; level cautious; measures: key roles without cover, untested continuity plan. Still open: the thresholds of the measures, for The Board to set after four quarterly team risk reports; and whether the financial category may keep three measures where P-22 allows up to two tolerances. *Needs evidence:* the level words (averse, cautious, open) are a common scale not sourced in the research library; the fifth evidence pass added no note on risk appetite (reviewed 11 December 2026).
- Who accepts a residual risk above the appetite for the corporation (gap, `mgmt:journey/risk-treatment`, stage 3).

## Rules it depends on

- Management domain map, Decisions from review (Strategy & Governance 1, 5): the board approves the risk appetite; limits wait for it.
- No external constraint is stated.

## Used by

- Per the graph: `mgmt:capability/delegated-limit-setting` and `mgmt:capability/risk-appetite-reporting` `require` it; it `relates_to` `mgmt:capability/board-reporting` and `mgmt:subdomain/enterprise-risk` (mgmt2-009).
- `mgmt:journey/delegated-limit-setting`, stage 2, "Risk and capital input" (mgmt2-038). It is not used in `mgmt:journey/enterprise-risk-reporting-cycle`: stage 4 there reads the approved appetite, received on the row from Governance to Enterprise risk (mgmt2-037). A risk that cannot be brought within the appetite reaches Governance on row 42 as Enterprise risk's report, and the revision is drafted at stage 2 of `delegated-limit-setting` or as a separate act of this capability, not inside stage 4.

## Specification

[`../specifications/risk-appetite-setting.feature`](../specifications/risk-appetite-setting.feature)

## Contract

[`../contracts/risk-appetite-setting.md`](../contracts/risk-appetite-setting.md) (draft)

## Open questions

1. *In part set (P-22):* the form of the appetite: for each of six categories, one plain sentence, a level (averse, cautious or open) and up to two measurable tolerances. *Set 11 December 2026 (fifth open register, P-06, mgmt5-046; draft):* the six categories, and each one's sentence, level and tolerance measures (Rules, above). Still open: the thresholds, for The Board to set after four quarterly team risk reports; whether the financial category may keep three measures; and how often the appetite is reviewed (policy content).
2. *Settled* (10 December 2026, open register 2, mgmt2-038): stage 2 of `mgmt:journey/delegated-limit-setting` uses this capability; `mgmt:journey/enterprise-risk-reporting-cycle` does not (its stage 4 reads the approved appetite).
3. Who accepts a residual risk above the appetite.
