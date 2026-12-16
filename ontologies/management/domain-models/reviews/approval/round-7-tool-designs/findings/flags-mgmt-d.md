# Round 7 findings: flags-mgmt-d

Tool designs reviewed: 51. Operations: 237 rows of the list (236 operations and 1 event row), personal-data and AI-agent flags only. Kind 5 findings: 0. Kind 6 findings: 3. Other findings: 0.

How the rows were judged: each row from the list; the accepted contract's personal-data cells were opened for 27 contracts where a mark looked wrong (a fact marked in one operation and not in another, a vendor, payee, partner or investor fact, a device or incident fact, an "in aggregate" fact). Every mark checked equals its contract cell, or the cell is *Proposed* or open ("flagged yes until decided", "Open: a payee may be a person", "depends on the decision"), where no decision covers the case and the mark stays a proposal.

## Findings

| Operation, event or file id | Kind (1-6) | Source (file, row) | Proposal (why proposed, or exact old -> new text) |
|---|---|---|---|
| mgmt:operation/standards-publication-and-versioning/list-standards-in-force | 6 | `ontologies/business-support/knowledge-catalog/policies/runtime-access-to-a-published-ontology.md`, rule 8 (The Board, 14 December 2026): an operation with no person behind it acts for a named accountable person and uses that person's grants; the only exceptions are system processes listed under rule 9. `ontologies/management/tools/operations/standards-publication-and-versioning.yaml`, callers of the operation | `ai_agent: unattended` stands with `on_behalf_of: not_applicable`, and no rule 9 exception is recorded. `on_behalf_of: not_applicable` -> `on_behalf_of: required` |
| mgmt:operation/team-and-consolidated-bookkeeping/check-team-accounts | 6 | Same policy, rule 8. `ontologies/management/tools/operations/team-and-consolidated-bookkeeping.yaml`, callers of the operation | Same. `on_behalf_of: not_applicable` -> `on_behalf_of: required` |
| mgmt:operation/vision-and-mission-stewardship/read-vision-and-mission | 6 | Same policy, rule 8. `ontologies/management/tools/operations/vision-and-mission-stewardship.yaml`, callers of the operation | Same. `on_behalf_of: not_applicable` -> `on_behalf_of: required` |

## Checked and not flagged

- **A member's TMLU and AI agents** (privacy requirements, point 12; R-17, K-09: no AI agent reads). Every operation that takes or passes an original TMLU has `ai_agent: none`: `termination-decision` (all four operations and the event) and `tmlu-procedure-stewardship` (`record-original-custody`, `hand-over-original`). `read-procedures` is unattended but reads the procedures, not a TMLU.
- **No group under 5** (privacy requirements, point 10): `well-being-programmes/read-take-up-in-aggregate`, `workplace-health-and-safety/read-trends-in-aggregate` and `team-risk-reporting` outputs are unmarked, as their contracts say (aggregates, no person named).
- **Incident facts and device status** are unmarked, as decided: `workplace-health-and-safety` contract, guarantee 8 (Risk & Compliance 7); `workplace-asset-register` contract, inputs and outputs (mgmt3-042, P-05: device id and status only).
- **Marks that rest on an open contract cell** (no decision; left as proposals): the signed shared-vendor contract and contract facts for a vendor claim; payees in the spend overview; team books, actuals and the spend report ("flagged yes until decided" or "until reviewed"); the potential partner and the partnership plan; the certified outcome of a vote (open: whether it shows how a named investor voted); a received decision that names a person; where employees work and are paid.

## For the team's consent

1. The three kind 6 rows read rule 8 as covering every unattended operation of a tool design, not only an operation of a runtime that reads a published ontology. If the team reads rule 8 more narrowly, the three rows fall away and the value stays a proposal with the mode.
2. Privacy requirements, point 17 (C-02): a vendor may be one individual, and the privacy requirements apply to that vendor record. The contracts' decided cells mark vendor facts "no" (the chosen supplier, the proposed supplier for screening, the vendor to assess, the list of shared vendors), and the operations follow them. Not flagged: the contracts are accepted and the vendor is recorded by trading name only. Whether a sole trader's trading name makes these facts personal data is open.
3. `team-spend-reporting` contract, open question 5, waits for this domain's review of the spend report's personal-data flag ("flagged yes until Data Management & Security reviews it"). No decision settles it; the marks stay `true` as proposals.
