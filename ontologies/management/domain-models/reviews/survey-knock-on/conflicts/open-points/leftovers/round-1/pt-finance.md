---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/leftovers/round-1/pt-finance
status: draft
owner: pt-finance
---

# Leftovers, round 1: pt-finance

## L3: which capability produces the team's risk report, and how a vendor's risk gets into it

**Answer.** No Product Team capability is named as producing the one approved risk report per cycle. The two other teams have one (`bss:capability/team-risk-reporting`, `tech:capability/team-risk-reporting`); the Product Team has only `pt:capability/financial-risk-reporting` (Team budget & P&L), which `mgmt:journey/enterprise-risk-reporting-cycle` already uses at stage 1. From Finance's side: Purchasing & outside services makes the team's own vendor risk result, and it enters the report as an input read by the financial risk report. It is not a separate message to Enterprise risk. Who assembles and sends the one report per cycle is `pt-management`'s to say.

**Basis.**
- Decision (open point 2, conflict 12), recorded in `ontologies/product-team/domain-models/decisions-steward-survey.md` and `ontologies/business-support/domain-models/decisions-steward-survey.md`: the team makes and keeps its own supplier risk result, nobody outside the team approves it, and a team vendor's risk reaches Enterprise risk through the team's own risk report.
- `ontologies/management/domain-models/context-map.md` line 257: Product Teams to Enterprise risk is "one approved risk report per cycle from the team's Team Management ... and a team vendor's risk". Lines 331 and 362 give the same row for Business Support and the Technical Team.
- `ontologies/product-team/domain-models/context-map.md` line 224: the Product Team side is a row from Purchasing & outside services ("A team vendor's risk, carried in the team's own risk report"), out to the Management Team. It names no report capability. Line 209 onward has no row from Team budget & P&L for financial risk.
- `ontologies/product-team/knowledge-catalog/capabilities/financial-risk-reporting.md`: accountable role `pt:role/team-finance-steward`; the Team purchasing coordinator contributes "financial exposure from the team's vendor commitments"; open question 1 says no row carries it to Enterprise risk, and open question 3 says whether it stands on the steward's approval or the team's consensus is undecided.
- `ontologies/product-team/knowledge-catalog/capabilities/team-vendor-management.md` and `team-vendor-exit-planning.md`: both record the open-point-2 decision and that "no context-map row carries the report yet".
- Graph ids that exist: `pt:capability/financial-risk-reporting`, `pt:capability/team-vendor-management`, `pt:capability/team-vendor-exit-planning`, `pt:capability/product-continuity-planning`, `pt:capability/key-dependency-tracking`, `pt:role/team-finance-steward`, `pt:role/team-purchasing-coordinator`, `pt:role/team-governance-liaison`. The Product Team has no "Team Management" domain: its Management domain holds Consensus decisions & escalation, Membership & hiring, Responsibilities & TMLUs and Project management.

**Proposal** (inside Finance only; labelled invented).
1. `pt:capability/team-vendor-management` keeps the vendor's supplier risk result (made by the team, with Procurement Advisory's guidance and checklist on request) as a record, owned by Purchasing & outside services. `pt:capability/team-vendor-exit-planning` adds the dependency and second-source view.
2. `pt:capability/financial-risk-reporting` takes that result as an input and states any vendor risk in the financial part of the team's report. The Team purchasing coordinator already contributes to it, so the capability already has the contributing role it needs. Nothing about the vendor goes to Enterprise risk by a route of its own.
3. The assembled report (financial, delivery, vendor, key-person and continuity input, "no risk" when none) is produced by a capability sitting in the Product Team's Management domain. Whether that is a new `pt:capability/team-risk-reporting` mirroring the Business Support and Technical ones, or an existing one, is for `pt-management`. I propose it only as the target of the row, not its design.
4. The Product Team row at context-map line 224 would then read as a flow from Purchasing & outside services into that report, and the row to Enterprise risk would leave from the report's subdomain. I do not decide which subdomain.

**What I could not accept.**
- A vendor risk going to Enterprise risk through a separate route from the one approved report. It would contradict the decision's wording and the Management map's "one approved report per cycle".
- Any approval of the team's vendor risk result by Procurement or Business Support (decided: nobody outside the team approves it).
- Making `financial-risk-reporting` the assembler of the whole report. It reads budget, forecast and P&L; delivery, key-person and continuity content is not Finance's.

**Changes in my domain if adopted.**
- `financial-risk-reporting` entry and contract: add the vendor risk result as an input, and resolve open question 1 against the new row (needs agreement from `pt-management` and `mgmt-risk-compliance`).
- `team-vendor-management` and `team-vendor-exit-planning` entries: replace "no context-map row carries it yet" with the row, and state where the result is kept.
- Product Team and Management context maps and diagrams (both sides) if the row changes; graph edges from the vendor capabilities and `financial-risk-reporting` to the report capability.
- Journey `mgmt:journey/enterprise-risk-reporting-cycle` stage 1 uses `pt:capability/financial-risk-reporting` and role `pt:role/team-finance-steward`; if the assembler is a different capability, its stage 1 edge and role would change (a journey stage and a capability owner).

**Cross-team conflicts.**
- `ontologies/management/domain-models/context-map.md` (line 257: "the team's Team Management") and `ontologies/product-team/domain-models/context-map.md` (no Team Management domain; row 224 leaves from Purchasing & outside services). Answer would change a capability's owner (who sends the report); not parked.
- Graph `mgmt:journey/enterprise-risk-reporting-cycle` stage 1 names `pt:capability/financial-risk-reporting` as the Product Team's reporter; its gap says which Product Team role sends the risk is an open role question (Management domain map, open question 7). Park the role part there.
