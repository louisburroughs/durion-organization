---
id: mgmt:catalog/contract/corporate-records-keeping
status: accepted
steward: mgmt:role/corporate-secretary
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/corporate-records-keeping
graph_nodes: [mgmt:capability/corporate-records-keeping]
sources:
  - mgmt:catalog/capability/corporate-records-keeping
  - mgmt:catalog/specification/corporate-records-keeping
  - mgmt:catalog/contract/board-reporting
  - mgmt:catalog/contract/corporate-restructuring-and-transactions
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 8)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 9)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-083)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-027)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-027)
---

# Corporate records keeping: capability contract

Promises the board and the Management Team that the corporate records hold the board's decisions as the board gave them and the directors and officers as they stand, that nothing drafted counts as a corporate record until the accountable role holder has approved it, and that what is served on the corporation is recorded and passed to the subdomain that must act. It decides nothing and states no law: the RAG holds no source on what a corporation's records must contain. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The board's decisions, for the corporate record | What is to be minuted and recorded as resolutions, as the board gave it (board reporting contract, Outputs). For a matter about a person, only that a decision was made (Strategy & Governance 8) | Governance (Board reporting; same subdomain); Board member as the source | depends on the matter; held in Governance; none for a matter about a person | for a minute or a resolution |
| A change to the holders of shares, and a certified vote | Who holds shares after an issue or transfer; the outcome of a vote as certified by the Corporate secretary role (Strategy & Governance 8) | Governance; Shareholder vote administration. *Proposed:* Open: which capability carries a share issue here from `mgmt:journey/capital-raise` | yes (who holds shares); held in Governance | for the shareholder register |
| A change to the directors or officers | That the board's membership or a C-level role has changed, and the resolution it rests on | Governance (Board membership changes; same subdomain); the board, for the C-level roles | yes (who holds an office); held in Governance | for a register change |
| The decision on a restructuring or transaction, and its completion or abandonment | Which restructuring or transaction, as decided (corporate restructuring contract, Outputs) | Strategy (same domain) | no | in `mgmt:journey/company-restructuring-or-transaction` |
| An item of official mail | A lawsuit, an official notice or statutory mail served on or sent to the corporation (context map: "Official mail and legal notices served on the corporation") | Registered agent (a role; an external party through an anti-corruption layer where an outside firm holds it); official mail | may be; held in Governance until passed on | for a receipt |
| *Proposed.* The registered agent's appointment and contact details | Who the registered agent is (context map) | Registered agent | no for a firm; Open for a person | Open |
| *Proposed.* The approval of the record entry | That the accountable role holder has approved the drafted entry | Corporate secretary | no | always, before an entry becomes part of the corporate records |
| The retention rules and legal holds | How long a kind of record is kept and whether its disposal is suspended. *Proposed:* Open: no period is written, and no context-map row carries it | Records management & retention (Business Support Team) | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The corporate record | The minute, the resolution or the register as approved | Governance (held there); read by the board and by the subdomains that use it. *Proposed:* Open: who may read (entry, open question 7) | depends on the matter; yes for the register |
| A lawsuit or claim served on the corporation | The item and the fact of its receipt (graph: "destination of lawsuits and claims served on the corporation") | Disputes & claims, on the row "Served legal papers received through the registered agent, passed on the day received" (mgmt3-043) | may be |
| An official notice that creates an obligation or opens an inquiry | The item and the fact of its receipt (graph: "destination of official notices that create obligations or open an inquiry") | Compliance. *Proposed:* Open: no context-map row | may be |
| *Proposed.* The corporate records, for statutory filings | The records a filing uses (graph: "use of the corporate records in statutory filings") | Tax & statutory filings. Open: no context-map row | yes for the register |

## Preconditions

