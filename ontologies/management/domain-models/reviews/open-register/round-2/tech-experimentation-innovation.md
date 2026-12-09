---
id: mgmt:domain-model/review/open-register/round-2/tech-experimentation-innovation
status: draft
owner: Technical Team
---

# Round 2: tech-experimentation-innovation

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| mgmt-076 | Can live with | A or B (prefer B) | B keeps one capability (`technical-service-offering`) describing the whole offering, which is what the service catalog and agreements read. I can also live with A: the providing subdomain is the party and one cross-domain contract covers all, provided the contract still names `technical-service-offering` as the source of the service description. |
| pt-075 | Can live with | Agreed part; A or B (prefer A) | The agreed part is my own answer. A reuses the existing intake capability, which already holds the origin team's contact, so no new capability is needed. I can live with B if `innovation-outcome-reporting` is the only sender and `product-team-innovation-intake` stays the receiver, so there is no second reply path. |
| tech-046 | Can live with | candidate | It is my own answer. Widening `innovation-packaging` with correct and withdraw operations needs no new capability, and the condition from `tech-architecture-standards` (update the one adoption register and tell adopters from it) is fine. |
| tech-047 | Can live with | candidate | It matches my answer and that of `bss-data-management-security`. The store sits in Tools-development sandboxes under Records management & retention's schedule. |
| tech-053 | Can live with | candidate | It is my own answer. "Ontology check missing" is more honest than silently implying the ontology was preserved. |
| tech-054 | Can live with | B; A only as a supplement | The adopting team's own record of the shipped component is what the one register counts, and it does not depend on a team choosing to share an ADR (sharing is voluntary, never a gate, tech-051). I can live with A if the Product Team's shared ADR is read as an optional extra source feeding `portability-pattern-capture`, with the register as the base. A as the only source would miss uses nobody shared. |
| tech-058 | Can live with | candidate | The relabel to "DDR practice" and the stage 5 rename do not touch Experimentation & Innovation. No wording change. |
| tech-071 | Can live with | candidate | The innovation-path stages in change (1) use `cross-context-validation`, `reuse-readiness-assessment`, `adoption-documentation` and `component-adoption-support`, which sit in Generalization & validation and Packaging & dissemination and fit their purpose. I ask only that those stages be written as the hand-off into the innovation path (generalize, validate, package), not as a second route. |
| tech-073 | Can live with | candidate, with one wording change | Both additions are compatible. Wording change: name my stage as "Integration to the new vendor's service" and do not number it, because the new exit-decision stage moves it from stage 4 to stage 5. |
| tech-079 | Can live with | A or B (prefer B) | I can live with a new `innovation-outcome-reporting` capability if it is the only sender of the reply and credit and the context-map row to Local innovation is drawn (the same condition as pt-075). I prefer B because the intake capability already holds the origin team's contact and contract open question 2 can close there without a new capability. |
| tech-081 | Can live with | A or B (prefer B) | Same position as mgmt-076: B is my answer, and A is acceptable with the same condition. I stand aside from the `parallel_with` edge between the two signature-routing capabilities (pt-016). |

## Cross-team conflicts

None beyond the splits already shown: mgmt-076 and tech-081 (`mgmt-shared-operations`), pt-075 and tech-079 (`pt-product-evolution`) and tech-054 (`pt-product-development`). Each is a Technical Team subdomain or capability question. None changes a journey's stages or a specification's outcome beyond what the options state, and all park in the Technical domain map's open questions.
