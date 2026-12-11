---
id: tech:catalog/capability/advancement-and-transfer-reporting
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/advancement-and-transfer-reporting]
sources:
  - ontologies/technical/domain-models/domain-map.md (Talent Development; Advancement & transfer pathways; Decisions from review, "Who decides a transfer?")
  - ontologies/technical/domain-models/context-map.md (Management Team, "advancement & transfer outcomes")
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/role-map.md
  - ontologies/management/domain-models/domain-map.md (Human Resources, Talent retention)
  - ontologies/management/domain-models/context-map.md (Technical Team and Talent retention)
  - ontologies/management/domain-models/journey-map.md (Changing an employee's pay after advancement)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, role and journeys; none agreed)
  - tech:catalog/policy/transfer-needs-selection-by-the-receiving-team
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:catalog/contract/advancement-outcome-intake
  - tech:catalog/contract/transfer-candidate-availability
  - tech:catalog/contract/member-transfer-handover
  - tech:catalog/contract/mentor-capacity-monitoring
  - mgmt:rag/organizational-operating-model
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 5)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 6)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 6)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-059)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-063)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-064)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-055)
  - ontologies/management/domain-models/reviews/open-register-2/register-technical.md (tech2-056)
---

# Advancement and transfer reporting

Reports advancement and transfer outcomes to the Management Team, including members who are ready but have remained unselected for a long time, so the team is seen to be neither second-class nor a holding area. It reports; it decides no advancement, no transfer and no pay, and it requires no team to select anybody.

Decided 7 December 2026 (Technical steward survey): a report names members only where employment changes, that is for an advancement or a transfer, and gives counts otherwise (Talent Development 5); it also carries a persistent mentor shortfall that Mentor capacity monitoring states (Talent Development 6).

## Where it sits

Subdomain **Advancement & transfer pathways**, in the Technical Team's **Talent Development** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to the Management Team's **Human Resources** domain ("destination of advancement and transfer outcomes") and to its **Talent retention** subdomain ("use of the outcomes in pay and reward decisions"). The context maps carry it: Technical context map, Management Team, "Advancement & transfer pathways | advancement & transfer outcomes | Out to the team"; Management context map, "Technical Team | Talent retention | Advancement and transfer outcomes | Into the Management Team". The report is received in [Advancement outcome intake](../../../management/knowledge-catalog/capabilities/advancement-outcome-intake.md) (Management Team, draft).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Talent pathway steward (`tech:role/talent-pathway-steward`), who approves each report (graph mode reason).
- **Contributing:** none in the graph.
- **On the receiving side:** Reward and retention specialist (`mgmt:role/reward-and-retention-specialist`); in `tech:journey/advancement-and-transfer-reporting`, stage 3, also the Well-being and safety coordinator (`mgmt:role/well-being-and-safety-coordinator`).
- **In `tech:journey/mentor-capacity`, stage 5,** "Report of a persistent shortfall to the Management Team": the Talent pathway steward and the Consensus facilitator (`tech:role/consensus-facilitator`). The stage also uses Escalation to management (`tech:capability/escalation-to-management`, Team Management); decided that escalation follows only a failed consensus, not a persistent shortfall as such (Talent Development 6).

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**, secondary mode deterministic; provider **in-house**. Reason given there: "Outcome figures and long-unselected members can be compiled automatically; a role approves the report because it concerns individuals."

## Starts when

- The Technical Team has decided a member's advancement by consensus (`tech:journey/member-advancement`, stages 2 and 3; Talent Development 1).
- A receiving team has selected a member, the member has moved with a handover, and the member's Technical Team TMLU has been closed in Responsibilities & TMLUs (`tech:journey/transfer-to-product-team` and `tech:journey/transfer-to-business-support`, stage 7, "Report of the transfer outcome"; Talent Development 4).
- A member found ready has remained unselected for a long time (`tech:journey/unselected-ready-member`, stages 1 and 5).
- A reporting point agreed with the Management Team is reached (`tech:journey/advancement-and-transfer-reporting`, trigger). When that is, is not decided (gap, stage 1).
- Mentor capacity monitoring has stated that a mentor shortfall persists against the measure the team sets (`tech:journey/mentor-capacity`, stage 5; Talent Development 6).

## Ends when

