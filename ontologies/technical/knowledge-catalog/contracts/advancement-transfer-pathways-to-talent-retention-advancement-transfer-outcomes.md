---
id: tech:catalog/contract/advancement-transfer-pathways-to-talent-retention-advancement-transfer-outcomes
status: accepted
steward: tech:role/talent-pathway-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/advancement-transfer-pathways
  to: mgmt:subdomain/talent-retention
  carries: "advancement & transfer outcomes, including a persistent mentor shortfall"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [tech:subdomain/advancement-transfer-pathways, mgmt:subdomain/talent-retention]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, tech:catalog/capability/advancement-and-transfer-reporting, tech:catalog/specification/advancement-and-transfer-reporting, tech:catalog/contract/advancement-and-transfer-reporting, mgmt:catalog/contract/advancement-outcome-intake, tech:catalog/policy/transfer-needs-selection-by-the-receiving-team, mgmt:catalog/policy/published-roles-and-base-pay, "ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 5)", "ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 6)", "ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 17)", mgmt:catalog/contract/retention-risk-review]
---

# Advancement & transfer pathways to Talent retention, advancement and transfer outcomes: cross-domain contract

Promises the Management Team that an advancement or transfer outcome reaching Talent retention has been approved for reporting in the Technical Team, and leaves every decision about pay and reward to the Management Team.

## Context-map link realized

- Technical Team context map, section 4, Management Team: "Advancement & transfer pathways | advancement & transfer outcomes, including a persistent mentor shortfall | Out to the team" (`ontologies/technical/domain-models/context-map.md`).
- Management Team context map, Other Durion teams: "Technical Team | Talent retention | Advancement and transfer outcomes, a persistent mentor shortfall among them; role-changing outcomes of onboarding and capability assessment, by name | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The two maps both name the persistent mentor shortfall; the Management row also carries role-changing outcomes of onboarding and capability assessment, which this contract does not cover (open: which contract carries them). The front matter copies the owner's map. The Management map names the Technical Team and no subdomain; the sending subdomain is taken from the Technical map.

## Owner

