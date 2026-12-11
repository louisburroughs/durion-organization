---
id: mgmt:review/open-register-3-round-3/pt-product-development
status: draft
owner: Product Team
---

# Round 3: pt-product-development

These are my answers to the three items in `ROUND-3.md` that name me: R3-2 (Conflict A5 and `containment-decision-side`), pt3-032 and tech3-034. I have no objection.

| Id | Response | Wording | Reason |
| --- | --- | --- | --- |
| R3-2 (Conflict A5, pt3-047 `containment-decision-side`) | Can live with | (a) as written, and (b) too: either is acceptable to me | In round 2 my only condition was that the team must not have to wait for Security operations before acting to stop harm that is happening now, because SRE runs the product and holds the incident (`ROUND-2-OUTCOME.md`, section 3). The candidate wording meets that condition in its own sentence: "The team does not wait for Security operations before acting to stop harm that is happening now." With that sentence kept, giving later containment and recovery decisions to the Security incident responder, carried out jointly with the team in its product, with Security incident escalation for disagreement, matches Business Support's security policy. That policy is one of the constraints a team accepts as it is (`CLAUDE.md`, context-map design rules). I read "does not wait" as applying throughout the incident, including after Security operations takes part, so harm that starts again can still be stopped at once. This is a reading, not a condition. My consent to (a) depends on that sentence staying in the final wording. The answer changes the outcome of the `incident-response` specification and possibly stage 2 of `pt:journey/security-incident-product-side`, so The Board confirms either way. |
| pt3-032 | Can live with | `pt-finance`'s round-1 wording: Product Team row Purchasing & outside services → DevOps, "The decision to leave the vendor (the approved vendor exit plan)", one-way | `pt:capability/vendor-data-recovery` sits in DevOps (`ontologies/product-team/knowledge-graph/graph.yaml`) and requires the approved exit plan from `team-vendor-exit-planning` (C-26). Between domains, only agreed messages cross, so the edge needs this row. Both ends are Product Team subdomains, so it goes in one context map. `context-map-cartographer` draws it. |
| tech3-034 | Can live with | Two-way Technical row: Generalization & validation → a willing Product Team's SRE sandbox (the item out, the outcome back), at that team's choice | This is consistent with my pt3-034 answer (B21). The team hosts the run in its own sandbox by its own choice, and there is no gate. The sandbox stays the team's (SRE provides the team's non-production environments). The row has to appear in both the Technical and the Product Team context maps. It changes none of a journey's stages, a capability's owner or a specification's outcome. |
