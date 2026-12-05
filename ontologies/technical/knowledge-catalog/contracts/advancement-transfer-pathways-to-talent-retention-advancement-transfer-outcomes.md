---
id: tech:catalog/contract/advancement-transfer-pathways-to-talent-retention-advancement-transfer-outcomes
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/advancement-transfer-pathways
  to: mgmt:subdomain/talent-retention
  carries: "advancement & transfer outcomes"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [tech:subdomain/advancement-transfer-pathways, mgmt:subdomain/talent-retention]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, tech:catalog/capability/advancement-and-transfer-reporting, tech:catalog/specification/advancement-and-transfer-reporting, tech:catalog/contract/advancement-and-transfer-reporting, mgmt:catalog/contract/advancement-outcome-intake, tech:catalog/policy/transfer-needs-selection-by-the-receiving-team, mgmt:catalog/policy/published-roles-and-base-pay]
---

# Advancement & transfer pathways to Talent retention, advancement and transfer outcomes: cross-domain contract

Promises the Management Team that an advancement or transfer outcome reaching Talent retention has been approved for reporting in the Technical Team, and leaves every decision about pay and reward to the Management Team.

## Context-map link realized

- Technical Team context map, section 4, Management Team: "Advancement & transfer pathways | advancement & transfer outcomes | Out to the team" (`ontologies/technical/domain-models/context-map.md`).
- Management Team context map, Other Durion teams: "Technical Team | Talent retention | Advancement and transfer outcomes | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The two maps differ only in "&" against "and" and in capitals; both are quoted and the front matter copies the owner's map. The Management map names the Technical Team and no subdomain; the sending subdomain is taken from the Technical map.

## Owner

Advancement & transfer pathways (Technical Team, Talent Development) owns the meaning of an advancement or transfer outcome as reported. Talent retention (Management Team, Human Resources) is its customer and owns what follows: intake and pay and reward decisions. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/advancement-and-transfer-reporting`. Receiving capability: `mgmt:capability/advancement-outcome-intake` (its contract's first input and precondition 1).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| An advancement or transfer outcome | That a member has advanced, or has transferred to a team that selected the member. Open: whether about a named member or in aggregate, and whether it says which published role the member holds after it (open questions 1 and 2) | yes, when it is about a member; held in Advancement & transfer pathways and, once received, in Talent retention | Once the Talent pathway steward has approved the report (reporting contract, guarantees 1 and 2) |
| For a transfer: the team the member has moved to | Which team selected the member | no | With a transfer outcome. Open: whether it is part of the outcome (intake contract, second input) |
| Ready members long unselected | That ready members have remained unselected for a long time. Open: named or counted; what a long time is (open questions 1 and 3) | Open | With an approved report, once a measure of a long time is set |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| A reporting point | When the Management Team expects a report (`tech:journey/advancement-and-transfer-reporting`, trigger: "A reporting point agreed with the Management Team") | no | Open: when reporting happens is not decided |
| Nothing else is recorded as flowing back on this row | The row is one-way, into the Management Team | no | Open: what the Management Team may do about a ready member who stays unselected, and whether it tells the Technical Team (open question 4) |

## Permitted interactions

Kind of interface: an **agreed message** from the Technical Team to the Management Team. It is not an approval gate in either direction: the Technical Team asks no approval of an advancement or a transfer by reporting it, and a report obliges no team to select a member.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Advancement & transfer pathways | Report an advancement or transfer outcome, and ready members long unselected, once the report is approved | Report on a compiled report alone; report a transfer no receiving team has selected (`tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`); decide or propose pay |
| Talent retention (Management Team) | Take a reported outcome into pay and reward decisions; ask for the report | Reopen or decide the advancement or the transfer at intake (intake contract, guarantee 2); require a team to select a member (Technical journey map: "no team can be required to select a member") |
| Either side | | Treat the report as a pay and reward decision: pay stays the published rate for the published role, decided in Talent retention (`mgmt:catalog/policy/published-roles-and-base-pay`) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Advancement or transfer outcome | Management | Draft; what it holds is not recorded there either |
| Ready member | Technical Team | |
| Member available for selection | Technical Team | |
| Long-unselected ready member | Technical Team | Proposed term; not yet in the glossary. What a long time is, is open |
| Published role | Management | Whether an outcome names one is open |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| An outcome is expected and no approved report has been given | `tech.not-ready.outcome-report-not-approved` | Waits for, or asks for, the report; its own side raises `mgmt.not-ready.advancement-or-transfer-outcome-not-reported` |
| An outcome about a named member is asked for and no rule says whether it crosses individually or in aggregate | `tech.undecided.outcome-report-individual-or-aggregate` | Either side stops and raises the open question; the Management side's code is `mgmt.undecided.individual-or-aggregate-outcome` |
| The Technical Team is asked through this link to decide pay, or to have a reported member selected or moved | `tech.declined.outside-advancement-and-transfer-reporting` | Pay is decided in Talent retention; the receiving team selects |
| Long-unselected members are asked for and no measure of a long time has been set | `tech.undecided.long-unselected-not-defined` | Stops and raises the open question |

## Links

- Capability contracts on each side: [`advancement-and-transfer-reporting.md`](advancement-and-transfer-reporting.md); Management Team: [`advancement-outcome-intake`](../../../management/knowledge-catalog/contracts/advancement-outcome-intake.md).
- Specifications: [`../specifications/advancement-and-transfer-reporting.feature`](../specifications/advancement-and-transfer-reporting.feature)
- Rules: [`../policies/transfer-needs-selection-by-the-receiving-team.md`](../policies/transfer-needs-selection-by-the-receiving-team.md); [`published-roles-and-base-pay`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md)
- Decisions: Technical domain map, Decisions from review, "Who decides a transfer?". None recorded on what the link carries.

## Open questions

1. Individual or aggregate: which crosses, and for which use (reporting entry, open question 1; intake entry, open question 3). "Personal data stays inside this domain" (Management domain map, Human Resources) governs the outcome once received; nothing governs the crossing. No law is stated; no source in the RAG.
2. Whether an outcome says which published role the member holds after it, and whether a transfer or an advancement changes role and pay (intake entry, open question 2).
3. What a long time unselected is, and who sets it.
4. What the Management Team may do about a ready member who stays unselected, and whether anything comes back on this link.
5. Whether a persistent mentor shortfall crosses here, on another row, or by escalation (reporting entry, open question 4). This contract does not carry it.
6. Whether Organizational well-being and people-risk reporting also receive the report; the row names Talent retention only.
7. Needs agreement from `mgmt-human-resources`: the Management side is stated only as its context map and its intake contract state it.
