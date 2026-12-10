# Apply 2, step 1: mgmt-strategy-governance

Domain: Strategy & Governance (Strategy, Governance, Product portfolio management, Brand & corporate communications). Sources: `BOARD-ANSWERS.md`, `ROUND-3-OUTCOME.md`, `ROUND-2-OUTCOME.md`, `CHOICES.md`. Nothing committed; no check was run (no shell in this pass).

**Asked by mgmt-team-management (Q-050):** I **agree** to the new row "Governance | Responsibilities & TMLUs | The TMLU procedures in force and their changes", and wrote its contract (below).

**defence-direction:** `mgmt:capability/defence-direction` sits in Disputes & claims (Risk & Compliance), not in my domain. Its consumer is for `mgmt-risk-compliance` to name; I name none.

## Changed

All paths under `ontologies/management/`.

TMLU procedures (C-01, Q-033, Q-036, Q-038, Q-050, Q-051 B):
- `knowledge-catalog/contracts/tmlu-procedure-stewardship.md`: "TMLU procedures in force" output now to TMLU facilitation, Business Support's Responsibilities & TMLUs (row 339) and Management's Responsibilities & TMLUs (Q-050); new guarantee 11 (no routine request: Governance follows up only when an original does not arrive, after the member is told, with no grounds stated; C-01/Q-036) and 12 (the team keeps a marked copy, Governance holds the original only; Q-033); three `tmlu-record-keeping precedes tmlu-procedure-stewardship` edges (Q-038); open question 2 rewritten.
- NEW `knowledge-catalog/contracts/governance-to-responsibilities-tmlus-tmlu-procedures.md` (Governance to Management Responsibilities & TMLUs; consumer `mgmt:operation/member-tmlu-agreement/propose-tmlu-draft`).
- NEW `knowledge-catalog/contracts/governance-to-bss-responsibilities-tmlus-tmlu-procedures.md` (Governance to BSS Responsibilities & TMLUs on row 339; consumer `bss:operation/tmlu-negotiation/record-negotiation-opened`).
- `tools/operations/tmlu-procedure-stewardship.yaml`: outputs to both Responsibilities & TMLUs; the event `mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force` listed once per consumer with its own contract (Q-051 B); hand-over-original guarantees [5, 6, 11, 12]; open questions.
- `knowledge-catalog/specifications/tmlu-procedure-stewardship.feature`: three scenarios; `knowledge-catalog/capabilities/tmlu-procedure-stewardship.md`: settled bullets.

