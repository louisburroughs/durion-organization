---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/leftovers/apply/pt-management
status: draft
owner: pt-management (Product Team, Management)
---

# Leftovers, apply: pt-management (L3)

L3 gives pt-management the new capability `pt:capability/team-risk-reporting`. It was written on the model of `bss:capability/team-risk-reporting` (and the Technical Team's, which already carries Risk & Compliance 5). Nothing was invented beyond the decision: the inputs are the ones L3 and open point 2 name, plus the key-person dependency and continuity input of Risk & Compliance 5. The checks were not run (no shell).

## Changed

| Point | File | What changed |
|---|---|---|
| L3 | `ontologies/product-team/knowledge-catalog/capabilities/team-risk-reporting.md` | New entry (draft, steward TBD) |
| L3 | `ontologies/product-team/knowledge-catalog/specifications/team-risk-reporting.feature` | New specification, 8 scenarios |
| L3 | `ontologies/product-team/knowledge-catalog/contracts/team-risk-reporting.md` | New capability contract: 5 inputs, 3 outputs, 3 preconditions, 8 guarantees, 8 new error codes |
| L3 | `ontologies/product-team/tools/operations/team-risk-reporting.yaml` | New tool design: 5 operations (2 queries, 3 commands: propose, approve, hand-over; every command has `approval` before effect, approver `pt:role/work-coordinator`), mode `ai-led-human-approved`, provider `in-house`, realization `buy` (proposed, not reviewed by Component sourcing) |

The entry says what the Management and Finance notes asked: event-driven reports keep their own routes; the report's cycle and content are Enterprise risk's policy content; Financial risk reporting and the vendor capabilities are inputs, not the assembler.

## Graph changes needed

Team graph: `ontologies/product-team/knowledge-graph/graph.yaml`. Format as the existing Product Team capability nodes.

| Point | Team graph | Change |
|---|---|---|
| L3 | product-team | **Add node** `id: pt:capability/team-risk-reporting`, `type: Capability`, `label: "Team risk reporting"`, `description: "Assembling the team's one risk report for each cycle ('no risk' when there is none), agreeing it by the team's consensus and sending it to the Management Team's Enterprise risk register."`, `props: {status: candidate, basis: proposal, mode: ai-led-human-approved, provider: in-house, mode_reason: "AI can gather the team's financial, vendor and key-person risks and draft the report; the team agrees it by consensus before anything goes to Enterprise risk."}`, `sources: ["pt:catalog/capability/team-risk-reporting", "pt:catalog/contract/team-risk-reporting"]` |
| L3 | product-team | `pt:capability/team-risk-reporting` `part_of` `pt:subdomain/project-management` |
| L3 | product-team | `pt:capability/team-risk-reporting` `relates_to` `mgmt:subdomain/enterprise-risk`, props `role: "destination of the team's one risk report per cycle"` |
| L3 | product-team | `pt:capability/team-risk-reporting` `relates_to` `pt:subdomain/team-budget-pl`, props `role: "source of the team's financial risks"` |
| L3 | product-team | `pt:capability/team-risk-reporting` `relates_to` `pt:subdomain/purchasing-outside-services`, props `role: "source of the team's own vendor risk result"` |
| L3 | product-team | `pt:capability/team-risk-reporting` `relates_to` `pt:subdomain/product-succession-continuity`, props `role: "source of the residual key-person dependency and continuity input"` |
| L3 | product-team | `pt:capability/team-risk-reporting` `relates_to` `pt:subdomain/consensus-decisions-escalation`, props `role: "the team's agreement on the report"` |
| L3 | product-team | `pt:capability/team-risk-reporting` `owned_by` `pt:role/work-coordinator` |
| L3 | product-team | `pt:role/team-finance-steward` `relates_to` `pt:capability/team-risk-reporting`, props `role: "The team's financial risks"` |
| L3 | product-team | `pt:role/team-purchasing-coordinator` `relates_to` `pt:capability/team-risk-reporting`, props `role: "The team's own vendor risk result"` |
| L3 | product-team | `pt:role/consensus-facilitator` `relates_to` `pt:capability/team-risk-reporting`, props `role: "The team's agreement on the report"` |
| L3 | product-team | `pt:capability/team-risk-reporting` `governed_by` `pt:invariant/consensus-not-voting`; `governed_by` `pt:policy/team-manages-its-own-key-person-dependency` |
| L3 | product-team | `pt:capability/team-risk-reporting` `documented_by` `pt:specification/team-risk-reporting`; `documented_by` `pt:contract/team-risk-reporting` (add the two `Document` nodes as the other capabilities have them) |
| L3 | product-team | Typed edge `pt:capability/team-risk-reporting` `precedes` `mgmt:capability/enterprise-risk-register`, props `basis: "pt:catalog/contract/team-risk-reporting; leftovers L3"`, `note: "Stage 1 before stage 2 of mgmt:journey/enterprise-risk-reporting-cycle. Not triggers or requires: the register draws risk from every domain and team."` (same as mgmt-risk-compliance's row) |
| L3 | product-team | Typed edge `pt:capability/team-risk-reporting` `requires` `pt:capability/consensus-decision-making`, props `basis: "pt:catalog/contract/team-risk-reporting precondition 3"` |
| L3 | product-team | Typed edges `pt:capability/financial-risk-reporting` `precedes` `pt:capability/team-risk-reporting`; `pt:capability/team-vendor-management` `precedes` `pt:capability/team-risk-reporting`; `pt:capability/team-vendor-exit-planning` `precedes` `pt:capability/team-risk-reporting` (the same three rows pt-finance gives; add once) |
| L3 | product-team | Typed edge `pt:capability/key-dependency-tracking` `precedes` `pt:capability/team-risk-reporting` (input of Risk & Compliance 5; owner `pt-evolution`'s capability, so list it for their agreement) |
| L3 | product-team | Remove `pt:capability/financial-risk-reporting` `precedes` `mgmt:capability/enterprise-risk-register` (as mgmt-risk-compliance asks; pt-finance leaves the edge and the `relates_to` `mgmt:subdomain/enterprise-risk` to the steward: reword their notes to say the report goes through Team risk reporting) |
| L3 | management | `mgmt:journey/enterprise-risk-reporting-cycle` stage 1: add `uses` `pt:capability/team-risk-reporting` (stage 1) beside the Product Team's existing user of that stage. Whether it replaces the `uses` of `pt:capability/financial-risk-reporting` there is for `mgmt-risk-compliance` (OUTCOME says only that the financial risk no longer goes on its own) |

## Error codes needed

Team: product-team (`ontologies/product-team/knowledge-catalog/contracts/errors.md`). All used in `pt:catalog/contract/team-risk-reporting` and its tool design; the steward may add them in the file's format.

| Point | Team | Code | Meaning |
|---|---|---|---|
| L3 | pt | `pt.not-ready.team-risk-report-not-agreed` | The report is to be sent or read as reported, and the team has not agreed it by consensus; nothing is sent. |
| L3 | pt | `pt.not-ready.team-risk-report-not-assembled` | The report is to be agreed or sent and none has been assembled from the inputs; nothing is agreed or sent. |
| L3 | pt | `pt.not-found.team-risk-report-not-found` | A team risk report is asked about and none exists for the cycle; a draft is not returned in its place. |
| L3 | pt | `pt.not-permitted.member-named-in-team-risk-report` | A draft or report names a member or holds a fact about one person; nothing about the person is sent. |
| L3 | pt | `pt.declined.outside-team-risk-reporting` | The capability is asked to assess, rank, treat or accept a risk, or to change a budget, plan or TMLU; nothing changes. |
| L3 | pt | `pt.declined.event-risk-not-carried-in-team-risk-report` | An event-driven report (customer data loss, emergency referral) is put forward to be carried as the periodic report; it keeps its own route. |
| L3 | pt | `pt.undecided.team-risk-not-defined` | What makes something a team risk, or what the report holds, is needed and not defined (the enterprise risk taxonomy is not defined); stop and raise the open question. |
| L3 | pt | `pt.undecided.team-risk-reporting-cycle-not-defined` | The length of a reporting cycle is needed and Enterprise risk's policy content has not set it; stop and raise the open question. |

## Context-map links implied

| Point | From (team, subdomain) | To | Message or service | Pattern |
|---|---|---|---|---|
| L3 | Product Team, Project management | Management Team, Enterprise risk | The team's one approved risk report per cycle ("no risk" when none), with the team's own vendor risk and the periodic financial risk inside | Same row as mgmt-risk-compliance's; the Management map's row (Team Management to Enterprise risk) is unchanged |
| L3 | Product Team, Purchasing & outside services | Product Team, Project management | The team's own vendor risk result | Internal input; replaces the existing Product Team row to the Management Team (line 224); same row as pt-finance's |
| L3 | Product Team, Team budget & P&L | Product Team, Project management | The financial risk report | Internal input (pt-finance's row; the Management domain's own agreed message, needs the cartographer to place it inside the shared Management/Finance model) |
| L3 | Product Team, Product succession & continuity | Product Team, Project management | The residual key-person dependency and continuity input, as aggregates | Internal input; not named in the OUTCOME, listed for confirmation by `pt-evolution` |

## Domain map

| Point | Team | Open question closed, or text that now states an old position |
|---|---|---|
| L3 | product-team | `ontologies/product-team/domain-models/domain-map.md`, Project management row (around line 70): add that the subdomain assembles the team's one risk report per cycle, agreed by consensus and sent to Enterprise risk (OUTCOME note). No Decisions from review row is changed. |

## Other domains' files

| Point | Agent | File | What it needs |
|---|---|---|---|
| L3 | pt-evolution | `pt:capability/key-dependency-tracking` (entry, contract) | Says its aggregate residual dependency is an input to Team risk reporting (Risk & Compliance 5); not stated in the OUTCOME for L3, so only if the agent confirms. |
| L3 | pt-product-development, pt-customer-experience | the entries of `release-deployment`, `production-ai-agent-oversight`, `customer-data-loss-handling`, `emergency-referral-and-response` | Only to confirm they keep their own routes to Enterprise risk (L3 note); no change is proposed. |
| L3 | mgmt-risk-compliance | `mgmt:journey/enterprise-risk-reporting-cycle`, stage 1 | Which capability the Product Team uses at stage 1 (see Graph changes). |

## Open points

| Point | Why it could not be carried through |
|---|---|
| L3 | Which Product Team role records the team's consensus and sends the report: parked as a role question in the Management domain map. The files use `pt:role/work-coordinator` as the accountable candidate only. |
| L3 | The cycle's length and the report's content are Enterprise risk's policy content (OUTCOME), so `pt.undecided.team-risk-reporting-cycle-not-defined` and `pt.undecided.team-risk-not-defined` stay open. |
| L3 | Whether delivery and AI-agent risk join the periodic report: the OUTCOME settles only financial and vendor risk; their owners decide. |
| L3 | `pt:journey/team-vendor-exit` stage 5 ("Report of supplier risk", roles `mgmt:role/corporate-buyer`, `mgmt:role/enterprise-risk-officer`) and `pt:journey/financial-risk-reporting` stage 4 still describe the old route. The OUTCOME names neither journey, so no stage change is proposed; the steward decides whether to restate them to the team's risk report. |
| L3 | Whether a financial input's own approval needs the team's consensus (pt-finance's open point): the team report is agreed by consensus; the input's approval is left as pt-finance wrote it. |
