---
id: mgmt:catalog/capability/corporate-records-keeping
status: accepted
steward: mgmt:role/corporate-secretary
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/corporate-records-keeping]
sources:
  - ontologies/management/domain-models/domain-map.md (Strategy & Governance, Governance; Decisions from review on the corporation's own records, the C-level roles, the board member, outside auditor and registered agent roles, board membership changes, legal holds and the retention schedule)
  - ontologies/management/domain-models/context-map.md (Registered agent and Governance; Existing investor relations to Governance; Board of directors & advisors and Governance)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/role-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/contract/board-reporting
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 8)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 9)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-083)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-027)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-027)
---

# Corporate records keeping

Keeps the corporation's own records: the register of directors and officers, board minutes and resolutions, including those by which the board sets the C-level roles, and the registered agent and official mail.

It keeps what was decided and who holds office; it decides nothing. The board's decisions reach it through [Board reporting](board-reporting.md), and it is not the Management Team's own decision record ([Team decision recording](team-decision-recording.md)).

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Decided: "Who keeps the corporation's own records and the list of who may bind it ...?" "**Governance.**" (Management domain map, Decisions from review). The list of who may sign for or bind the company is a separate candidate capability in the same subdomain, Signing authority register (`mgmt:capability/signing-authority-register`).

## Roles

- Accountable: Corporate secretary (`mgmt:role/corporate-secretary`).
- Contributing: Board member (`mgmt:role/board-member`; "Board resolutions, including those setting the C-level roles, as the source of the minutes and resolutions kept"); Registered agent (`mgmt:role/registered-agent`; "Receipt and hand-over of service of process and official mail").
- The registered agent is a role that an outside firm may hold; it then still connects as an external party through an anti-corruption layer (Management domain map, Decisions from review, "Can someone outside Durion hold a role ...?").

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: "AI can draft minutes and update registers, but an officer must approve corporate records; filing and mail routing follow rules."

## Starts when

One of these (each from a candidate journey; none is a rule):

