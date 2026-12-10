---
id: mgmt:review/open-register-2-confirm-apply-2/mgmt-team-management
status: draft
owner: Management Team (Team Management)
---

# Apply 2, step 1: `mgmt-team-management` (10 December 2026)

Items carried through for the Team Management domain (Consensus decisions & escalation, Membership & hiring, Responsibilities & TMLUs, Project management, Team budget & profit-share allocation). Sources: `BOARD-ANSWERS.md` (C-14, C-01, C-02, C-03, C-06), `ROUND-3-OUTCOME.md` (Q-036, Q-050), `ROUND-2-OUTCOME.md` (Q-001, Q-014, Q-018, Q-019, Q-021, Q-033, Q-047, Q-048, Q-083; section 3: W-24, W-30, W-33, W-65, W-71; section 2: C1, J6). No personal data was written. No id changed.

## Changed

**C-14 / Q-083 (new capability `mgmt:capability/team-risk-reporting`, Project management).** Written from the templates, following the Product Team's sibling (the most recent of the three):

- `ontologies/management/knowledge-catalog/capabilities/team-risk-reporting.md` (new)
- `ontologies/management/knowledge-catalog/specifications/team-risk-reporting.feature` (new; 7 scenarios)
- `ontologies/management/knowledge-catalog/contracts/team-risk-reporting.md` (new; 3 preconditions, 8 guarantees)
- `ontologies/management/tools/operations/team-risk-reporting.yaml` (new; 5 operations: `list-team-risk-inputs`, `propose-team-risk-report`, `record-team-agreement`, `hand-over-team-risk-report`, `read-team-risk-report`; realization `not_decided`; approvals name the team's consensus in words, with no role id, because the accountable role is a role question)
- `key-person-dependency-management` (entry, contract, tool design): the residual dependency goes to Team risk reporting; open question 3 of the entry and contract settled; Related capabilities gains the proposed `precedes` edge to Team risk reporting.

**Q-001 / W-33 (`mgmt.undecided.management-tmlu-not-ratified` removed with no replacement; precondition 1 restated as met).** Removed from every contract table and tool-design `errors` list in this domain that cited it, with a one-line note where the row was:

- `member-tmlu-agreement`: contract (precondition 1 met; guarantee 1 retired with its number kept; input "That Management Team members have TMLUs" removed; open question 6 settled), tool design (errors, the "not ratified" input, guarantee 1 dropped from operation lists, `read-tmlu-status` now `open: false`), entry and specification (the "not ratified" scenario removed; three scenarios left).
- `member-tmlu-record-keeping`: contract (precondition 1 met; row removed), tool design (`record-agreed-member-tmlu`, `check-member-tmlu-record` and `record-member-tmlu-record-closed` now `open: false`; the access-grant note moved to `open_questions`), entry.
- `commitment-matching`, `member-departure-handover`, `responsibility-allocation`, `responsibility-coverage-review`, `new-member-onboarding`: contract row removed; tool-design errors entry removed; "not ratified" prose in entries, contract inputs, open questions and the onboarding specification header reworded (Management Team members have TMLUs, Coaching & Advice 13). Where commitments are read from stays open in each (no decision makes Member TMLU record keeping an input).

**Q-050 / W-65 (`tmlu-procedures-in-force` consumed by `member-tmlu-agreement/propose-tmlu-draft`).** Contract input "The TMLU procedures" and open question 3; tool design input note and `open_questions` item; entry open question 4. No `events: consumes` entry is written: the row Governance to Responsibilities & TMLUs is not drawn and no cross-domain contract names this consumer, and `validate_tools.py` requires one. The input stays `required: open` until the procedures' content is recorded.

**Q-033 / W-71 (copy of a handed-over original).** `member-tmlu-record-keeping`: contract guarantee 6 (copy kept in the team's own TMLU records, marked as a copy, fact and date of the hand-over, never sent elsewhere, never offered in place of the original, a case never rests on it), output wording, open questions; entry Exceptions; tool design `hand-over-member-tmlu-original` (output and `when_not_to_use`); one new scenario.

**Q-036 / C-01 (member told at the start; the team told after, in its own message; no routine Governance request).** `member-tmlu-record-keeping`: contract input and precondition 4; tool design `hand-over-member-tmlu-original` input and `when_to_use`; entry Exceptions; the hand-over scenario's Given.

**Q-048 / W-24.** `responsibility-deputy-cover` contract, Related capabilities: `leave-administration` `triggers` `responsibility-deputy-cover` (condition: only the notice of a long absence, `leave-administration` guarantee 7), replacing `precedes`.

**Q-018 and Q-019 (successor CEO or CTO).** `team-hiring-within-procedures` (entry, contract precondition 1 and open question 6, tool design): Board reporting, not this capability, passes the appointee to intake; budget check is information in the team's view, not a gate. `operating-budget-planning` entry open question 4 and `vacancy-definition` entry open question 3 settled in the same words.

Not changed, by the sources: Q-014 and C-03 (`mgmt.undecided.personal-stake-in-decision` stays cited in `profit-share-allocation` and `decision-conflict-handling`); Q-021 (both halves stay open, open question 13); Q-047 (`management-profit-share-not-set`, `deadlock-decider-not-set`, `deadlock-decider-party-to-matter` kept).

## Graph changes needed

New node (C-14; Q-083, C1):

- `mgmt:capability/team-risk-reporting`, type `Capability`, label "Team risk reporting", description "Assembling the Management Team's own one risk report per cycle ('no risk' when none), agreed by consensus, and sending it to Enterprise risk." Props: `status: candidate`, `basis: proposal`, `mode: ai-led-human-approved`, `provider: in-house`, `mode_reason: "AI gathers the inputs and drafts the report; the team agrees it by consensus before anything is sent, and nobody outside the team approves it."` (the mode and provider are this agent's Proposal, mirroring the other three teams; no decision names them). Sources: `mgmt:catalog/capability/team-risk-reporting`, `mgmt:catalog/contract/team-risk-reporting`.
- Owner: **none**. The accountable role is a role question (Q-083, R; open question 13). No `owned_by` edge until it is answered; contributing roles may `relates_to` it: `mgmt:role/management-work-coordinator`, `mgmt:role/management-responsibilities-steward`, `mgmt:role/management-consensus-facilitator`.
- Edges: `part_of` `mgmt:subdomain/project-management`; `relates_to` `mgmt:subdomain/enterprise-risk` (role "destination of the team's one risk report per cycle"); `relates_to` `mgmt:subdomain/responsibilities-tmlus` (role "source of the residual key-person dependency and continuity input").
- Typed edges (Proposal, from the contract's Related capabilities; no decision names the type): `mgmt:capability/team-risk-reporting` `precedes` `mgmt:capability/enterprise-risk-register`; `mgmt:capability/key-person-dependency-management` `precedes` `mgmt:capability/team-risk-reporting`; `mgmt:capability/team-risk-reporting` `requires` `mgmt:capability/consensus-decision-making`.
- Document nodes `mgmt:specification/team-risk-reporting` and `mgmt:contract/team-risk-reporting` with their `documented_by` edges, as for the other capabilities.

Journey stage (J6; "the exact change is not given"):

- Certain from the source: `mgmt:journey/mgmt-key-person-dependency` `uses` `mgmt:capability/team-risk-reporting`, props `stage: 5`. The stage 5 gap ("... no context-map row ... and no capability is named to send it") is answered by C-14 and the W-06 row; remove it, or reword it to "What the report holds and the cycle's length are Enterprise risk's policy content (Risk & Compliance 5)".
- **Proposal, not applied without confirmation** (it mirrors C-25 for `pt:journey/production-release` but no source names it for this journey): rename stage 5 "Input to the team's risk report"; `mgmt:capability/enterprise-risk-register` and `mgmt:role/enterprise-risk-officer` leave stage 5; add "Team risk reporting (this domain)" to `hands_to` in place of "Enterprise risk register (mgmt-risk-compliance)". `mgmt:capability/aggregate-people-risk-reporting` (Organizational well-being) stays at the stage; whether it should is `mgmt-human-resources`'.
- Not applied: `mgmt:journey/enterprise-risk-reporting-cycle` stage 1 also using `mgmt:capability/team-risk-reporting` (no source names it).

Knock-on of Q-001 (descriptions and gaps only; ids unchanged):

- `mgmt:capability/member-tmlu-agreement` description (line ~2300): drop ", if the operating model's proposal that members have TMLUs is ratified".
- `mgmt:role/management-responsibilities-steward` description (line ~2757): drop "once the TMLU is ratified for Management Team members".
- `mgmt:journey/mgmt-member-tmlu`: description (drop the "if ... ratified" clause); stage 1 and stage 3 gaps about ratification (remove).
- `mgmt:journey/mgmt-new-member-onboarding` stage 2 gap ("TMLUs ... not ratified"): remove.

W-24 (Q-048): replace `mgmt:capability/leave-administration` `precedes` `mgmt:capability/responsibility-deputy-cover` with `triggers`, condition "only the notice of a long absence (leave-administration guarantee 7)".

## Error codes needed

Retire (Q-001, W-33): `mgmt.undecided.management-tmlu-not-ratified`, no replacement. After this pass no Management contract table or tool-design `errors` list cites it (it is still named in prose notes saying it was removed). Still cited: `ontologies/management/domain-models/competency-questions.md` line ~1114 (flag for retest, mgmt-099 rule); the Business Support `errors.md` "Related" note (Q-001 says it stays correct).

Add (Team risk reporting, `mgmt:catalog/contract/team-risk-reporting`; meanings mirror the Product Team's codes):

- `mgmt.not-ready.team-risk-report-not-agreed`: the report is to be sent or read as reported and the Management Team has not agreed it by consensus; nothing is sent. Retry: after change.
- `mgmt.not-ready.team-risk-report-not-assembled`: the report is to be agreed and none has been assembled. Retry: after change.
- `mgmt.not-found.team-risk-report-not-found`: no agreed report exists for the cycle asked about; a draft is not returned in its place.
- `mgmt.declined.outside-team-risk-reporting`: the capability is asked to assess, rank, treat or accept a risk, or to change a budget, plan or TMLU; nothing changes.
- `mgmt.declined.event-risk-not-carried-in-team-risk-report`: an event-driven report is put forward as the periodic report; it keeps its own route.
- `mgmt.undecided.team-risk-not-defined`: what a team risk is, or what the report holds, is not defined (Enterprise risk's policy content).
- `mgmt.undecided.team-risk-reporting-cycle-not-defined`: the cycle's length is not set (Enterprise risk's policy content).

Widen "Raised by":

- `mgmt.not-permitted.fact-identifies-a-person`: add `mgmt:catalog/contract/team-risk-reporting` (a draft names a member, or a group is too small to hide one).
- `mgmt.declined.team-risk-report-already-received`: add `mgmt:catalog/contract/team-risk-reporting` (it now has a contract that names it; "none yet" no longer holds).

## Context-map links implied

1. **Project management to Enterprise risk** (both Management Team; Team Management to Risk & Compliance): "the Management Team's one approved risk report per cycle ('no risk' when none), with its residual key-person dependency and continuity input; risk insight back". Source: Q-083 (wording of `mgmt-risk-compliance`), C-14; this is W-06. Only the Management map (both subdomains are the Management Team's).
2. **Governance to Responsibilities & TMLUs** (both Management Team; Strategy & Governance to Team Management): "The TMLU procedures in force and their changes". Source: Q-050. This domain agrees the row; it waits for `mgmt-strategy-governance`'s agreement (APPLY-2, cartographer).
3. **Employment & separation to Responsibilities & TMLUs**, for a Management Team member (both Management Team): the notice that a termination case under the TMLU procedures concerning the member has started and that the original TMLU is to be handed to Governance; its own row, apart from the departure notice; no grounds. Source: Q-036 and C-01 (the row "Employment & separation to the member's team"). For the Management Team's own members the receiving subdomain is not named in the source; Responsibilities & TMLUs follows the Product Team's mirror (its line 285). For confirmation by the cartographer.

No row is implied between Responsibilities & TMLUs and Project management (same domain; subdomains may share a model).

## Other domains' files

- `ontologies/management/tools/operations/tmlu-procedure-stewardship.yaml` (`mgmt-strategy-governance`): the event `mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force` gains the second consumer `mgmt:operation/member-tmlu-agreement/propose-tmlu-draft` (Q-050; form B), and a cross-domain contract for the Governance to Responsibilities & TMLUs row if Governance chooses one, so that this domain can add a `consumes` entry under `events`.
- `ontologies/management/knowledge-catalog/contracts/enterprise-risk-register.md` and `tools/operations/enterprise-risk-register.yaml` (`mgmt-risk-compliance`): already name `mgmt:capability/team-risk-reporting` as the Management Team's sender (open question 5); no change asked.
- `ontologies/management/domain-models/domain-map.md` (steward): the Project management row may mention the team's one risk report per cycle, as the Product Team's L3 asked of its own map; and W-30 (Q-019 wording for a successor CEO or CTO) in Decisions from review.
- `ontologies/management/knowledge-catalog/contracts/errors.md` (steward): the rows above.

## Open points

- **Accountable role** of `team-risk-reporting` (Q-083, R): parked in Management open question 13. The tool design names the work coordinator as candidate caller only.
- **Stage 5 of `mgmt-key-person-dependency`**: beyond the added `uses` edge, the change is this agent's Proposal (Graph changes needed); it changes a journey's stages, so it needs confirmation before it is applied.
- **C-02 and the Management Team's own route**: The Board's answer that the board's answer binds was given on Q-086 (the route of the other three teams through Governance). Whether a Management Team matter that is still unsettled after the CEO's or the CTO's direction (`mgmt.undecided.no-consensus-after-direction`, `own-deadlock-handling` open question 6) goes on to the board, and is then bound by its answer, is not recorded. Not applied; for the steward to park in the Management domain map's open questions (it changes no journey stage or owner now).
- **C-06 item 1 (`record-withdrawal`)**: the output goes to the handing-over team's Membership & hiring in the Product and Business Support Teams. Whether a withdrawal of a person the Management Team selected for itself also reaches `mgmt:subdomain/membership-hiring` is not stated; `team-hiring-within-procedures` still passes on `mgmt.withdrawn.selected-person-withdrew`. Needs agreement from `mgmt-human-resources`.
- **Q-050 Proposal of this agent** (not a condition, not part of the consented wording): `record-tmlu-agreed` reads which version of the TMLU procedures was in force when the negotiation opened. Not applied.
- **Coaching & Advice 13** says TMLUs are agreed by consensus; `member-tmlu-agreement` guarantee 2 and open question 4 still follow the journeys ("between the member and the team"). Rewording guarantee 2 to name the team's consensus is a specification outcome change; not made here.
- **Where commitments are read from** (commitment matching, coverage review, departure handover): now that members have TMLUs, whether these read the commitment facts from Member TMLU record keeping (as mgmt2-064 allows for a commitment match) is not recorded as an input; left open in each.
- **Q-033 retention of the copy**: policy content for Records management & retention (P).
- **Checks not run** (no shell in this pass). Expected until the steward applies the graph and errors rows: `validate_catalog.py` and `validate_tools.py` fail on `mgmt:capability/team-risk-reporting` (no graph node) and the seven new codes; `generate_tools.py` and `generate_catalog_index.py` need a run in step 3.
