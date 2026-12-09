---
id: mgmt:domain-model/review/open-register/apply/bss-coaching-advice
status: draft
owner: Business Support Team
---

# Open register apply: bss-coaching-advice

Items carried: bss-006, bss-047, bss-062, bss-065, bss-066, bss-116, pt-073 (final answer names `bss-coaching-advice` first or changes a file of this domain), bss-035 (the Management node is `mgmt-team-management`'s to write), and the W rows bss-005, bss-007, bss-046, bss-070, bss-071, bss-079, bss-084, bss-085, bss-087. Source line added to every entry changed: `ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (<item id>)`. Paths below are under `ontologies/business-support/` unless stated.

## Changed

| Item | File | Change |
| --- | --- | --- |
| bss-006 | knowledge-catalog/capabilities/mediation-suitability-screening.md | Open question 7 closed: for a conduct or wage complaint the result reads only "not the applicable step: referred to the complaint route" (team, date, result), no kind, person, content or reasons. Source line added |
| bss-006 | knowledge-catalog/contracts/mediation-suitability-screening.md | Output row "That a check was made" carries the wording; open question 7 closed. Source line added |
| bss-006 | knowledge-catalog/specifications/mediation-suitability-screening.feature | New scenario "The result for a complaint names no kind of complaint"; header comment cites the item |
| bss-006 | tools/operations/mediation-suitability-screening.yaml | `open_questions` entry states the wording (contract open question 7 closed) |
| bss-047, bss-062, bss-066, bss-116 | knowledge-catalog/capabilities/kaizen-and-gemba-walk-organization.md | "How it is done": primary AI-assisted kept, secondary ai-autonomous limited to invitations and logistics for a walk a person set up, review after effect; exception on the rule's sender (Privacy & data protection; Security policy & risk co-author for confidential material only); new exception "What is kept of a walk" (offering team, date, process change shown, host by role, number of attendees; no names, no member work); open questions 1, 6, 7 closed; personal-data and "not settled" text corrected; four source lines |
| bss-047, bss-062, bss-066, bss-116 | knowledge-catalog/contracts/kaizen-and-gemba-walk-organization.md | Output "That the walk was held" holds only the five kept facts; guarantee 3 states unattended invitations with review after effect; error row uses `bss.not-permitted.walk-material-withheld` instead of `bss.undecided.walk-shows-member-work`; open questions 1, 5, 6 closed; four source lines |
| bss-047, bss-116 | knowledge-catalog/specifications/kaizen-and-gemba-walk-organization.feature | Scenario "A person hosts and AI only helps..." gains "no person need be present" and "reviewed after they are sent"; new scenario "What is kept of a walk holds no attendee names"; header comment updated |
| bss-047, bss-116 | tools/operations/kaizen-and-gemba-walk-organization.yaml | `mode_secondary: "ai-autonomous"` added; `issue-walk-invitation`: `ai_agent: unattended`, `approval` (required, approver `bss:role/improvement-walk-host`, `after_effect`), `open: false`; `record-walk-held` text and `open: false`; `bss.undecided.walk-shows-member-work` replaced by `bss.not-permitted.walk-material-withheld` in two operations; open questions updated |
| bss-116 | knowledge-catalog/contracts/team-individual-coaching-to-project-management-kaizen-and-gemba-walks.md | Error row uses `bss.not-permitted.walk-material-withheld`; source line added |
| bss-062, bss-116 | knowledge-catalog/policies/what-a-walk-shows-or-a-pattern-shares.md | Open question 3 closed (what is kept of a walk) and the rule's sender stated; two source lines (the policy sits with `bss-data-management-security`'s subject; see Other domains' files) |
| pt-073, bss-085 | knowledge-catalog/contracts/tmlu-review.md | Related-capabilities row to the folded capability replaced by `tmlu-review precedes disagreement-mediation` (order only); row `pt:capability/tmlu-review precedes pt:capability/deadlock-escalation` (unfulfilled commitment only, not `requires`) added; two source lines |
| bss-085 | knowledge-catalog/capabilities/disagreement-mediation.md | Open question 9 added: the folded capability's open question 1 (whether direct discussion and renegotiation must come first) carried here, not a condition in any decision |
| bss-065 | knowledge-catalog/contracts/{quarterly-tmlu-review-facilitation, tmlu-commitment-negotiation-support, tmlu-needs-identification, tmlu-procedure-guidance}.md | Error row for a request from the Technical Team or for a Management Team member now says the row exists, advice only, no approval, and that `bss.undecided.tmlu-facilitation-for-team-without-link` is retired; matching open questions closed in tmlu-commitment-negotiation-support (item 6) and noted in the rows; source line added to each |
| bss-065 | tools/operations/{quarterly-tmlu-review-facilitation, tmlu-commitment-negotiation-support, tmlu-needs-identification, tmlu-procedure-guidance}.yaml | `bss.undecided.tmlu-facilitation-for-team-without-link` removed from the error lists |

## Graph changes needed

| Item | Change (exact ids) |
| --- | --- |
| bss-085 | In `bss/knowledge-graph/graph.yaml`: remove node `bss:capability/tmlu-commitment-mediation`, `bss:specification/tmlu-commitment-mediation`, `bss:contract/tmlu-commitment-mediation` and every edge from or to them. Move its `governed_by` edges for `bss:policy/tmlu-facilitation-holds-no-tmlu-record` and `pt:policy/team-keeps-its-own-tmlu-records` (if the ids differ, the policies cited in the entry) to `bss:capability/disagreement-mediation`; replace the edge `bss:capability/tmlu-review precedes bss:capability/tmlu-commitment-mediation` with `bss:capability/tmlu-review precedes bss:capability/disagreement-mediation` (no `requires`); redirect journey stage uses in `bss:journey/tmlu-commitment-dispute` (3, 5), `bss:journey/unfulfilled-commitment-resolution` (3), `bss:journey/escalation-support` (4) to `bss:capability/disagreement-mediation`; the Product Team edge `pt:capability/tmlu-negotiation precedes bss:capability/tmlu-commitment-mediation` is for `pt-management` (Product Team graph). Edge `bss:role/tmlu-facilitator relates_to bss:capability/tmlu-commitment-mediation` moves to `disagreement-mediation` |
| pt-073 | In the Product Team graph (for `pt-management`): edge `pt:capability/tmlu-review precedes pt:capability/deadlock-escalation`, for an unfulfilled commitment only, no `requires`, no edge the other way |
| bss-035 | In the Management graph (for `mgmt-team-management`; it alone adds `mode_secondary` and the owner): node id `mgmt:capability/member-tmlu-record-keeping`, label "Member TMLU record keeping", `props.status: candidate`, `props.mode: deterministic`, `props.provider: in-house`, `part_of mgmt:subdomain/responsibilities-tmlus`. Owner role and `mode_secondary: [ai-led-human-approved]` are `mgmt-team-management`'s. Its entry, specification, contract and tool design are written by `mgmt-team-management`, not here |

## Error codes needed

| Item | Code | Meaning / action |
| --- | --- | --- |
| bss-116 | `bss.undecided.walk-shows-member-work` | Retire (rule of mgmt-099): no contract or tool design in this domain uses it any more; keep the row, mark retired, replacement `bss.not-permitted.walk-material-withheld` (already defined, draft: "Customer, personal or confidential material is withheld or redacted from a walk or pattern"; its row says "No contract cites it yet": it is now cited by the walk contract, the walk's cross-domain contract and the tool design). Flag the competency question that cites the retired code for retest |
| bss-065 | `bss.undecided.tmlu-facilitation-for-team-without-link` | Retire: no contract or tool design uses it any more; no replacement (the row exists; nothing is refused). Flag the competency questions that cite it for retest |

## Context-map links implied

| Item | Link |
| --- | --- |
| bss-065 | Business Support TMLU facilitation to the Management Team's Responsibilities & TMLUs and to the Technical Team's Responsibilities & TMLUs (in its Team Management domain): customer-supplier, between domains, advice only and no approval; both teams' maps and diagrams (`mgmt-team-management`, `tech-team-management` agree) |
| bss-066 | Business Support Project management to Business Support Team & individual coaching: request for a walk, open host service, as the Two-way walk rows of the other teams; Business Support map and diagram only |
| bss-062 | Privacy & data protection to Team & individual coaching: the rule on what may be shown at a walk or shared as a pattern, published language, constraint; Security policy & risk named as co-author for confidential material only (in the row text, not a second row) |
| bss-070 | Cartographer review of the text "agreed outcomes cross the wall" and "Four of the five Team Management subdomains have no recorded links" against CA 2, TM 5, 8, 9, 11 and Legal 14 (with `bss-legal`): the decisions fix the substance; no new row implied by me |

## Domain map

| Item | Change |
| --- | --- |
| bss-116, bss-065 | Close the parked points in the Business Support domain map: what is kept of who took part in a walk (CA 11, now the five facts) and TMLU facilitation for the Management and Technical Teams (CA 13, now drawn). Do not change the Decisions from review rows already added |
| bss-047 | Close the tension noted for `kaizen-and-gemba-walk-organization` (AI-assisted, unattended invitations): primary mode kept, secondary ai-autonomous limited to invitations and logistics |

## Other domains' files

| Item | Agent / file | What is asked |
| --- | --- | --- |
| bss-007 | Business Support steward and Management steward, glossaries "Steps already taken" | Add: "A conflict coaching suitability check was made: team, date and result, and where the matter was a conduct or wage complaint the result 'not the applicable step: referred to the complaint route'; no person, content or reasons; shown on escalation only." Not edited by me (glossaries are not my files) |
| bss-085 | Business Support steward / main session | Delete together with the graph node: knowledge-catalog/capabilities/tmlu-commitment-mediation.md, contracts/tmlu-commitment-mediation.md, specifications/tmlu-commitment-mediation.feature, tools/operations/tmlu-commitment-mediation.yaml; then regenerate indexes and tools files. I have no delete tool and left the files. References in `capabilities/tmlu-review.md` front matter (source id `bss:catalog/contract/tmlu-commitment-mediation`) and in `capabilities/disagreement-mediation.md` / `contracts/disagreement-mediation.md` text ("being folded in") need rewording after deletion |
| bss-085 | `pt-management` | Product Team graph: the `tmlu-negotiation precedes` edge to the folded capability (see Graph changes needed) |
| bss-035 | `mgmt-team-management` | Entry, specification, contract, tool design and owning role of `mgmt:capability/member-tmlu-record-keeping`; its TMLU records stay the team's (policy `tmlu-facilitation-holds-no-tmlu-record` unchanged) |
| bss-062 | `bss-data-management-security` | Policy `what-a-walk-shows-or-a-pattern-shares.md` was edited by me for open question 3 and the sender; please confirm that the rule's sender is Privacy & data protection in your own files |
| bss-071, bss-084 | Business Support steward | Retirement rows for the two codes above; `generate_tools.py` must be run for `kaizen-and-gemba-walk-organization` (new `approval` and `mode_secondary`) and the four TMLU facilitation tool designs; permissions and access capabilities stay until regeneration |

## Open points

| Item | Point |
| --- | --- |
| bss-005 | Already carried: the "not the applicable step" result, the Consensus facilitator's contributing role and the process-history wording are in the entries, contracts and specifications of `mediation-suitability-screening` and `escalation-process-history`; no further change. `escalation-process-history` still says "including that conflict coaching was not the applicable step"; it is consistent with bss-006 and was not edited |
| bss-046 | Not applied. The journey `bss:journey/new-member-onboarding` has no needs-identification stage: its stages are equipment and access, introduction, allocation of first responsibilities, negotiation of the first TMLU, work plan. Stage 3 (allocation) already comes before stage 4 (negotiation), so reordering 3 and 4 does not carry CA 5. Carrying it needs a new stage, "Identification of the member's needs", using `bss:capability/tmlu-needs-identification` before the allocation, which renumbers the later stages and their edges; no decision names it, so I leave it to the Business Support steward to confirm |
| bss-087 | Not applied: neither the register row nor the README names an exact operation beyond those already added in the knock-on pass and those added here (the walk operations). Which further operations Coaching & Advice's decisions need is left open |
| bss-079 | Checked for my capability: both commands of `tmlu-procedure-guidance` (`issue-procedure-explanation`, `request-facilitator-help`) carry `approval.moment: before_effect`; nothing to change. `expense-advice` and `product-results-explanation` are `bss-financial-advisory`'s (bss-080) |
| bss-071 | Of the 49 codes, only the two above are settled by items I carry; the others are for the owners of their items. Competency questions and review notes that cite the retired codes are historical (mgmt-099) and need a retest flag |
| bss-094 | Competency questions of Business Support that cite old stage numbers or retired codes (`bss.undecided.walk-shows-member-work`, `bss.undecided.tmlu-facilitation-for-team-without-link`) are not rewritten; `bss-team-management` owns the row |
| bss-065 | The entries of the four TMLU facilitation capabilities still list "no context-map row for the Technical Team and the Management Team" among their open questions; they are not rewritten here and should be after the row is drawn |
| bss-036, bss-034 | Left as register items (role question R; S already settled): not answered here |
| bss-008, bss-063, bss-082 | Duplicates of mgmt-003, mgmt-080 and mgmt-082: nothing to do here; `mgmt-080` and `mgmt-082` were stand-asides in round 2 |
| pt-124, tech-066 | Information only from me (round 2): no Business Support file changes |
| bss-118 | Named me in round 2 as information only; owned by `bss-team-management` |