1. *Proposed.* For a minute or a resolution: the board has decided the matter and Board reporting has brought the decision back for the corporate record (board reporting contract, guarantees 3 and 4; "A decision of the board is kept as a minute and a resolution").
2. For a register change: the change has been decided by whoever holds the authority: the board for a C-level role (domain map, "Who sets the C-level roles?"); for the board's membership, Governance's Board membership changes, on the investors' nominations where they apply (context map, Existing investor relations to Governance).
3. *Proposed:* For an entry to become part of the corporate records: the Corporate secretary has approved the drafted entry (entry, How it is done; rests on the capability's candidate mode). It does not apply to the receipt and routing of official mail, which follow rules with no approval ("Official mail is routed by rule with no approval"; Strategy & Governance 8).
4. For a receipt: the registered agent or official mail has handed the item over (context map, Registered agent and Governance).

## Guarantees

1. *Proposed.* A decision of the board is kept as a minute and a resolution, stating the decision as the board gave it ("A decision of the board is kept as a minute and a resolution").
2. *Proposed.* Nothing drafted is part of the corporate records until the accountable role holder has approved it ("A drafted record is not a corporate record until a role holder has approved it"; rests on the capability's candidate mode).
3. Nothing is kept as a resolution of the board that the board has not given (board reporting contract, guarantee 4; no scenario).
4. A board resolution that sets a C-level role is kept, and the register of directors and officers shows the role as the board set it ("A board resolution that sets a C-level role is kept and the register of officers follows it").
5. A change to the board's membership is kept in the register of directors ("A change to the board's membership is kept in the register of directors").
6. An item received through the registered agent or official mail is recorded as received, and a lawsuit or claim is passed to Disputes & claims and an official notice that creates an obligation or opens an inquiry to Compliance ("Official mail received for the corporation is recorded and passed to where it must be acted on"; graph edges).
7. Corporate records keeping decides nothing: it does not take the board's decision, the decision on a restructuring or transaction, or the decision of the subdomain that must act on an item (graph description, "Keeps"; entry; no scenario).
8. Official mail is routed by rule, with no approval waited for ("Official mail is routed by rule with no approval"; Strategy & Governance 8).
9. A matter about a person is recorded only as "a decision was made"; nothing about the person or the grounds is kept ("A matter about a person is recorded only as a decision made"; Strategy & Governance 8).
10. The shareholder register is kept with the corporate records ("The shareholder register is kept with the corporate records"; Strategy & Governance 8).
11. A company-level transaction or product sale that fails at the vote or at signature is recorded as abandoned, with its reasons ("A failed transaction is recorded as abandoned with its reasons"; Strategy & Governance 9).
12. This capability is a hold-notice holder for the records it keeps (the register of directors and officers, board minutes and resolutions, the shareholder register and official mail): a legal hold notice from Records management & retention reaches Governance on the Management Team's list of holders, and Governance carries the hold out on those records ("A legal hold on the corporate records reaches Governance as a holder"; open register 2, mgmt2-027, confirming FINAL-SET bss-059). Retention periods and the disposal procedure stay open (open question 6).
13. The record of a within-limit contract signing is not a corporate record kept here: Contract support keeps it in `bss:capability/delegated-contract-signing` (open register 2, bss2-027).

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md). `mgmt.undecided.corporate-transaction-approval`, `mgmt.undecided.personal-matter-in-corporate-records` and `mgmt.undecided.shareholder-register-not-placed` are no longer used (Strategy & Governance 1 and 8).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A minute or resolution is to be kept and the board has not decided the matter | `mgmt.not-ready.board-decision-not-given` | Nothing is kept as a resolution (guarantee 3) | Waits for the board's decision |
| *Proposed.* An entry is to become part of the corporate records and the accountable role holder has not approved it | `mgmt.not-ready.corporate-record-entry-not-approved` | The draft is not part of the corporate records (guarantee 2) | Takes the entry to approval |
| *Proposed.* The accountable role holder declines a drafted entry | `mgmt.declined.corporate-record-entry-not-approved` | The draft does not stand and the corporate records are unchanged | Changes the draft and proposes it again |
| *Proposed.* A corporate record is asked for and none is held | `mgmt.not-found.corporate-record-not-found` | Nothing is returned as a corporate record | Checks whether the matter was decided and recorded |
| A register change is asked for and no decision by whoever holds the authority is recorded | `mgmt.not-ready.register-change-not-decided` | The register is unchanged | Takes the change to the board or to Board membership changes |
| *Proposed.* What a record must contain, or how long it is kept, is asked | `mgmt.undecided.corporate-record-content-not-defined` | Nothing is assumed; the record is kept | Stops and raises the open question (entry, open question 1) |
| *Proposed.* An item of official mail is of a kind no source names a destination for | `mgmt.undecided.official-mail-destination-not-defined` | The receipt is recorded; the item is passed nowhere by assumption | Stops and raises the open question (entry, Exceptions) |

## Rules enforced

- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: the input "The retention rules and legal holds"; no guarantee rests on it because no period is set.
- Management domain map, Decisions from review (no catalog entry yet): Governance keeps the corporation's own records (the whole contract); the board sets the C-level roles (precondition 2, guarantee 4); Governance keeps the register of directors (guarantee 5); the registered agent is a role (precondition 4).
- Management context map, External parties (no catalog rule): the registered agent connects through an anti-corruption layer (the input "An item of official mail").
- No external constraint is enforced: no law on corporate records is in the RAG.

## Related capabilities

Edges inside `mgmt:journey/company-restructuring-or-transaction`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Corporate records keeping | requires | Board reporting (`mgmt:capability/board-reporting`) | Precondition 1 holds only because Board reporting brought the board's decision back for the corporate record (its contract, Outputs and guarantee 3; both at stage 4) |
| Corporate restructuring and transactions (`mgmt:capability/corporate-restructuring-and-transactions`) | precedes | Corporate records keeping | Order only: the move is assessed and planned at stage 1 and its decision reaches the corporate records at stage 4 (its contract, Outputs). Not `requires`: the board decides (Strategy & Governance 1) and its decision reaches the records through Board reporting (row 1) |

No edge is reported to Shareholder vote administration (stage 5) or Above-limit contract signature (stage 7): whether a resolution must exist before either is not shown by the sources.

## Links

- Capability entry: [`../capabilities/corporate-records-keeping.md`](../capabilities/corporate-records-keeping.md)
- Specification: [`../specifications/corporate-records-keeping.feature`](../specifications/corporate-records-keeping.feature)
- Rules: [`../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Management domain map, Decisions from review: "Who keeps the corporation's own records and the list of who may bind it ...?"; "Who sets the C-level roles?"; "Are the board member, the outside auditor and the registered agent roles?"; "Can someone outside Durion hold a role ...?"; "Where do changes to the board's membership ... sit?"; "How far do legal holds and the retention schedule reach?"
- Cross-domain contracts it relies on: none, and none written. The registered agent and the board are external parties, not domains. The row "Existing investor relations to Governance, The investors' board nominations" is for Existing investor relations to write, as the owner of what is exposed. No context-map row carries the hand-overs to Compliance and Tax & statutory filings, or the retention rules from Records management & retention; served legal papers reach Disputes & claims on the row "Served legal papers received through the registered agent, passed on the day received" (mgmt3-043).

## Open questions

1. Guarantees 2 and 3 rest on the candidate mode and on the board reporting contract, not on a recorded rule about corporate records.
2. Settled on 7 December 2026 (Strategy & Governance 8) and closed on 9 December 2026 (open register item mgmt-083): official mail is routed by rule with no approval (guarantee 8). The tool design's routing operation has no approval block; approval stays on the operations that change the register of directors and officers, board minutes and resolutions, and the registered-agent record.
3. Three hand-overs cross a domain boundary with no context-map row (Outputs; Inputs, last row). Reported, not invented. The hand-over of a lawsuit or claim to Disputes & claims has its row (mgmt3-043).
4. Whether the link with the registered agent should have a contract of its own (the same question as board reporting contract, open question 2, for the board).
5. What is kept when the board declines a matter. An abandoned transaction is recorded with its reasons (guarantee 11); in which record (minutes or a separate register) is not recorded.
6. Retention, disposal and correction of a corporate record have no guarantee and no operation: no period or procedure is recorded. That a legal hold reaches these records, with Governance as a holder, is settled (guarantee 12; open register 2, mgmt2-027); what carrying out a hold involves here is not recorded.
