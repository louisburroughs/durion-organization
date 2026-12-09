---
id: mgmt:domain-model/review/open-register/round-1/bss-service-management
status: draft
owner: Business Support Team
---

# Open register, round 1: bss-service-management

Items: every row of kind T where `bss-service-management` appears in the Owning agent(s) or Note column (5 items: bss-013, bss-016, bss-038, bss-040, mgmt-076). Rows bss-042 and bss-043 (R), bss-099 and bss-100 (W), bss-104 (P) and bss-015 (D) are not T and were ignored. The README's T list names `bss-013` and `bss-016`, but `bss-038` and `mgmt-076` name me only in the Note column.

| Id | Response | The answer, the decision, or the kind | Reason and sources |
| --- | --- | --- | --- |
| bss-013 | Stand aside | Whether the human within-limit signing step is its own capability or sits in an existing one is Governance's call. I leave it to `mgmt-strategy-governance` and `bss-legal`. My side: the Service catalog & service levels subdomain only publishes the limit and owns no signing capability. | `conflicts/OUTCOME.md` row 10 (the signer is a Contract support role on Governance's list; one check in Signature routing); `conflicts/apply/bss-service-management.md` Open points (first row: "Governance's call"). Signing sits in Contract support, outside my domain. |
| bss-016 | Already settled | A row carrying the published limits to Contract support exists in the Business Support context map: "Service catalog & service levels -> Contract support, the published delegated signature limit" (context-map.md line 59). The Management-owned source is the Into Business Support row "limits: outside buying, signature, pricing" (line 261). No new row is needed. What is still missing is the limit values, which is policy content (mgmt-101, P), not a link. | `ontologies/business-support/domain-models/context-map.md` lines 59 and 261. `conflicts/OUTCOME.md` row 10. The register's wording ("no cross-domain row carries the published limits") is out of date against the map. Whether Management's context map also lists the row is for `context-map-cartographer` to check. |
| bss-038 | Stand aside | Whether the Technical Team gets its own member-feedback capability, and whether "team feedback" leaves stage 1 of `mgmt:journey/hiring-procedure-maintenance`, belongs to `tech-talent-development` and `bss-people-enablement`. For my side, I can live with either result: the service catalog lists services, and a Technical Team capability that the Technical Team runs for itself is not a Business Support service. | `decisions-steward-survey.md` (Business Support), People Enablement 6, which asks for my agreement. My agreement is given on the condition that no Business Support service level is promised for the Technical Team's own feedback collection. |
| bss-040 | Answer | Yes. Confirming the spend for outside help against the Business Support Team's own budget sits in `bss:capability/operating-budget-management` (its description already covers confirming the team's own orders, claims and card spend against the operating budget). It does not place the order. The order is placed in the purchase stage of the shortfall journey (sourcing advice, contract, signature routing) by the capability that owns the affected service, per Service Management 1 and 2. Name this wording in the shortfall journey's purchase stage: "spend confirmed in `bss:capability/operating-budget-management`". | Decisions: Service Management 1 and 2 (Business Support `decisions-steward-survey.md`). Graph: `bss:capability/operating-budget-management`, part of Team budget & profit-share allocation. Needs agreement from `bss-procurement-advisory` (sourcing step) and `bss-team-management` (budget subdomain). The order itself is not a new capability. |
| mgmt-076 | Stand aside (my side given) | The Technical subdomain that is the party to the "Service agreements" row is for `tech-experimentation-innovation`. The existing Technical map row is Packaging & dissemination, "service agreements: research, tools, methods", Two-way (technical/context-map.md line 204). My side: the Business Support catalog already lists Technical Team services as they come from Shared services management (Business Support context-map.md line 307, Into Business Support). Service Management agrees the cross-domain contract follows once the Technical subdomain is named, with the Service catalog & service levels subdomain as the Business Support end. | Management DSS "Shared Operations 10", which asks for my agreement. Business Support context-map.md lines 256 and 307. Management context-map.md lines 274 and 337. |

## Counts by response type

- Answer: 1 (bss-040)
- Already settled: 1 (bss-016)
- Not a team question: 0
- Stand aside: 3 (bss-013, bss-038, mgmt-076)
- Total: 5

## Cross-team conflicts

- bss-016: the register row says no row carries the limits to Contract support. The Business Support context map (line 59) says one does. Between this register row and the map, and for Management's map, I resolve nothing. `context-map-cartographer` should compare the rows in both teams' maps. The answer changes nothing in a journey's stages, a capability's owner or a specification's outcome, so it can be parked in the Business Support domain map's open questions.
- mgmt-076: the Technical map names Packaging & dissemination for service agreements. The register note says the party is not yet named. If `tech-experimentation-innovation` names another subdomain, Technical's context map and Management's both need the same change. No journey, owner or specification changes; park it in the Technical domain map's open questions.
