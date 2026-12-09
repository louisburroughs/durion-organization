---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/leftovers/round-1/mgmt-risk-compliance
status: draft
owner: mgmt-risk-compliance (Round 1, alone)
---

# Round 1: mgmt-risk-compliance (member of L3 only)

## L3: which capability produces a Product Team's risk report, and how a team vendor's risk gets into it

**Answer.** No existing capability produces the team's one approved risk report. The nearest are `pt:capability/financial-risk-reporting` (financial risk only, passes straight to Enterprise risk) and `pt:capability/team-vendor-exit-planning` (makes the team's own vendor dependency assessment and exit plan, which is the team's own supplier risk result). I propose one new capability, a Product Team "Team risk reporting" that sits in Project management and mirrors `bss:capability/team-risk-reporting` and the Technical Team's equivalent. Purchasing & outside services does not send vendor risk to Enterprise risk itself: it supplies the team's own supplier risk result (from `pt:capability/team-vendor-exit-planning`, with `pt:capability/team-vendor-management` for renewals and performance) as an input to that report. The report goes to `mgmt:capability/enterprise-risk-register`, which takes it as an input to the aggregate view and produces no per-vendor result.

**Basis.**
- Open point 2 decision (9 December 2026): `ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md` and `ROUND-2.md` (P2): the team makes and keeps its own supplier risk result, nobody outside the team approves it, Procurement produces results only for the corporation's own purchases and the vendors every product depends on, Enterprise risk produces no per-vendor result.
- Risk & Compliance 5, `ontologies/management/domain-models/decisions-steward-survey.md` line 66: each team pushes one approved report per cycle ("no risk" when none), with key-person dependency and continuity input, from the team's Team Management; consensus follows the team's own rules.
- Management context map line 257 (`ontologies/management/domain-models/context-map.md`): Product Teams to Enterprise risk, one approved report per cycle from Team Management, and a team vendor's risk.
- Enterprise risk's own entry takes a team vendor's result only as an input to the aggregate (`ontologies/management/knowledge-catalog/capabilities/enterprise-risk-register.md`, line 79).
- Product Team side: `ontologies/product-team/knowledge-catalog/capabilities/team-vendor-exit-planning.md` (line 41, open question 4), `team-vendor-management.md` (line 73), `financial-risk-reporting.md` (lines 61 and 68). The Product Team graph holds no capability named for the team report (checked all `pt:capability` labels containing "risk": only financial risk reporting). The Technical Team places its report in Project management (`ontologies/technical/domain-models/context-map.md` line 232), and Business Support has `bss:capability/team-risk-reporting`.

**Proposal** (labelled; adopting it needs the Product Team's agreement: needs agreement from `pt-management` and `pt-finance`).
- New capability `pt:capability/team-risk-reporting`, "Team risk reporting", in `pt:subdomain/project-management`, `mode: ai-led-human-approved`, `provider: in-house` (same as the Business Support one; the mode is a proposal). It assembles, once per cycle, the team's own risks from the team's contributing capabilities: financial risk (`pt:capability/financial-risk-reporting`), delivery risk (DevOps), the AI agent risk (SRE), and the team's vendor risk (the supplier risk result and exit plan from `pt:capability/team-vendor-exit-planning`). It adds residual key-person dependency and continuity input, writes "no risk" when there is none, and sends the report once the team has approved it by its own rules.
- The vendor's risk enters the report as a summary: which vendor, how far the product depends on it, whether an exit plan exists and what risk the team has accepted. Procurement Advisory gives guidance and a checklist on request but does not approve (matches ROUND-2 P2 "Differs").
- Enterprise risk's receiving capability stays `mgmt:capability/enterprise-risk-register`. Per-vendor detail stays with the team; Enterprise risk may ask for it only as a risk-insight request, not as an approval.
- Whether the capability is a new Product Team one or an extension of an existing one (for example the Team finance steward's financial risk reporting) is the Product Team's choice; I only need that one report per cycle reaches Enterprise risk.

**What I could not accept.**
- A per-vendor supplier risk result produced or approved in Enterprise risk or Procurement for a team's own vendor (contradicts open point 2).
- A direct link from Purchasing & outside services to Enterprise risk beside the team report: it would give two routes for one risk and break "one approved report per cycle".
- A team-vendor risk report that skips the team's own consensus or approval rules.

**Changes in my domain if adopted.**
- `mgmt:capability/enterprise-risk-register` entry, specification and contract: state that a team vendor's risk arrives inside the team's approved report, and name the new capability as a source; close the "report arrives over a link no context map records" gap for Product Team reports.
- Management context map line 257 and its diagram: keep the row, with the sender named "Project management" in the Product Team's map (Team Management in the Management map's wording is unchanged).
- No change to the register's rule that it produces no per-vendor result. No figure is involved.

## Cross-team conflicts

- **Product Team context map, line 224** (`ontologies/product-team/domain-models/context-map.md`) draws "Purchasing & outside services | A team vendor's risk, carried in the team's own risk report | Out to the Management Team" as a link from the Purchasing subdomain to the Management Team. Management line 257 and Risk & Compliance 5 say the report comes from Team Management (Project management in the Product Team's subdomain list). If both are kept, the vendor risk has two sender subdomains. Answer would change: no journey stage or capability owner for the register; it changes which subdomain a context-map row names. Park in the Product Team domain map's open questions; it needs `pt-management` and `pt-finance`.
- **`pt:capability/financial-risk-reporting`** ends "ready for Enterprise risk" and passes straight on once a link is agreed (catalog entry lines 61 and 68). With one report per cycle, it becomes an input to the team report. Answer would change a Product Team capability's end point only; park in the Product Team's open questions.
- **Management domain map and Product Team domain map**: the Product Team's Team Management domain subdomain description for Project management (`ontologies/product-team/domain-models/domain-map.md` line 70) does not mention risk reporting, though the Technical and Business Support maps place it there. Name this when the capability is placed.