The Talent pathway steward has approved the report and it has been sent to the Management Team (graph description and mode reason; `tech:journey/advancement-and-transfer-reporting`, outcome). The journey ends when the report is sent (Talent Development 5); what the Management Team does with it is its own work: intake, pay and reward decisions, people-risk reporting.

## Exceptions

Settled by a recorded decision or a catalog rule:

- **A compiled report reports nothing until the Talent pathway steward approves it** (graph mode; candidate).
- **Reporting decides no transfer and requires no selection.** A member moves only when a Product Team or the Business Support Team selects the member ([policy](../policies/transfer-needs-selection-by-the-receiving-team.md)); reporting a member as ready and unselected changes nothing about that.
- **Reporting decides no pay.** Pay and reward decisions sit in Talent retention, at the published rate for the published role ([Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md), Management Team, draft).
- **Names only where employment changes.** An advancement or a transfer outcome is reported about the named member; everything else (ready members long unselected, a persistent mentor shortfall) is reported in counts and names nobody. Assessments, plans, readiness findings and course records stay in the Technical Team's own record and are not reported (Talent Development 5).
- **An advancement outcome exists only on the team's consensus.** The Technical Team decides each advancement by consensus; the Management Team is informed by this report (Talent Development 1).
- **A transfer is reported only once the TMLU is closed.** On a transfer out, the member's Technical Team TMLU ends and its record stays closed in Responsibilities & TMLUs; closing finishes before the outcome is reported (Talent Development 4).
- **A transfer to the Business Support Team stands without an agreed first TMLU there.** If the member and the Business Support Team have not yet agreed the member's first TMLU, the transfer is still reported, with that TMLU marked pending (Business Support steward survey, Team Management 6).
- **A persistent mentor shortfall is reported, not escalated.** Mentor capacity monitoring states whether a shortfall persists against the measure the team sets, and this capability carries it to the Management Team; escalation follows only a failed consensus (Talent Development 6).

- **Agreed criteria are reported** (tech-063, Board choice, Option B). The report also tells the Management Team of agreed advancement criteria, with no member names, and is also sent to Talent acquisition's role and pay frameworks. Readiness review no longer feeds `mgmt:journey/pay-change-after-advancement` stage 1: a readiness finding never crosses.
- **A request about the role and pay framework travels in the next report** (tech-059, Board choice, Option B), when criteria do not match the published framework; a request for a missing role also goes to Talent acquisition and the Management Team decides.
- **The second destination has its own event and contract** (open register 2, tech2-056). Agreed criteria and a request about the framework reach Talent acquisition on the event `tech:event/advancement-and-transfer-reporting/advancement-criteria-reported`, under the cross-domain contract [Advancement & transfer pathways to Talent acquisition, agreed advancement criteria](../contracts/advancement-transfer-pathways-to-talent-acquisition-agreed-advancement-criteria.md) (draft); the context-map row is proposed and not yet drawn.
- **Agreed criteria come before the next report** (open register 2, tech2-055): Advancement criteria definition `precedes` this capability. Order only: a report also runs for transfers with no new criteria.
- **A ready member left unselected for long** is a member whose readiness finding still stands (not lapsed), who is listed as available in Transfer candidate availability, and whom no team has selected for the whole of the set period; reported as a count, not by name (tech-064). The period is 12 months, the same period after which a readiness finding lapses (P-80, third open register, 10 December 2026; draft policy content).

Not settled; each is an open question:

- The period that makes a wait "a long time" (Open questions 2).
- A member objects to being reported as ready and unselected (Open questions 7).

## Rules it depends on

