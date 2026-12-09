---
id: mgmt:domain-model/review/open-register/round-2/tech-delivery-practices-tooling
status: draft
owner: Technical Team
---

# Round 2: tech-delivery-practices-tooling

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| bss-057 | Can live with | A (preferred); B also livable | A matches my round 1: the notice concerns components the Technical Team recommends and ships, so it lands in Reusable frameworks & components via `component-advisory-and-withdrawal`. B is livable if CI/CD practices & pipeline tooling only passes it on and does not own the response. |
| pt-038 | Stand aside | n/a | Whether `pt:capability/team-risk-reporting` is bought is a Component sourcing question, which sits with `tech-architecture-standards`, not in my subdomains. |
| tech-039 | Can live with | candidate | No new capability; agent tooling faults route through Automation & agent tooling. My only condition (a delivery tooling fault has its own route and agent faults are not routed to me) is not contradicted. |
| tech-042 | Can live with | candidate | `backup-and-recovery-practice` in Reliability & observability practices drafts the requirements, with a Technical-internal row to Technical standards. Standards still approves. |
| tech-074 | Can live with | B (preferred); A also livable | Both agree on the Technical end. B keeps one SRE end, with DevOps on the existing "pipeline tooling, CI checks" row. A is livable if the DevOps capacity-planning row stays separate from the pipeline row. |
| tech-075 | Can live with | candidate | It is my own answer. Needs agreement from `pt-product-development` for the two-way DevOps row. |
| tech-076 | Can live with | B | The Technical Team runs nothing in production, so the row carries a practice and a published constraint, not event forwarding. I could not live with A if its "forwarding practice" means Technical tooling forwards security events at run time. I could live with A if reworded to "the security-event format as a published constraint, and a practice naming where a security cause passes to Security operations". |
| tech-077 | Can live with | candidate | It is my own answer, jointly with `tech-architecture-standards`. |
| tech-078 | Can live with | candidate | It is my own answer. Needs agreement from `mgmt-shared-operations`. The tooling still binds only if approved as a standard. |

## Cross-team conflicts
None
