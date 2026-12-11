---
id: tech:catalog/capability/customer-off-boarding-automation-tooling
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/customer-off-boarding-automation-tooling]
sources:
  - ontologies/technical/domain-models/domain-map.md (AI & Agent Engineering, Automation & agent tooling; purpose; scope decision "Production operations"; Decisions from review, "Who owns the end of a customer subscription (off-boarding)?", "Which subdomains hold customer off-boarding in each team?" and "How far do legal holds and the retention schedule reach?")
  - ontologies/technical/domain-models/context-map.md (section 4, Product Teams, "Tools that automate customer off-boarding"; Business Support Team, "The customer off-boarding process the tools automate")
  - ontologies/technical/domain-models/journey-map.md (Building customer off-boarding automation; Revising off-boarding automation after a process change)
  - ontologies/technical/domain-models/role-map.md
  - ontologies/business-support/domain-models/context-map.md (Technical Team, Contract support)
  - ontologies/business-support/domain-models/journey-map.md (Settling a customer's data when a subscription ends or a product is retired; Development of the customer off-boarding process)
  - ontologies/product-team/domain-models/context-map.md (Technical Team, Customer success & accounts)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
  - pt:catalog/policy/team-carries-out-customer-off-boarding
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 8)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 11)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 12)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 15)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 2)
---

# Customer off-boarding automation tooling

Builds the tools that automate the end of a customer subscription, following the process Business Support develops, for each Product Team to run on its own product. It builds tools; it develops no process, sets no data rule and carries out no off-boarding.

## Where it sits

Subdomain **Automation & agent tooling**, in the Technical Team's **AI & Agent Engineering** domain (Technical domain map, Decisions from review, "Which subdomains hold customer off-boarding in each team?"). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to two subdomains, and the context maps carry both:

- Business Support's **Contract support** ("development of the off-boarding process the tools automate"). Technical map: "Automation & agent tooling | The customer off-boarding process the tools automate | Into the Technical Team"; Business Support map: "Contract support | The customer off-boarding process the tools automate | Out to the team".
- The Product Team's **Customer success & accounts** ("carrying out of off-boarding for its product and running of the tools"). Technical map: "Automation & agent tooling | Tools that automate customer off-boarding | Out to the team"; Product Team map: "Customer success & accounts | Tools that automate customer off-boarding | Into the Product Team".

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Off-boarding automation engineer (`tech:role/off-boarding-automation-engineer`).
- **Contributing:** Agent tooling engineer (`tech:role/agent-tooling-engineer`): "Automation tools and frameworks the off-boarding tooling builds on".
- **In the journey this entry is written for** (`bss:journey/subscription-end-data-disposition`, stage 3, "Return of data to the customer"): Customer success partner (`pt:role/customer-success-partner`), Site reliability engineer (`pt:role/site-reliability-engineer`) and the Off-boarding automation engineer. What a Technical Team role does in a live return of data is an open question (Open questions 1).

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI builds tools from Business Support's process; a role holder approves, because errors affect customer data and obligations."

## Starts when

- "Business Support's Contract support publishes the customer off-boarding process" (`tech:journey/off-boarding-automation-release`, trigger), or revises the process or the data rules, or a Product Team reports a fault in the tools (`tech:journey/off-boarding-automation-revision`, trigger).
- In `bss:journey/subscription-end-data-disposition`, stage 3, the capability is used when a departing customer's data is returned: the Product Team runs the tools that were built (Open questions 1).

## Ends when

The Off-boarding automation engineer has approved the built tools and they are available to the Product Teams to run on their own products (graph description and mode; context-map row "Tools that automate customer off-boarding"). In `tech:journey/off-boarding-automation-release` the release and documentation (stage 5) use other capabilities of the Technical Team; how the approved tools pass to them is not recorded (Open questions 5). Decided: tooling built from another team's process follows the full innovation path (validation in use beyond its origin team, in at least one product; return on failure; reuse readiness; licence check; component intake; adoption documentation; Component adoption support) (decisions-steward-survey, AI & Agent Engineering 11). This capability approves the build and the release, a failed validation or packaging withdraws the approval, and only tools agreed to be a shared component products embed go through Component maintenance and release (AI & Agent Engineering 8). Every released version is entered in the one register, with the teams that adopted it (AI & Agent Engineering 1).

## Exceptions

Settled by a recorded decision, a domain map, a context-map row or a catalog policy:

- **Built tools have no effect until the Off-boarding automation engineer approves them** (graph mode; candidate).
- **The Technical Team does not run the tools.** "The Technical Team runs nothing for the team: the team runs the tools on its own product" ([Product Team policy](../../../product-team/knowledge-catalog/policies/team-carries-out-customer-off-boarding.md), statement 4; Technical domain map, scope decision "Production operations": "None").
- **The tools follow the process Business Support develops.** The capability develops no off-boarding process and sets no data rule: Contract support develops the process and Records management & retention supplies the data rules (same policy, statements 1 and 3).
- **The data rules come inside the process.** The data rules and Business Support's privacy check reach the tooling inside the process Contract support supplies; the process and the rules are drafted in parallel, and only the tools' data steps wait for approved rules (Business Support decisions-steward-survey, Data Management & Security 15).
- **The tools are developed and tested in the Technical Team's tools-development sandboxes, not in production** ([sandbox policy](../policies/tools-development-sandboxes-are-non-production.md)).
- **The tools lift no legal hold and shorten no retention.** Legal holds and the retention schedule reach customer data inside a product; whoever holds the record carries the rules out ([Business Support policy](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)). The holder is the Product Team.
- **No customer or personal data in a sandbox**: only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts (P-78, third open register, 10 December 2026, draft); holding forbidden data is a breach, tools tested in a breached sandbox are retested, and kept records move to a store Records management & retention names before the sandbox is retired (decisions-steward-survey, AI & Agent Engineering 12).
- **A failed validation or packaging withdraws the approval** and returns the tools for change (AI & Agent Engineering 8 and 11).
- **Adoption is the team's choice.** The Technical Team demonstrates rather than polices (Technical domain map, purpose); whether the tools are a condition of off-boarding at all is open on the Product Team's side (open question 1 of `pt:catalog/contract/customer-off-boarding`).

