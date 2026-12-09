---
id: mgmt:catalog/capability/risk-appetite-setting
status: draft
steward: TBD
version: 0.1.0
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
---

# Risk appetite setting

Drafts the corporation's risk appetite from Enterprise risk's input, and drafts it again when a risk cannot be brought within the appetite, and submits it for the board's approval. (Proposed by open register item mgmt-066; a candidate, none agreed.)

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The risk appetite is in the board's reserved set (Strategy & Governance 1): Governance drafts it and the board approves it. [Risk appetite reporting](risk-appetite-reporting.md) stays in Enterprise risk and only reports the risk position against it.

## Roles

Accountable role confirmed by The Board on 9 December 2026 (point 23).

- Accountable: Governance rules steward (`mgmt:role/governance-rules-steward`).
- Contributing: Enterprise risk officer (`mgmt:role/enterprise-risk-officer`), as the source of the input on the risk position and on a risk that cannot be brought within the appetite; Board member (`mgmt:role/board-member`), who approves.

## How it is done

Candidate. Mode: AI-assisted. Provider: in-house. Reason (*Proposal*): the board approves the appetite; people decide, and AI models the effect of candidate values.

## Starts when

The risk appetite is first needed, is due for review, or Enterprise risk reports that a risk cannot be brought within the appetite (open register item mgmt-066; candidate).

## Ends when

The board has approved a risk appetite and it is recorded as the one in force (through [Board reporting](board-reporting.md)). A draft is never the appetite.

## Exceptions

Settled by a recorded decision:

- The risk appetite is in the board's reserved set; the board approves it (Strategy & Governance 1).
- Governance never takes the appetite from Enterprise risk as authored there: Enterprise risk gives input and applies the approved appetite in its assessment, and does not originate it (open register item mgmt-071, condition).
- Delegated limit setting waits for the board-approved appetite (Strategy & Governance 5).

Not settled; each is an open question:

- What a risk appetite states and in what form (policy content, not set here).
- Who accepts a residual risk above the appetite for the corporation (gap, `mgmt:journey/risk-treatment`, stage 3).

## Rules it depends on

- Management domain map, Decisions from review (Strategy & Governance 1, 5): the board approves the risk appetite; limits wait for it.
- No external constraint is stated.

## Used by

- Per the graph: `mgmt:capability/delegated-limit-setting` and `mgmt:capability/risk-appetite-reporting` `require` it; it `relates_to` `mgmt:capability/board-reporting`.
- Journey stages: not placed. `mgmt:journey/delegated-limit-setting` stage 2 and `mgmt:journey/enterprise-risk-reporting-cycle` stage 4 ("no capability names the setting of risk appetite") are the candidates (see the notes file).

## Specification

[`../specifications/risk-appetite-setting.feature`](../specifications/risk-appetite-setting.feature)

## Contract

[`../contracts/risk-appetite-setting.md`](../contracts/risk-appetite-setting.md) (draft)

## Open questions

1. What the risk appetite states, in what form and how often it is reviewed (policy content).
2. Which stage of `mgmt:journey/delegated-limit-setting` and `mgmt:journey/enterprise-risk-reporting-cycle` uses this capability: the answer names the edges only.
3. Who accepts a residual risk above the appetite.
