---
id: mgmt:domain-model/review/open-register/apply/tech-team-management
status: draft
owner: Technical Team
---

# Open register apply: notes of tech-team-management

Items checked: FINAL-SET rows tech-065, tech-066, tech-067, tech-068, tech-069, tech-070, pt-039, bss-065, bss-118, mgmt-099; W rows tech-019, tech-024, tech-029, tech-032. P, R and E items were not touched (tech-082, tech-083, tech-098 stay open). The item id is the first column. Every catalog entry changed has `- ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (<item id>)` (tech-019: `register-technical.md`) in its sources.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| tech-065 | `ontologies/technical/knowledge-catalog/capabilities/team-work-planning.md` | A replanning within the cycle needs the agreement of the members whose commitments change (through Responsibility allocation), not whole-team consensus; whole-team consensus stays for the cycle's plan and for a dispute. Open question 1 closed. |
| tech-065 | `ontologies/technical/knowledge-catalog/contracts/team-work-planning.md` | Precondition 3 widened; the `tech.undecided.work-plan-agreement-not-defined` row replaced by a "no code defined" row for a member who has not agreed; open question 1 closed. |
| tech-065 | `ontologies/technical/knowledge-catalog/specifications/team-work-planning.feature` | Two scenarios added (a replanning needs the agreement of the members whose commitments change; a dispute goes to the whole team's consensus); header comment updated. |
| tech-065 | `ontologies/technical/tools/operations/team-work-planning.yaml` | Code removed from `record-work-plan`; notes and open note reworded. |
| tech-065 | `ontologies/technical/knowledge-catalog/contracts/work-coordination.md` | The "whether a plan needs consensus is undecided" text and the citation of the code replaced by the decision. |
| tech-069 | `ontologies/technical/knowledge-catalog/capabilities/team-work-planning.md`, `contracts/team-work-planning.md`, `contracts/commitment-matching.md` | Edge `team-work-planning` triggers `commitment-matching` stated in the entry and in both contracts' Related capabilities tables. |
| tech-067 | `ontologies/technical/knowledge-catalog/contracts/commitment-matching.md`, `capabilities/commitment-matching.md`, `tools/operations/commitment-matching.yaml` | A match is "the team's own record"; no subdomain holds a separate record; `commitment-matching` stays in Project management. Contract open question 6 and entry open question 7 narrowed to retention only. |
| tech-067 | `ontologies/technical/knowledge-catalog/capabilities/responsibility-cover-planning.md` | A cover arrangement is "the team's own record"; the capability keeps its home in Responsibilities & TMLUs. |
| pt-039 | `contracts/commitment-matching.md`, `capabilities/commitment-matching.md`, `tools/operations/commitment-matching.yaml` | The approval of `approve-commitment-match` is the agreement of the member whose commitment it is (and the covering member's), stated as "the member concerned" with no role id; mode stays ai-led-human-approved. The tool design keeps `tech:role/work-coordinator` as `approver_role` (the validator needs a role id), marked as the candidate recording role only. |
| tech-068 | `capabilities/team-risk-reporting.md`, `contracts/team-risk-reporting.md`, `specifications/team-risk-reporting.feature`, `tools/operations/team-risk-reporting.yaml` | The team agrees its risk report by consensus before it is sent to Enterprise risk, one approved report per cycle ("the team's own rules" read as the Technical Team's consensus). Precondition 4 and one scenario added; error row `tech.undecided.team-risk-report-agreement-not-defined` replaced by `tech.not-ready.team-risk-report-not-agreed` (new); open question 4 closed. `approve-team-risk-report` lists preconditions 1 to 4 and the new code. |
| tech-066 | `capabilities/consensus-decision-making.md`, `capabilities/escalation-to-management.md`, `contracts/escalation-to-management.md`, `specifications/escalation-to-management.feature`, `tools/operations/escalation-to-management.yaml` | No second escalation to Governance: if the team still cannot agree after an escalation returns a matter, nothing is decided for the team, the status quo stands, and the team sends the matter to The Board with each member's position; facilitation may be offered again; for every matter. Guarantee 10 and one scenario added; open questions closed. |
| tech-066 | `capabilities/hiring-within-corporate-procedures.md`, `capabilities/member-selection.md`, `contracts/consensus-decisions-escalation-to-governance-hiring-decisions-escalated.md` | The "what happens if the team still cannot reach consensus" points closed by the same decision. |
| tech-070 | `tools/operations/placed-person-admission.yaml`, `capabilities/placed-person-admission.md`, `contracts/placed-person-admission.md` | Realization `build`, in the team register Durion builds, in the same application as the other Membership & hiring capabilities (confirmed; still a proposal until the realization is decided). |
| tech-019 | `ontologies/technical/knowledge-catalog/contracts/membership-hiring-to-talent-acquisition-declined-placement.md` (new) | Cross-domain contract for the decline's crossing from Membership & hiring to Talent acquisition (draft, written to the proposed template). `placed-person-admission` contract open question 2 closed and its Links point to it. |
| tech-032 | `ontologies/technical/tools/permissions.yaml` | 12 descriptions written from the operations' purposes and marked `described: true` (the three `placed-person-admission` permissions; nine for the agent and tooling capabilities named in the register). |
| tech-032 | `ontologies/technical/tools/access-capabilities.yaml` | 8 labels and descriptions written and marked `described: true` (`placed-person-admission` and seven others). All 20 TODO warnings are cleared; `generate_tools.py` was not run (no shell). |
| tech-024 | none | Already carried: the contract `conduct-and-conflict-of-interest-application` already says `tech.undecided.interest-identified-not-declared` is no longer used here. Nothing to change in my files. |

## Graph changes needed

| Item | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| tech-069 | Technical | Replace the edge between `tech:capability/team-work-planning` and `tech:capability/commitment-matching` with `tech:capability/team-work-planning` `triggers` `tech:capability/commitment-matching` (type `triggers`; the graph held `precedes`, with basis "journey-map.md (team-work-planning-cycle); tech.undecided.work-plan-agreement-not-defined" at about line 22673 of graph.yaml: reword the basis to cite FINAL-SET.md (tech-069)). |
| tech-065 | Technical | Reword the `basis` of the edge in `graph.yaml` (about line 22673) which cites `tech.undecided.work-plan-agreement-not-defined`, so no file cites the code. |

## Error codes needed

| Item | Team | Code | Meaning |
| --- | --- | --- | --- |
| tech-068 | Technical | `tech.not-ready.team-risk-report-not-agreed` (new) | A team risk report is to be sent to Enterprise risk and the team has not agreed it by consensus; nothing is reported. Used by `team-risk-reporting` (contract and tool design). |
| tech-068 | Technical | `tech.undecided.team-risk-report-agreement-not-defined` (retire) | Retire by the mgmt-099 rule once no contract or tool design uses it (neither does now; the competency question or review notes citing it are flagged for retest); keep the row marked retired, replaced by `tech.not-ready.team-risk-report-not-agreed`. |
| tech-065 | Technical | `tech.undecided.work-plan-agreement-not-defined` (retire) | Retire by the mgmt-099 rule: no contract or tool design now uses it (one competency question, `competency-questions.md` line 307, one review note and one graph edge basis still cite it; flag the question for retest). Keep the row, marked retired with FINAL-SET.md (tech-065) cited; no replacement code (the decision defines none). |
| tech-029 | Technical | `tech.not-found.no-team-risk-to-report` (reword) | Reword the meaning to match Risk & Compliance 5 as applied: a "no risk" report is given for a cycle; the contract no longer raises the code for a cycle's report (the contract row already says so). |
| mgmt-099 | Technical | the rule | Technical vocabulary: retired codes keep their rows, marked retired with the deciding record and the replacing code; the competency question that cites a retired code is flagged for retest (steward). |

## Context-map links implied

| Item | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| bss-065 | Business Support, Coaching & Advice (TMLU facilitation) | Technical Team, Responsibilities & TMLUs (Team Management domain) | Advice on TMLU facilitation, advice only and no approval | customer-supplier; the Technical side names Responsibilities & TMLUs, not "own Team management subdomain" (my round 2 condition); draw in both maps and diagrams |
| tech-019 | Technical, Membership & hiring | Management, Talent acquisition | A declined placement | Row exists (Technical map line 224; Management map line 355); no change, the new cross-domain contract realizes it |

## Domain map

| Item | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| tech-065 | Technical | Close the open point on whether a replanning within the cycle needs consensus, citing FINAL-SET.md (tech-065). |
| tech-066 | Technical | Close the open point on what happens if the team still cannot agree after an escalation returns a matter: no second escalation, status quo stands, matter to The Board; applies to every matter. |
| tech-067 | Technical | Close the open point on which subdomain records a match and a cover arrangement: "the team's own record". |
| tech-068 | Technical | Close the open point on whether the team agrees its risk report by consensus first (yes). |
| tech-069 | Technical | None needed beyond the edge. |
| tech-070 | Technical | Note placed-person-admission realization as build in the team register. |
| mgmt-099 | Technical | Add the vocabulary rule for retired codes to the open points (Management steward does the single grouped entry). |
| pt-039 | Technical | The role id for "a team member as such" stays parked under Management open question 7 (R row tech-098). |

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| tech-020 | `tech-talent-development` | `ontologies/technical/knowledge-catalog/specifications/commitment-matching.feature` (line 54), `responsibility-allocation.feature` (63), `tmlu-negotiation.feature` (65) | Reword "the Management Team has proposed a person's placement" to "the role holder has decided the placement" (W row names `tech-talent-development` first; these three files are in Project management and Responsibilities & TMLUs, mine by subdomain, so the owner's agreement is to be confirmed; not changed here). |
| tech-032 | `tech-ai-agent-engineering`, `tech-delivery-practices-tooling` | `permissions.yaml`, `access-capabilities.yaml` | Descriptions written by me for their capabilities, drawn from the operations' purposes; they may reword. |
| pt-039 | `pt-management` | Product Team `commitment-matching` tool design | Same decision there (the member concerned, no role id). |
| bss-118 | `bss-team-management` | `ontologies/technical/knowledge-catalog/capabilities/tmlu-review.md`, `tmlu-negotiation.md` | The decision is Business Support's own Team Management 7 and was carried in its files; whether the Technical Team's TMLU review and negotiation take the same consensus-and-mediation rule is not stated in FINAL-SET. Not applied. |
| tech-066 | `mgmt-team-management` | `mgmt:capability/common-consensus-decision-making` (contract open question 12) | The slot's open question on a team that still cannot agree after an escalation: the Technical Team's answer is closed here; the slot's own wording is the Management catalog's. |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| tech-069 | The graph is the steward's; the edge is listed above. |
| tech-032 | `generate_tools.py` not run (no shell); `lexicon.yaml` needs reassembling and `validate_tools.py` to confirm zero TODO warnings. |
| tech-019 | The Management placement contract may carry the crossing instead (register option); both are drafts, and a cross-reference from `mgmt:catalog/contract/technical-team-placement` is the Management agents' to add. |
| tech-070 | The realization is a proposal, not a decision to build. |
| tech-024, tech-029 | tech-024 already carried; tech-029's `errors.md` text is the steward's. |
| tech-082, tech-083, tech-098 | P and R items: not answered. The `placed-person-admission` and `commitment-matching` entries still say the limit, retention and recording role are open. |
| tech-066 | No operation records the matter being sent to The Board; no tool design written for it. The Board's answer is not an operation of the team. |