Not settled; each is an open question:

- Which steps the tools automate and which stay with a person (Open questions 2).
- A fault a Product Team reports, and teams still on an older version (Open questions 6).

## Rules it depends on

- [`pt:catalog/policy/team-carries-out-customer-off-boarding`](../../../product-team/knowledge-catalog/policies/team-carries-out-customer-off-boarding.md): statements 1, 3 and 4. It records the three-team decision from the Product Team's side; no Technical Team entry restates it.
- [`tech:catalog/policy/tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md).
- [`bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md).

No rule is recorded on what the tools must do, on how they are tested, or on any privacy or data-return law. No law is stated here.

## Used by

- `bss:journey/subscription-end-data-disposition`, "Settling a customer's data when a subscription ends or a product is retired", stage 3, Return of data to the customer. The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/off-boarding-automation-release` (stages 2 and 3), `tech:journey/off-boarding-automation-revision` (stage 2), `bss:journey/customer-off-boarding-process-development` (stage 5), `pt:journey/customer-off-boarding` (stage 5) and `pt:journey/customer-environment-closure` (stage 3).

## Specification

[`../specifications/customer-off-boarding-automation-tooling.feature`](../specifications/customer-off-boarding-automation-tooling.feature)

## Contract

[`../contracts/customer-off-boarding-automation-tooling.md`](../contracts/customer-off-boarding-automation-tooling.md) (draft). Cross-domain: [`../contracts/automation-agent-tooling-to-customer-success-accounts-tools-that-automate-customer-off-boarding.md`](../contracts/automation-agent-tooling-to-customer-success-accounts-tools-that-automate-customer-off-boarding.md) (draft).

## Personal data

Building the tools needs none. When a Product Team runs them, the tools handle that team's customer data, which may include personal data; it is held by the Product Team, in its product, never by the Technical Team and never in this repository. Only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts are used to test the tools in a sandbox (P-78, third open register; AI & Agent Engineering 12; Open questions 4).

## Open questions

1. **What the capability does at the moment a customer's data is returned.** `bss:journey/subscription-end-data-disposition`, stage 3, names the Off-boarding automation engineer beside the Product Team's roles, and `pt:journey/customer-off-boarding` (stage 5) and `pt:journey/customer-environment-closure` (stage 3) use the capability at the same moment. The decision and the policy say the Technical Team builds and the team runs. This entry reads those stages as the team running tools already built; if a Technical Team role is meant to take part in a live return, that contradicts "runs nothing in production" and needs a decision.
2. **Which steps are automated.** "Which steps are automated and which stay with a person (for example a customer's agreement to data return) is not decided" (gap, `tech:journey/off-boarding-automation-release`, stage 2).
3. **Data rules and privacy requirements.** Decided: they reach Automation & agent tooling inside the process Contract support supplies, on the existing row, and only the data steps wait for approved rules (Data Management & Security 15). Still open: "Which US state privacy laws apply to a customer's data depends on where the customer is; not recorded" (same stage, gap). Needs agreement from `bss-data-management-security`.
4. **Test data.** Decided: a breach means retesting; kept records move before retirement (decisions-steward-survey, AI & Agent Engineering 12). Decided (P-78, third open register, tech3-061; draft): only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts; no customer or personal data. Conflict A6 (same register) words the allowed data as synthetic data, public data that relates to no person and Durion's own non-personal artifacts; the two wordings are to be confirmed by The Board.
5. **Release.** Decided: this capability approves the release; only tools agreed to be a shared component products embed go through Component maintenance and release; the full innovation path applies; every released version goes in the one register (AI & Agent Engineering 1, 8 and 11). No context-map row yet links Automation & agent tooling to Reusable frameworks & components or to Experimentation & Innovation. Needs agreement from `tech-architecture-standards` and `tech-experimentation-innovation`.
6. **Faults and revisions.** How a Product Team's fault report reaches the Technical Team (the tools row is one-way, out to the team) and what a team on an older version does when the process changes. Which teams use the tools is in the one register (AI & Agent Engineering 1); a fault warning goes at once and teams are advised, not required, to move to the corrected version (AI & Agent Engineering 2).
7. **When the tools do not exist yet.** The process is not in the repository and no tool is built; what a team does meanwhile is the Product Team's open question, repeated here because it decides whether stage 3 can use this capability at all.
8. **Evidence.** Whether the tools must produce evidence of the return, keeping or deletion of data is not decided on Business Support's side (`bss.undecided.off-boarding-data-evidence`).
9. **A product that is retired.** The journey also starts when a product is retired; whether the same tools serve the off-boarding of every customer at once is not recorded.
