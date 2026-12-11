---
id: mgmt:domain-model/review/open-register-4/round-1/bss-people-enablement
status: draft
owner: People Enablement (Business Support Team)
---

# Fourth open register, round 1: bss-people-enablement

Rows that name `bss-people-enablement` in the README's T, P and R lists: three T rows (mgmt4-043, bss4-054, bss4-055). No P or R row names this agent. bss4-094 (E) is for the research librarian and is not answered here. pt4-041 names this agent only as "take part" in the Product Team register, not in the README list, so it is not answered; a note for it is under Cross-team conflicts.

## T rows

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
| --- | --- | --- | --- | --- |
| mgmt4-043 | Answer | **(a)** Give `mgmt:capability/member-selection` a tool design of its own, `ontologies/management/tools/operations/member-selection.yaml`, holding only two operations: `mgmt:operation/member-selection/request-screening` (output "Screening request" to `bss:subdomain/candidate-screening-support`; no candidate data) and `mgmt:operation/member-selection/request-training` (output "Request for training" to `bss:subdomain/people-practice-training-materials`; names only the members who ask). Each emits its own event: `mgmt:event/member-selection/screening-requested` and `mgmt:event/member-selection/training-requested`, mirroring the Product Team's `pt:event/member-selection-and-hiring/screening-requested` and `training-requested`. The file cites the slot's contract `mgmt:catalog/contract/common-member-selection` (precondition 3 and guarantee 2: screening is not a condition and never decides). Mode and provider stay the filler's (human-only, in-house); `ai_agent: none`; nobody approves the request. The binding entry's open question 2 then reads "carried through". People Enablement adds the two `consumes` entries in `preliminary-candidate-screening.yaml` and `hiring-and-interviewing-training.yaml` once the cross-domain contracts of bss4-014 are written. | bss3-028 says each team asks "from its own selection capability with its own events", so option (b) (another capability's operations) would go against the recorded decision. The Business Support filler `bss:capability/member-selection` already holds the same two operations in its own tool design, so a filler can have one. | `mgmt-team-management` (owner of the file); `bss-team-management` for consistency with `member-selection.yaml` |
| bss4-054 | Answer | **Yes.** Privacy & data protection emits `bss:event/data-protection-impact-checks/privacy-check-result-approved` from `bss:operation/data-protection-impact-checks/approve-privacy-check-result`. It carries only the partner, the result (passed or not passed) and the date, never the assessment's detail. People Enablement consumes it in `recruiting-partner-search.yaml` (`approve-partner-recommendation`, which also shows "not yet done" while no event has come) and in `recruiting-partner-engagement-support.yaml` (`record-signed-contract`). The `consumes` entries cite `bss:catalog/contract/data-protection-impact-checks`, read-only, as for the vendor check (see bss4-055). The Business Support context-map row already exists (Privacy & data protection to Recruiting partner sourcing, "privacy impact check result for a recruiting partner, a condition of engaging"), so no new row is needed. Then the third part of open question 3 in `recruiting-partner-search.md` ("no event carries the privacy impact check result") closes. | bss3-025 and guarantee 7 of `recruiting-partner-search` already require the team to receive both check results (passed, not passed or not yet done) in the same hand-back. Without an event, Recruiting partner sourcing cannot know the privacy result and cannot meet guarantee 7. | `bss-data-management-security` (emits the event; its tool design's note says no event is defined yet) |
| bss4-055 | Answer | **A.** Keep the `consumes` entries citing `bss:catalog/contract/vendor-security-requirements` (read-only). No new People Enablement to Security policy & risk contract. | bss3-024 names this contract for read-only use of the same event; the context-map row (Security policy & risk to Recruiting partner sourcing) already exists, and a second contract for one event would repeat the first. The same pattern is used for the privacy result in bss4-054. | `bss-data-management-security` (owner of the contract) |

## P rows

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
| --- | --- | --- | --- | --- |
| None | | No P row names `bss-people-enablement`. | | |

## R rows

| Id | Response | Answer, options or proposal | Reason | Needs agreement from |
| --- | --- | --- | --- | --- |
| None | | No R row names `bss-people-enablement`. | | |

## Cross-team conflicts

1. **Who names the request events for bss3-028.** The Technical register's row tech4-023 says the Technical operation or contract will be written "once People Enablement's side names its events". The recorded decision bss3-028 (Business Support `decisions-steward-survey.md`) and this agent's earlier notes (`open-register-3/apply-3/bss-people-enablement.md`, "Other domains' files") say each requesting team names its own events, as the Product Team did. Files: `open-register-4/register-technical.md` (tech4-023) and `ontologies/business-support/domain-models/decisions-steward-survey.md` (bss3-028). Not resolved here. What its answer changes: none of a journey's stages, a capability's owner or a specification's outcome; it only orders the work. Park it with tech4-023 and bss4-014 (W rows), or in the Technical Team domain map's open questions.
2. **pt4-041 (for information, not answered).** The Product Team register lists this agent as taking part in which Membership & hiring operation reads the recruiting-partner hand-back. From this side: the hand-back leaves `recruiting-partner-search.yaml` and carries the fitting partners, the sourcing advice and both check results (bss3-025). Which Product Team operation consumes it is `pt-management`'s choice. No conflict with that agent's files was found. What its answer changes: none; park it in the Product Team domain map's open questions if it is not settled in this round.