- [A transfer needs selection by the receiving team](../policies/transfer-needs-selection-by-the-receiving-team.md) (Technical Team, draft): a transfer outcome exists only because a team selected the member.
- [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (Management Team, draft): whatever pay follows a reported outcome is decided elsewhere.
- The safeguard the capability serves, "sufficient experienced mentors in the Technical Team, with clear advancement and transfer criteria, to prevent it becoming a second-class team or a permanent holding area", is a *proposed* safeguard in the operating model (evidence, not policy), repeated in the Technical domain map (Talent Development). It has no catalog entry and does not itself require a report.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded; no catalog entry. It governs the outcome once received.
- What a report names and what it counts, that a persistent mentor shortfall is reported here, and the order of TMLU closing and reporting are recorded decisions (Technical steward survey, Talent Development 4, 5 and 6). No policy was written; when reporting happens is not stated anywhere.

## Used by

- `tech:journey/mentor-capacity`, "Keeping enough experienced mentors", stage 5, Report of a persistent shortfall to the Management Team.
- `tech:journey/transfer-to-product-team`, "Transferring a member to a Product Team", stage 7, Report of the transfer outcome.
- The specification and contract are written for these two journeys.
- Also, in the graphs, not taken through phase 5: `tech:journey/transfer-to-business-support` (stage 7), `tech:journey/member-advancement` (stage 3), `tech:journey/unselected-ready-member` (stages 1 and 5), `tech:journey/advancement-and-transfer-reporting` (stages 1 and 2) and `mgmt:journey/pay-change-after-advancement` (stage 1).

## Specification

[`../specifications/advancement-and-transfer-reporting.feature`](../specifications/advancement-and-transfer-reporting.feature)

## Contract

[`../contracts/advancement-and-transfer-reporting.md`](../contracts/advancement-and-transfer-reporting.md) (draft). Cross-domain: [`../contracts/advancement-transfer-pathways-to-talent-retention-advancement-transfer-outcomes.md`](../contracts/advancement-transfer-pathways-to-talent-retention-advancement-transfer-outcomes.md) (draft).

## Personal data

That a member has advanced, has transferred, or is ready and unselected is a fact about an identifiable member. It is held where the work sits, in Advancement & transfer pathways, and never in this repository. Decided (Talent Development 5): only an advancement or a transfer, where employment changes, crosses to Talent retention about a named member; ready members long unselected and a persistent mentor shortfall cross as counts. This reconciles the graph's mode reason ("concerns individuals") with the reporting journey's "aggregate report". Needs agreement from `mgmt-human-resources` and `bss-data-management-security`.

No law is stated here. Which rules bear on passing an employee's development and readiness information between teams of one employer (US federal law first, then the states involved, which are not listed; Canada differs federally and by province) has no source in the RAG.

## Open questions

1. *Closed (Talent Development 5):* named for an advancement or a transfer, where employment changes; counts otherwise.
2. *Closed (tech-064; P-80, third open register):* what a long-unselected ready member is, is decided (see Exceptions), and the period is 12 months. The gap at stage 1 of `tech:journey/unselected-ready-member` can be removed (for the Technical steward). Settled (The Board, K-22, 10 December 2026): a finding renewed before it lapses counts as current, so the 12-month wait can pass.
3. *Closed (Talent Development 1):* the Technical Team decides an advancement by consensus; the outcome exists once that consensus is recorded.
4. *Closed (Talent Development 6):* a persistent mentor shortfall is reported here, as Mentor capacity monitoring states it against the measure the team sets; escalation follows only a failed consensus. The context-map row "advancement & transfer outcomes" does not yet name the shortfall. Needs agreement from `tech-team-management`.
5. **When reporting happens:** on each outcome, at a reporting point, or both (gap, `tech:journey/advancement-and-transfer-reporting`, stage 1).
6. **What a transfer outcome holds:** whether it says the member's role and pay change, and how the Management Team records the change of team (gap, `tech:journey/transfer-to-product-team`, stage 7; `mgmt:catalog/capability/advancement-outcome-intake`, open questions 2 and 4). Decided that the named transfer outcome is what reaches the Management Team's transfer journey, before Advancement outcome intake (Talent Development 5).
7. **The member's say** in being reported as ready and unselected, and whether the member sees the report.
8. **What the Management Team may then do** about a ready member who stays unselected is not decided; no team can be required to select a member (gap, `tech:journey/unselected-ready-member`, stage 5).
9. **Other destinations.** The reporting journey's stage 3 names the Well-being and safety coordinator and people-risk reporting; the context-map row names Talent retention only.
10. **What `mgmt:journey/pay-change-after-advancement`, stage 1, asks of this capability** beyond the report that intake receives is not recorded.
11. **Who holds the Talent pathway steward role.** *Closed (R-09, The Board, fifth open register, 11 December 2026):* holding the Talent pathway steward role is a responsibility given to a member in their TMLU after the team's consensus; the TMLU steward (`tech:role/tmlu-steward`) is accountable and the Consensus facilitator (`tech:role/consensus-facilitator`) convenes that consensus. Who may hold it (for example, whether the holder must be an experienced mentor) is policy content no source sets.