Escalation and the board (C-02, Q-030, Q-086, Q-087, Q-018, Q-019, C-06):
- `knowledge-catalog/contracts/escalated-deadlock-resolution.md`: input "The board's answer on a matter a team could not agree"; output in two kinds (Management outcome; the board's answer, binding, C-02); guarantee 9 widened (Q-030 A); guarantee 13 rewritten (the team sends to Governance, which puts it to the board through the board pack; Q-087); new guarantee 15; related row "Board reporting precedes Escalated deadlock resolution".
- `tools/operations/escalated-deadlock-resolution.yaml`, `.feature`, capability entry: to match.
- `knowledge-catalog/contracts/board-reporting.md`: input "A team's unresolved matter"; outputs "The board's answer on a team's unresolved matter" and "The board's appointment of a successor CEO or CTO" (to Talent acquisition); guarantees 11 extended, 12 and 13 new; related rows to new-hire-intake (Q-018) and escalated-deadlock-resolution.
- `tools/operations/board-reporting.yaml`: emits `mgmt:event/board-reporting/successor-appointed`; consumes `pt:event/deadlock-escalation/unresolved-matter-handed-over` on propose-board-pack; `.feature` three scenarios; capability entry bullets.
- NEW `knowledge-catalog/contracts/governance-to-talent-acquisition-board-appointees.md` (row 168, Q-018).

Product portfolio management:
- `product-succession-and-retirement` (contract, tool design, spec): confirmation that a retirement is complete, to Product succession & continuity (new guarantee 10; Legal 12, Q-139, W-20).
- `ip-ownership-and-assignment-approval` (contract, tool design, spec, entry): decision returned to Intellectual property support (guarantee 10, Legal 16, Q-107); new operations `approve-ip-registration` and `decline-ip-registration`; consumes `bss:event/ip-registration-preparation/prepared-ip-registration-for-approval`; emits draft events `mgmt:event/ip-ownership-and-assignment-approval/ip-assignment-decided` and `.../ip-registration-decided`.
- `venture-establishment` and `product-team-rebuilding` (contracts, tool designs): "Members available for transfer" from `tech:capability/transfer-candidate-availability` (Q-126, C-29).
- `above-limit-price-decision` (contract, tool design, entry): credit or refund requests from Customer success & accounts (Q-093).

Brand & corporate communications (C-24, Q-141):
- `tools/operations/corporate-communications.yaml`: emergency event and output removed (`events: []`); contract and spec reworded.
- `knowledge-catalog/contracts/brand-corporate-communications-to-customer-support-emergency-messages.md`: graph_nodes now `mgmt:capability/emergency-communications-coordination`; one emitter, one deliverer.
- `emergency-communications-coordination` contract, entry and tool-design open questions marked settled. (That capability is in my domain under Brand & corporate communications.)

Retirements (C-07): `disclosure-policy.md` and `new-venture-authorization.md` contracts note the retired codes.

Consumers named (on request): `governance-to-existing-investor-relations-disclosure-policy.md`, `strategy-to-capital-planning-strategic-priorities.md`, `product-portfolio-management-to-capital-planning-investment-cases.md`, `governance-to-capital-planning-signing-authority-and-the-bank-mandate.md`, `product-portfolio-management-to-talent-acquisition-team-capacity-needs.md`, `governance-to-service-catalog-service-levels-delegated-limits.md`.

New capability (C-15): `above-limit-purchase-decision`, shaped like `above-limit-price-decision`:
- `knowledge-catalog/capabilities/above-limit-purchase-decision.md`
- `knowledge-catalog/specifications/above-limit-purchase-decision.feature` (5 scenarios)
- `knowledge-catalog/contracts/above-limit-purchase-decision.md` (5 guarantees, 3 new codes)
- `tools/operations/above-limit-purchase-decision.yaml` (3 operations; approver stated in words, as no role is named; callers CEO and corporate secretary are candidates only)

## Graph changes needed

1. New node `mgmt:capability/above-limit-purchase-decision`: type `Capability`, label "Above-limit purchase decision", `part_of` `mgmt:subdomain/governance`, `props.status: candidate`, `props.mode: ai-led-human-approved`, `props.provider: in-house`; no `owned_by` (role open, OQ13); `relates_to` `mgmt:capability/delegated-limit-setting`, `mgmt:capability/above-limit-contract-signature`, `mgmt:capability/team-purchase-payment`; `documented_by` its specification and contract Document nodes; no journey stage (none named by a source).
2. `mgmt:capability/board-reporting` `precedes` `mgmt:capability/new-hire-intake` (condition: board appointee only; Q-018).
3. `mgmt:capability/board-reporting` `precedes` `mgmt:capability/escalated-deadlock-resolution` (condition: the board's answer on a team's unresolved matter; C-02, Q-087). My Proposal of the edge type.
4. `pt:`, `bss:`, `tech:capability/tmlu-record-keeping` `precedes` `mgmt:capability/tmlu-procedure-stewardship` (Q-038, with its props).
5. `pt:capability/service-credit-and-refund-decisions` `precedes` `mgmt:capability/above-limit-price-decision` (pt-customer-experience's edge, Q-093).
6. Optional, not adopted: `pt:capability/product-purchasing` `precedes` `mgmt:capability/above-limit-purchase-decision` (pt-finance's Proposal; I can live with it).
7. Document nodes for the four new cross-domain contracts and the new capability's contract and specification.
8. C-11: the termination decision's `governed_by` edge, as listed by its owner; no change from me.

## Error codes needed

Retire (C-07): `mgmt.undecided.conflict-of-interest-in-escalated-resolution`, `mgmt.undecided.venture-decision-authority`, `mgmt.undecided.disclosure-policy-decision-authority`, `mgmt.undecided.exception-risk-link-not-agreed`. No contract of mine now cites `mgmt.undecided.emergency-message-adaptation` (C-24); retire it if no other domain does.

Add (Management `errors.md`):
- `mgmt.not-ready.ip-registration-not-prepared`
- `mgmt.declined.ip-registration-not-approved`
- `mgmt.declined.purchase-within-team-limit`
- `mgmt.declined.above-limit-purchase-not-approved`
- `mgmt.not-ready.above-limit-purchase-not-approved`

Widen: none from me.

## Context-map links implied

Both teams' maps where the link crosses teams:
- Governance to Responsibilities & TMLUs (Management): "The TMLU procedures in force and their changes" (Q-050; agreed).
- Row 339 mirror in the Business Support map (Governance to BSS Responsibilities & TMLUs).
- W-10: rows to the three teams' Consensus decisions & escalation made two-way (the board's answer back).
- Row 293 widened (Q-030 A); Product Team mirror line 258.
- Q-024 / W-05: row 293 already carries above-limit purchases; no new row, a note naming the new capability.
- Q-088: row 167 two-way.
- Q-093: Customer success & accounts to and from Governance (credit or refund above the limit).
- W-20: Product succession & continuity to and from Product portfolio management.
- Q-126: Transfer candidate availability (Technical) to Product portfolio management.
- Row 168: Governance to Talent acquisition (board appointees).
- Withdraw my earlier widening of row 331 and its mirrors (Q-036).
- Q-047 row 82 (Governance corporate records to Disputes & claims, served papers): I can live with it.

## Other domains' files

- `bss-team-management`: consumes the TMLU-procedures event on `record-negotiation-opened` under `governance-to-bss-responsibilities-tmlus-tmlu-procedures`.
- `mgmt-team-management`: consumes it on `propose-tmlu-draft` under `governance-to-responsibilities-tmlus-tmlu-procedures`.
- `mgmt-human-resources`: consumes `mgmt:event/board-reporting/successor-appointed` on new-hire intake under `governance-to-talent-acquisition-board-appointees`.
- `bss-legal`: consumes `ip-assignment-decided` and `ip-registration-decided`.
- `pt-management`, `bss-team-management`, `tech-team-management`: the operation that receives the board's answer in each Consensus decisions & escalation.
- `mgmt-finance-investor-relations`: optional edge or note from `team-purchase-payment` naming `above-limit-purchase-decision` as the source of the recorded decision.
- `pt-finance`: its purchasing tool design may name `above-limit-purchase-decision` as the receiver of above-limit requests.

## Open points

1. defence-direction is not mine (`mgmt-risk-compliance`).
2. Accountable role for above-limit purchases: none named (Management domain map, open question 13). Callers in the tool design are candidates only.
3. Value of the outside-buying limit (policy content); whether purchase exceptions are evidence for reviewing the limit (mgmt2-058 covers prices only).
4. Event format for one event and many consumers (Q-054); draft event ids named by me await it.
5. Guarantee 12 of tmlu-procedure-stewardship (a copy is never taken as the original) has no error code; none proposed.
6. Until the steward adds the node and the codes, `validate_catalog.py` and `validate_tools.py` will fail on the new capability and codes; `generate_tools.py` must be run for the new operations (ip registration, above-limit purchase); `generate_catalog_index.py` for the new entries.
7. No checks were run in this pass.