Advancement & transfer pathways (Technical Team, Talent Development) owns the meaning of an advancement or transfer outcome as reported. Talent retention (Management Team, Human Resources) is its customer and owns what follows: intake and pay and reward decisions. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/advancement-and-transfer-reporting`. Receiving capability: `mgmt:capability/advancement-outcome-intake` (its contract's first input and precondition 1).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| An advancement or transfer outcome | That a named member has advanced, or has transferred to a team that selected the member; named because employment changes (Talent Development 5). *Proposed:* Open: whether it says which published role the member holds after it (open question 2) | yes; held in Advancement & transfer pathways and, once received, in Talent retention | *Proposed:* Once the Talent pathway steward has approved the report (reporting contract, guarantees 1 and 2); for a transfer, once the member's Technical Team TMLU is closed (reporting contract, guarantee 7) |
| *Proposed.* For a transfer: the team the member has moved to | Which team selected the member | no | With a transfer outcome. Open: whether it is part of the outcome (intake contract, second input) |
| Ready members long unselected | How many ready members have remained unselected for a long time; names nobody (Talent Development 5). A long time is 12 months (P-80); defined in tech-064 | no | With an approved report |
| A persistent mentor shortfall | That a mentor shortfall persists against the measure the Technical Team sets; names nobody (Talent Development 6) | no | With an approved report, once Mentor capacity monitoring has stated it |

Nothing else crosses: assessments, development plans, readiness findings and course records stay in the Technical Team's own record (Talent Development 5).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* A reporting point | When the Management Team expects a report (`tech:journey/advancement-and-transfer-reporting`, trigger: "A reporting point agreed with the Management Team") | no | Open: when reporting happens is not decided |
| *Proposed.* Nothing else is recorded as flowing back on this row | The row is one-way, into the Management Team | no | The Management Team's response to a ready member who stays unselected is noting the report, a suggestion, or action within the published pay rates (Human Resources 17). Open: whether anything comes back to the Technical Team (open question 4) |

## Permitted interactions

Kind of interface: an **agreed message** from the Technical Team to the Management Team. It is not an approval gate in either direction: the Technical Team asks no approval of an advancement or a transfer by reporting it, and a report obliges no team to select a member.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Advancement & transfer pathways | Report a named advancement or transfer outcome, and counts of ready members long unselected and of a persistent mentor shortfall, once the report is approved | Name a member for anything but an advancement or a transfer; send an assessment, plan, readiness finding or course record; *Proposed:* report on a compiled report alone; report a transfer no receiving team has selected (`tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`); decide or propose pay |
| Talent retention (Management Team) | Take a reported outcome into pay and reward decisions; ask for the report | Reopen or decide the advancement or the transfer at intake (intake contract, guarantee 2); require a team to select a member (Technical journey map: "no team can be required to select a member") |
| Either side | | Treat the report as a pay and reward decision: pay stays the published rate for the published role, decided in Talent retention (`mgmt:catalog/policy/published-roles-and-base-pay`) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Advancement or transfer outcome | Management | Draft; what it holds is not recorded there either |
| Ready member | Technical Team | |
| Member available for selection | Technical Team | |
| Long-unselected ready member | Technical Team | In the glossary (draft; its "a long time is not defined" predates P-80). A long time is 12 months (P-80, third open register) |
| Published role | Management | Whether an outcome names one is open |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* An outcome is expected and no approved report has been given | `tech.not-ready.outcome-report-not-approved` | Waits for, or asks for, the report; its own side raises `mgmt.not-ready.advancement-or-transfer-outcome-not-reported` |
| The Technical Team is asked through this link to decide pay, to have a reported member selected or moved, or to name a member for anything but an advancement or a transfer | `tech.declined.outside-advancement-and-transfer-reporting` | Pay is decided in Talent retention; the receiving team selects; other matters come as counts (Talent Development 5) |

## Links

- Capability contracts on each side: [`advancement-and-transfer-reporting.md`](advancement-and-transfer-reporting.md); Management Team: [`advancement-outcome-intake`](../../../management/knowledge-catalog/contracts/advancement-outcome-intake.md).
- Specifications: [`../specifications/advancement-and-transfer-reporting.feature`](../specifications/advancement-and-transfer-reporting.feature)
- Rules: [`../policies/transfer-needs-selection-by-the-receiving-team.md`](../policies/transfer-needs-selection-by-the-receiving-team.md); [`published-roles-and-base-pay`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md)
- Decisions: Technical domain map, Decisions from review, "Who decides a transfer?"; Technical steward survey, 7 December 2026, Talent Development 5 (what is named and what is counted) and 6 (a persistent mentor shortfall is reported).

## Open questions

1. *Closed (Talent Development 5):* named outcomes cross only for an advancement or a transfer; everything else crosses as counts. The Management side's `mgmt.undecided.individual-or-aggregate-outcome` is settled by the same decision and retired there (agreement given by `mgmt-human-resources`, open register 2, confirmation 16). No law is stated; no source in the RAG.
2. Whether an outcome says which published role the member holds after it, and whether a transfer or an advancement changes role and pay (intake entry, open question 2).
3. *Closed (P-80, The Board, third open register, 10 December 2026):* a long time unselected is 12 months; `tech.undecided.long-unselected-not-defined` is no longer raised on this link. The Management side's `retention-risk-review` files do not cite the code.
4. *Settled in part (Human Resources 17):* what the Management Team may do about a ready member who stays unselected is noting the report, a suggestion, or action within the published pay rates (`retention-risk-review` contract, guarantee 8). Still open: whether anything comes back to the Technical Team on this link (`retention-risk-review` entry, open question 3).
5. *Closed (Talent Development 6):* a persistent mentor shortfall crosses here, as a count; escalation follows only a failed consensus.
6. Whether Organizational well-being and people-risk reporting also receive the report; the row names Talent retention only.
