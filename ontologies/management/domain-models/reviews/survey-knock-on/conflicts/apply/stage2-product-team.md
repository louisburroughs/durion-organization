---
id: mgmt:domain-model/review/survey-knock-on/conflicts/apply/stage2-product-team
status: draft
owner: knowledge-steward (team product-team)
---

# Stage 2, Product Team (`ontologies/product-team`, prefix `pt`)

Read: `apply/pt-finance.md`, `pt-go-to-market.md`, `pt-management.md`, `pt-product-development.md`, `pt-product-ontology.md`, with `../OUTCOME.md`. Rows whose file is in another team's folder are not listed as applied here; they belong to that team's steward.

| Notes file | Conflict | Section | Row (short) | Applied / already done / not applied: reason |
|---|---|---|---|---|
| pt-finance | 10 | Graph | `outside-service-contracting` requires `bss:capability/signature-routing` | Applied (edge added) |
| pt-finance | 16 | Graph | `pt:journey/budget-revision` stage 4 removed, with its gap and its `uses` edge to `mgmt:capability/capital-allocation`; `team-decision-record` stage 5 becomes 4 | Applied |
| pt-finance | 8 | Graph | None (`team-decision-record` kept) | Nothing to do |
| pt-go-to-market | 10 | Graph | Add `contract-signature-routing` requires `bss:capability/signature-routing` | Applied. The older `parallel_with` edge between the same two nodes was left (no row removes it); see open points |
| pt-go-to-market | 10 | Graph | Remove `bss:capability/signature-routing` precedes `pt:capability/contract-signature-routing` | Not applied: the edge sits in the Business Support graph (none such in the Product Team graph) |
| pt-management | 16 | Graph | Remove stage 4 of `pt:journey/budget-revision` | Already done (same change as pt-finance 16) |
| pt-management | 8 | Graph | Management keeps `mgmt:capability/team-decision-recording`, edge from consensus decision-making | Not applied: Management's graph; type "to confirm" |
| pt-product-ontology | 18 | Graph | `uses` edge `pt:journey/catalog-error-correction` to `tech:capability/ontology-rule-correction-method` optional | Applied (`props.optional: true`; stage stays 2, stage/node ids stay open per OUTCOME.md) |
| pt-product-ontology | 19 | Graph | Reword description of `pt:capability/evidence-handoff` | Applied |
| pt-product-ontology | 19 | Graph | Stage note on the evidence-handoff stage of `pt:journey/initial-ontology-establishment` | Applied (stage 14, "Approval of first meaning"; `note` on the stage; no renumbering) |
| pt-product-development | 14 | Error codes | `pt.not-ready.switch-over-consensus-not-recorded` | Applied (row added at the end of `knowledge-catalog/contracts/errors.md`; meaning from the contract and the operations file) |
| pt-management | 9 | Error codes | `pt.not-ready.commitment-match-not-approved` stays defined | Already done (code still defined) |
| pt-finance | 6 | Domain map | Record in Decisions from review | Already done (decisions-steward-survey.md, conflicts section; map line 140 points to it) |
| pt-finance | 10 | Domain map | Record the one check in Signature routing | Already done (same) |
| pt-finance | 16 | Domain map | Record the hand-off to Product portfolio management | Already done (same) |
| pt-go-to-market | 10 | Domain map | Sales & customer contracts row: name the within-limit signer | Applied (`domain-map.md`, Sales & customer contracts row: Contract support role on Governance's list; one check in Signature routing; Sales receives the result) |
| pt-go-to-market | 10 | Domain map | Open question 1 (limit value) stays open; role question closed | Already done by the row above; the limit value stays open |
| pt-go-to-market | 10 | Domain map | Decisions row Go-to-Market 1 is superseded on the check and signer | Not applied: it is a Decisions from review row (not to be changed); the conflict 10 row already prevails |
| pt-go-to-market | 3 | Domain map | Read GTM 19 as "no content or reasons are kept" | Not applied: it is a reading of a Decisions row; no text in the map to correct |
| pt-go-to-market | 24 | Domain map | Reword GTM 19 usability wording | Not applied: Decisions row; conflict 24 row already prevails |
| pt-product-development | 24 | Domain map | Reword PD 15 usability wording | Not applied: the wording is only in a Decisions row; `domain-map.md` has none |
| pt-finance | 9 | Other files | `commitment-and-capacity-matching` entry and contract stop citing pt-finance | Already done (pt-management's pass: guarantee 8, member's agreement) |
| pt-finance | 10 | Other files | `contract-signature-routing` entry, contract, tool design | Already done (pt-go-to-market's pass) |
| pt-go-to-market | 10 | Other files | `outside-service-contracting` requires the check | Already done (pt-finance's pass) |
| pt-go-to-market | 24 | Other files | `usability-testing` entry and contract name the repository | Already done (pt-product-development's pass) |
| pt-go-to-market | 24 | Other files | `research-privacy-safeguards` names the store once | Not applied: no exact change named; the contract (open question 7) and entry (open question 8) ask whether the research store is the repository usability material sits in, which the decision does not settle |
| pt-product-development | 24 | Other files | `research-privacy-safeguards` names the store once | Not applied: same reason |
| pt-product-development | 24 | Other files | GTM 19 wording "in the Product Team's own store" | Not applied: Decisions row |
| pt-management | 16 | Other files | Budget-revision stage 4 and its capability entries | Already done (graph change above; `operating-budget-planning` and `product-results-reporting` already say it) |
| pt-management | 8 | Other files | Entries and older review notes citing one-or-two recordings as open | Not applied: older notes, no exact change named |

Counts. Graph: 6 applied, 1 already done, 2 not applied (other teams' graphs). Error codes: 1 applied, 1 already done, 0 not applied. Domain map: 1 applied, 4 already done, 4 not applied. Other domains' files: 0 applied, 5 already done, 4 not applied.

## Check errors left in the Product Team's files

- `python3 scripts/validate_graphs.py`: 0 errors, 0 warnings.
- `python3 scripts/validate_catalog.py`: no error in a Product Team file (one error, in a Management file: `mgmt.declined.decision-reopening-without-consensus` not defined; the Management steward's).
- `python3 scripts/validate_tools.py`: one error in a Product Team file: `tools/operations/commitment-and-capacity-matching.yaml`, operation `approve-commitment-match`: "an AI-led, human-approved command needs approval before effect". pt-management set that operation's approval to `required: false` (conflict 9: the member's agreement is the approval). Left unchanged: how the operation and its mode (`ai-led-human-approved`) are reconciled is a design choice for pt-management / the Technical Team (its notes flag it).

## Open points

- `pt:capability/contract-signature-routing` still has a `parallel_with` edge to `bss:capability/signature-routing` ("which does what is open") beside the new `requires`; no row says to remove it.
- `capability-map.md`, `role-map.md` and `journey-map.md` were not regenerated (no generator run): the budget-revision journey lost a stage, so `generate_capability_maps.py --check` will fail until they are.
- The Product Team's stage notes in older review notes still cite the removed stage 4.
