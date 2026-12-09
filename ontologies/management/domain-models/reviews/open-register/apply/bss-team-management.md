---
id: mgmt:domain-model/review/open-register/apply/bss-team-management
status: draft
owner: Business Support Team
---

# Open register apply: notes of bss-team-management

Items checked: bss-040 (file in my domain), bss-049, bss-050, bss-055, bss-072, bss-073, bss-083, bss-092, bss-094, bss-114, bss-117, bss-118. P, R and E items were not touched. The item id is the first column.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| bss-118 | `ontologies/business-support/knowledge-catalog/capabilities/tmlu-negotiation.md` | Source line added. A renegotiation after a held review needs the consensus of the member and the team and is recorded in Responsibilities & TMLUs; if they cannot agree, the Team Management 6 route (mediation, Governance, back to the team). Open questions 5 and 6 closed for a renegotiation; still open for a new hire's first TMLU. |
| bss-118 | `ontologies/business-support/knowledge-catalog/specifications/tmlu-negotiation.feature` | Two scenarios added: a renegotiation needs the consensus of the member and the team; a renegotiation that cannot be agreed follows the Team Management 6 route. Header comment updated. |
| bss-118 | `ontologies/business-support/knowledge-catalog/contracts/tmlu-negotiation.md` | Source line added; consensus input now "always" for a renegotiation; guarantees 10 and 11; one error row (existing `bss.declined.own-consensus-not-reached`); `bss.undecided.own-tmlu-negotiation-not-concluded` row narrowed to a new hire's first TMLU; open questions 5 and 6 updated. |
| bss-118 | `ontologies/business-support/tools/operations/tmlu-negotiation.yaml` | `record-negotiation-concluded`: consensus input note, guarantees 10 and 11, open note updated (still open: a new hire's first TMLU that is not agreed). |
| bss-040 | `ontologies/business-support/knowledge-catalog/capabilities/operating-budget-management.md` | Source line added. Wording now says this capability confirms the team's own orders, claims, card spend and the spend for outside help against the operating budget and does not place an order; the order is placed in the purchase stage by the capability that owns the affected service. |
| bss-092 | `ontologies/business-support/tools/operations/tmlu-record-keeping.yaml` | Two operations added for Team Management 8: `read-commitment-facts` (query; capacity and availability only, to Project management) and `record-delivered-work-evidence` (command, verb record; evidence to the TMLU record keeper). Both marked open for what remains undecided. Open-questions line replaced. |

## Graph changes needed

| Item | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| bss-049 | Business Support | `bss:journey/team-process-improvement`, stage 4 "Sharing through kaizen and gemba walks": add `gap:` "A walk shows only the process: no coaching content and nothing that identifies a member, unless that member agrees." No stage added, removed or reordered. |
| bss-049 | Business Support | `bss:journey/kaizen-gemba-walk`, stage 3 "Hosting of the walk" (the stage that shows a team's process): add the same `gap:` text. No stage added, removed or reordered. |
| bss-040 | Business Support | `bss:journey/capacity-shortfall-response`, stage 4 "Purchase of outside help": add `gap:` or description text "spend confirmed in `bss:capability/operating-budget-management`"; the wording must not make the budget capability place orders. Owner of the journey is `bss-service-management`; listed here because the capability is mine. |
| bss-083 | Business Support | None: `bss:capability/team-capacity-planning` is already `part_of` `bss:subdomain/project-management` and an `add-capability` at the need stage of `bss:journey/member-hiring`, with its edge to `bss:capability/staffing-needs-identification`. |

## Error codes needed

None. bss-073 defines no code. No code is added by bss-118 (existing `bss.declined.own-consensus-not-reached` is used) or bss-092 (existing `bss.not-found.own-tmlu-record-not-found` and `bss.not-permitted.own-tmlu-content-stays-in-team-records`). `bss.undecided.own-tmlu-negotiation-not-concluded` stays defined, now for a new hire's first TMLU only.

## Context-map links implied

None new from my items. bss-055: no link is drawn between a team pricing limit and the operating budget or profit share; only the FA 11 row to Team budget & profit-share allocation stays (wording fix to line 295 of the Business Support map is `bss-financial-advisory`'s, bss-069).

## Domain map

| Item | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| bss-118 | Business Support | If the domain map lists "whether a renegotiated TMLU needs consensus" as open, close it by citing FINAL-SET.md (bss-118). |
| bss-117 | Business Support | Already decided (Team Management 6); nothing to add. |

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| bss-072 | `bss-coaching-advice` | `ontologies/business-support/knowledge-catalog/contracts/tmlu-procedure-guidance.md` (line 58, rule row) | Replace the pointer to `pt.undecided.tmlu-acceptance-procedure` ("who agrees a TMLU is the team's question"); the Product Team retired the code. |
| bss-072 | `bss-coaching-advice` | `ontologies/business-support/knowledge-catalog/contracts/disagreement-mediation.md` (lines 68 and 90), `capabilities/disagreement-mediation.md` (line 52), `tools/operations/disagreement-mediation.yaml` (line 103) | Remove the citations of `pt.undecided.resolution-before-removal` (retired by the Product Team, Management 10). Registered to me as W but all four files are Coaching & Advice's. |
| bss-114 | Business Support steward | `ontologies/business-support/knowledge-catalog/glossary.md` (line 280) | Reword "Unfulfilled TMLU commitment" (Team Management 7): a TMLU commitment missed by its agreed date, which any member, the member concerned included, may raise; the discussion is part of TMLU review; a held review comes before renegotiation; progress tracking only shows deviations. The present text says what counts as not fulfilled "is not recorded". The glossary is shared; not edited by me. |
| bss-094 | Business Support steward / `bss-coaching-advice` | `ontologies/business-support/domain-models/competency-questions.md` | Retest the questions citing old stage numbers or retired codes (18 mention Team Management 7 or 14 or unfulfilled commitments); flag any citing `pt.undecided.*` codes. Shared file; not edited. |
| bss-049 | `bss-service-management` | `ontologies/management/knowledge-graph/graph.yaml` | `mgmt:journey/service-performance-review` has no stage "Sharing through kaizen and gemba walks"; nothing to reword there (see Open points). |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| bss-049 | The register names `bss:journey/service-performance-review`, which does not exist in the Business Support graph. The stage "Sharing through kaizen and gemba walks" is stage 4 of `bss:journey/team-process-improvement`; `mgmt:journey/service-performance-review` has no such stage. The "stage that shows a team's process" in `bss:journey/kaizen-gemba-walk` is read as stage 3 "Hosting of the walk"; both readings need confirmation by the steward. Graph is not mine to edit. |
| bss-050 | Carry Team Management 17 to 20 to the owning domains' files: no file of my domain holds them and the register names no exact change. Each owning agent carries its row. Nothing done. |
| bss-072 | Citing files belong to `bss-coaching-advice` (see Other domains' files). My own files cite neither code. |
| bss-092 | Operations written; permissions, access capabilities and lexicon need `generate_tools.py`. Which commitment facts beyond capacity and availability count, and Data Management & Security's agreement that an AI agent proposing matches reads commitment facts only, stay open. |
| bss-094 | Competency questions and older review notes sit in shared files; retest not done by me. |
| bss-114 | Glossary is shared; wording supplied above. |
| bss-055, bss-073, bss-083, bss-117 | Settled and already stated in the files; no change needed (no code defined for TM 6, 9 or 14; no link between pricing limit and budget or profit share; capacity planning basis already in the graph; TM 6 route already in the specification and contract). |