- The board has decided a matter and its decision is to be minuted and recorded as a resolution (`mgmt:journey/board-reporting-cycle`, stage 5; in `mgmt:journey/company-restructuring-or-transaction`, stage 4, the board's approval of the restructuring or transaction).
- A fact the registers hold has changed: the board's membership (`mgmt:journey/board-membership-change`, stage 4) or a C-level role (`mgmt:journey/c-level-role-change`, stage 2).
- The registered agent or official mail receives an item for the corporation (`mgmt:journey/official-mail-and-service-routing`, stage 1).

## Ends when

*Proposed shape:* the record entry is approved by the accountable role holder and is part of the corporate records; or, for an item of official mail, its receipt is recorded and it has been passed to the subdomain that must act. No source states when a corporate record is closed, disposed of or corrected.

## Exceptions

Settled by a recorded decision or a map:

- A board resolution that sets a C-level role is kept, and the register of officers follows it (domain map, "Who sets the C-level roles?" "The **board**"; graph description).
- A change to the board's membership is kept in the register of directors (domain map, "Where do changes to the board's membership ... sit?" "**Governance**, which keeps the register of directors").
- Official notices that create obligations or open an inquiry go to Compliance, and lawsuits and claims served on the corporation go to Disputes & claims (graph edges of this capability; no context-map row carries either, see Open questions).
- The retention schedule and legal holds reach the corporate records, and are carried out in Governance on the records held there ([retention policy](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md); graph edge).
- **Corporate records keeping is a hold-notice holder** (open register 2, mgmt2-027, confirming the condition of FINAL-SET bss-059): it is confirmed in Governance that this capability is on the Management Team's list of holders for the records it keeps (the register of directors and officers, board minutes and resolutions, the shareholder register and official mail), and the hold notice from Records management & retention reaches Governance on that list.
- **The record of a within-limit signing is not kept here** (open register 2, bss2-027): who signed, when, under which entry of the signing authority register and which limit is kept by Contract support in `bss:capability/delegated-contract-signing`, and the signed contract goes to the team. This capability holds the corporation's own records.
- Official mail is received and routed by rule, with no approval (Strategy & Governance 8).
- A matter about a person is recorded only as "a decision was made" (Strategy & Governance 8).
- The shareholder register is kept here, with the corporate records in Governance; the Corporate secretary role certifies votes (Strategy & Governance 8).
- Every company-level transaction is in the board's reserved set (Strategy & Governance 1), so its board resolution is kept here; a failed vote or signature is recorded as abandoned, with its reasons (Strategy & Governance 9).

Not settled; each is an open question:

- The board has not decided, or has not approved, the matter. Board reporting never brings such a matter back as approved (its contract, guarantee 4); what the corporate records keep about a matter the board declined is not stated.
- The accountable role holder declines a drafted entry. *Proposed:* it does not become part of the corporate records.
- An item of official mail of a kind no source names a destination for.

## Rules it depends on

- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): the holder carries the rule out, here Governance.
- Management domain map, Decisions from review (no catalog entry yet): Governance keeps the corporation's own records; the board sets the C-level roles; Governance keeps the register of directors; the registered agent is a role.
- Management context map, External parties: every external interface goes through an anti-corruption layer (the registered agent; the board).
- No external constraint is linked. What a Delaware corporation must keep as its records, and what Canada would add, has no source in the RAG (see Open questions and the run's notes, `evidence_needed`).

## Used by

- `mgmt:journey/company-restructuring-or-transaction`, stage 4, "Board approval".
- `mgmt:journey/board-reporting-cycle`, stage 5; `mgmt:journey/corporate-strategy-cycle`, stage 6; `mgmt:journey/capital-raise`, stages 4 and 8; `mgmt:journey/shareholder-vote`, stage 4; `mgmt:journey/board-membership-change`, stage 4; `mgmt:journey/c-level-role-change`, stage 2; `mgmt:journey/executive-decision-list-change`, stage 3; `mgmt:journey/signing-authority-change`, stage 2; `mgmt:journey/official-mail-and-service-routing`, stages 1 and 4; `mgmt:journey/outside-audit-cycle`, stage 3; `mgmt:journey/management-member-complaint`, stage 6; `mgmt:journey/emergency-communications`, stage 6; `mgmt:journey/regulatory-filing`, stage 2; `mgmt:journey/regulatory-inspection`, stage 1; `mgmt:journey/government-inquiry-response`, stage 1; `mgmt:journey/lawsuit-defence`, stage 1.
- Also, per the graphs, by five journeys of the Business Support Team and one of the Product Team.

## Specification

[`../specifications/corporate-records-keeping.feature`](../specifications/corporate-records-keeping.feature)

## Contract

[`../contracts/corporate-records-keeping.md`](../contracts/corporate-records-keeping.md) (draft)

## Open questions

1. What the corporate records must hold, in what form, and for how long: this depends on Delaware law (US, for the entity) and the corporate documents, neither of which is in the RAG. Where Canada would differ (for example if Durion registers to do business in a province) is not researched. No scenario rests on a legal rule.
2. Settled on 7 December 2026 (Strategy & Governance 1): company-level transactions are in the board's reserved set. Whether Delaware (US) law or the corporate documents also require a shareholder vote for a given transaction is evidence still to gather.
3. Settled on 7 December 2026 (Strategy & Governance 8) and closed on 9 December 2026 (open register item mgmt-083): official mail is received and routed by rule, with no approval. The capability keeps primary mode AI-led and human-approved and secondary mode deterministic; the tool design's operation that receives and routes official mail has no approval block and is the deterministic part, and officer approval stays on the operations that change the register of directors and officers, board minutes and resolutions, and the registered-agent record.
4. Settled on 7 December 2026 (Strategy & Governance 8): only "a decision was made".
5. Settled on 7 December 2026 (Strategy & Governance 8): the shareholder register is kept here. No capability of this run writes to it yet; how a share issue reaches it from `mgmt:journey/capital-raise` stage 8 is to be modelled.
6. No context-map row carries official notices to Compliance, lawsuits and claims to Disputes & claims, or the corporate records to Tax & statutory filings; the graph edges are the only source. The hold notice from Records management & retention reaches Governance on the Management Team's list of holders, as this capability is a holder (open register 2, mgmt2-027); the row is the cartographer's to confirm. No capability tracks the owner's acknowledgement of a routed item, and no anti-corruption layer is named for a registered agent held by an outside provider (gap in `mgmt:journey/official-mail-and-service-routing`, stage 4).
7. Who may read the corporate records, and what a prospective investor is shown in due diligence (`mgmt:journey/capital-raise`, stage 4), is not recorded.
8. Whether the record of who the registered agent is (its appointment and contact details, context map) is changed by a board resolution or otherwise.
9. The role of Corporate secretary is a candidate; whether an officer of the corporation must hold it is not recorded.
10. In `mgmt:journey/emergency-communications`, stage 6, the journey map gives the Brand and communications steward as the role for this capability, not the Corporate secretary; whether the record for a post-emergency review is a corporate record at all is not stated.
