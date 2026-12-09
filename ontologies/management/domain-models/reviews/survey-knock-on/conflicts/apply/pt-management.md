---
status: draft
owner: pt-management (apply pass for conflicts 8, 9 and 16; proposals until recorded)
---

# pt-management: carrying conflicts 8, 9 and 16 through

## Changed

| Conflict | File | Change |
|---|---|---|
| 8 | `ontologies/product-team/knowledge-catalog/capabilities/team-decision-record.md` | Source added; open question 7 settled: one recording, not two; the record stays for received decisions |
| 8 | `ontologies/product-team/knowledge-catalog/contracts/team-decision-record.md` | Source added; guarantee 1 says the consensus outcome is the entry with no separate recording act; open question 6 settled |
| 8 | `ontologies/product-team/tools/operations/team-decision-record.yaml` | Open question on one or two recordings settled (received decisions still enter through `propose-decision-entry`) |
| 9 | `ontologies/product-team/knowledge-catalog/capabilities/commitment-and-capacity-matching.md` | Source added; open question 4 settled; "Ends when" exception reworded |
| 9 | `ontologies/product-team/knowledge-catalog/contracts/commitment-and-capacity-matching.md` | Source added; guarantees 1, 3 and 8 changed (member's agreement is the approval; role approval optional recording; Finance 7 only where a match changes spending); open question 4 settled; error row `commitment-match-not-approved` marked no longer raised |
| 9 | `ontologies/product-team/knowledge-catalog/specifications/commitment-and-capacity-matching.feature` | First scenario: the Work coordinator's approval step removed |
| 9 | `ontologies/product-team/tools/operations/commitment-and-capacity-matching.yaml` | `approve-commitment-match`: approval `required: false`, now optional recording; open note updated |
| 16 | none | No file of this domain changes |

## Graph changes needed

| Conflict | Change |
|---|---|
| 8 | None for `pt:capability/team-decision-record` (no retirement). For the Management domain agent: keep `mgmt:capability/team-decision-recording`, narrowed, with an edge from `mgmt:capability/consensus-decision-making` (type to confirm) |
| 9 | None |
| 16 | Stage 4 of `pt:journey/budget-revision`: remove the stage (answer A) and drop its use of `mgmt:capability/team-spending-decisions`; for the funding-domain agents |

## Error codes needed

| Conflict | Code | Note |
|---|---|---|
| 9 | `pt.not-ready.commitment-match-not-approved` | No new code; this one stays defined in `contracts/errors.md` but is no longer used by the contract (older notes may still cite it) |

## Context-map links implied

| Conflict | Link |
|---|---|
| 8 | None |
| 9 | None |
| 16 | A hand-off of the funding request from the budget revision journey to Product portfolio management (Management Team): the Finance agents to check whether a row exists |

## Domain map

None.

## Other domains' files

| Conflict | File | Needed |
|---|---|---|
| 8 | `ontologies/management/knowledge-catalog/capabilities/team-decision-recording.md` (and its contract, specification and tool design) | `mgmt-team-management`: narrow to the record, add the edge from consensus decision-making |
| 8 | Product Team entries that cite the one-or-two-recordings question as open (for example the member-hiring phase 8 review notes) | Older notes not updated |
| 9 | `ontologies/technical/` matching entries | `tech-team-management`: none beyond its own decision (Team Management 4 already stands) |
| 16 | `ontologies/product-team/domain-models/reviews/budget-revision.md`, the budget revision journey stage 4 and its capability entries | `pt-finance` and `mgmt-finance-investor-relations`: remove the stage and hand the request off |

## Open points

| Conflict | Point |
|---|---|
| 8 | Whether an entry carries a status (unchanged) |
| 9 | Which role records a match (open question 7 of the contract and 9 of the entry); `propose-commitment-match` still carries an approval under the `ai-led-human-approved` mode, and no role id exists for a member, so the tool check may need the Technical Team's view (not run: no shell) |
| 16 | None in this domain; I stood aside, and my condition (`team-spending-decisions` and `trade-off-reporting` do not return to a Product Team stage) is met by answer A |
