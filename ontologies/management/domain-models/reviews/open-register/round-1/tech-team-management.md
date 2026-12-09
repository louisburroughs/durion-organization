---
id: mgmt:domain-model/review/open-register/round-1/tech-team-management
status: draft
owner: Technical Team
---

# Open register, round 1: tech-team-management

Items: every row of kind T in the four registers that names `tech-team-management` in "Owning agent(s)" or "Note" (9 rows: tech-065 to tech-070, mgmt-062, mgmt-063, pt-039). Answered alone, without the other agents' answers. Invented material is marked Proposal. Everything here is a proposal until The Board's answer is recorded.

| Id | Response | The answer, the decision, or the kind | Reason and sources |
| --- | --- | --- | --- |
| tech-065 | Answer | No. A replanning within the cycle needs the agreement of the members whose commitments change (through `tech:capability/responsibility-allocation`), not whole-team consensus. Whole-team consensus stays for the cycle's work plan itself (precondition 3 of `team-work-planning`) and for any dispute over a replanning. | Same pattern as Team Management 1 (agreement of those affected, whole-team consensus only for a dispute), `ontologies/technical/domain-models/decisions-steward-survey.md`. `survey-knock-on/tech-team-management.md` already has precondition 4 (a replanning requires reallocation). Proposal for the wording only. |
| tech-066 | Answer | Proposal: when the outcome of an escalation has returned a matter and the team still cannot agree, the team agrees nothing and the matter stays as it was (no action on it is taken); the team sends it to The Board with each member's position. Business Support's facilitation may be asked again before that, but no second escalation to Governance is made. Applies to every matter, as the hiring route does. | Principle 10 (no tie-breaker inside the team); the escalation outcome only returns the matter and the team must agree itself (Team Management 3 and `conflicts/OUTCOME.md`); the same last step is used by the agent teams (CLAUDE.md, "Agents, skills and the invention rule"). Needs agreement from `bss-coaching-advice` and `mgmt-strategy-governance`. For the Management Team's own matters the route differs (CEO or CTO); that is `mgmt-team-management`'s. |
| tech-067 | Answer | Confirm "the team's own record" for a match and a cover arrangement. The capabilities keep their homes: `commitment-matching` runs in Project management (Team Management 5); `responsibility-cover-planning` sits in Responsibilities & TMLUs (cover in a long absence). No subdomain holds a separate record. | Domain-map subdomain table for Team Management; Conflict 9 and Team Management 4, 5 rows of `decisions-steward-survey.md`. The member's agreement is the approval, so the record belongs to the team and the member, not to a subdomain. |
| tech-068 | Answer | Yes. The team agrees its risk report by consensus before it is given, one approved report per cycle; where there is no risk the agreed report says so. The rule's "the team's own rules" is read as the Technical Team's consensus. | Principle 10; `team-risk-reporting` guarantee 8 as applied in pass 2 (one approved report per cycle). Needs agreement from `mgmt-risk-compliance`. |
| tech-069 | Answer | `tech:capability/team-work-planning` `triggers` `tech:capability/commitment-matching`. | Team Management 5: matching runs after every replanning, automatically, which is a trigger and not an ordering. Graph row is "not applied" in `survey-knock-on/tech-team-management.md`. |
| tech-070 | Answer | Realization of `tech:capability/placed-person-admission`: build, as part of the team register Durion builds, in the same application as the other Membership & hiring capabilities. | The five Technical additions already sit in that application (CLAUDE.md, Known gaps); the capability is human-only and holds the team's own decline record. Needs agreement from `tech-architecture-standards` (Component sourcing), which may choose otherwise. |
| mgmt-062 | Stand aside | The graph has no field for a return path; whether a new edge or property type is added is for `mgmt-human-resources` and Standards. From the Technical side no new type is needed: the return is already carried by `tech:capability/placed-person-admission` `triggers` `mgmt:capability/technical-team-placement` and by the stage text. No objection if Management adds nothing. | `leftovers/apply/tech-team-management.md` (L1 edges); a new type needs The Board's go-ahead (`ontologies/_schemas/README.md`). |
| mgmt-063 | Answer | Keep the Technical edge `triggers` (admission to placement, a decline returns the uncompleted placement). Management may keep its own `relates_to` or draw its own typed edge; Technical needs neither changed. | `leftovers/OUTCOME.md` L1, applied in `leftovers/apply/tech-team-management.md`. The edge type on Management's side is `mgmt-human-resources`'s. |
| pt-039 | Answer | For the Technical Team: the operation's approval is the member's own agreement (and the covering member's), recorded by the recording role; the mode stays AI-led, human-approved because the AI proposes and a human (the member) approves. The approval block names the agreement as the approval, not a role id. A missing role id for "a team member as such" is a role question (R), parked in Management open question 7. | Conflict 9 row of `decisions-steward-survey.md`; `survey-knock-on/tech-team-management.md` (approve-commitment-match no longer open). The Product Team's own design is `pt-management`'s. |

## Count

9 items answered: 8 Answer, 1 Stand aside, 0 Already settled, 0 Not a team question.

## Cross-team conflicts

- pt-039 and Conflict 9: the Technical Team's design (the member's agreement is the approval) differs from the Product Team's, where `pt-finance` carries Finance 7 and keeps the accountable role's approval for matching (`survey-knock-on/tech-team-management.md`, "Other domains' files", TM4). Not resolved here.
- tech-066: `mgmt-team-management` has a different last step for the Management Team's own matters (CEO or CTO), so a shared wording must name that difference.
