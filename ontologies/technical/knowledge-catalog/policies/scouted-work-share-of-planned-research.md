---
id: tech:catalog/policy/scouted-work-share-of-planned-research
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [tech:subdomain/technology-research-experiments, tech:capability/research-agenda-setting, tech:capability/team-work-planning]
rule_kind: application-policy
sources:
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 12)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-75, tech3-058)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-25, tech4-077)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-040, tech5-048)
  - ontologies/management/domain-models/reviews/open-register-5/ROUND-2-OUTCOME.md (tech5-040, tech5-048)
---

# Scouted work may use up to 20% of the research the agreed agenda plans

Draft. Not agreed until the steward approves it.

The Technical Team's research agenda is agreed by consensus. A share of it is kept free for scouted work: topics the Technology researcher finds between planning cycles and may take up alone. This entry says how big that share is and how it is counted.

## Statement

1. **A share kept for scouted work.** The agreed research agenda reserves a share of research capacity for scouted work, which the Technology researcher may use alone. Beyond that share, a topic needs the team's consensus on the agenda (steward survey decision, Experimentation & Innovation 12).
2. **The share is 20%.** It is 20% of the research capacity the agreed agenda plans, reviewed at each agenda cycle (The Board, P-75, tech3-058, 10 December 2026).
3. **Counted in person-days from the work plan.** In each agenda cycle, scouted work may use up to 20% of the person-days the agreed research agenda plans for research, counted from the team's work plan in Project management (Team work planning) (The Board, P-25, tech4-077, 11 December 2026).
4. **Who keeps which part.** Team work planning keeps the counts in the work plan: the planned research person-days and the scouted person-days used. Research agenda setting reads those counts and, when the share is used up, raises the "scouted work share used up" state (`tech.not-ready.scouted-work-share-used-up`); nothing more goes on alone in that cycle (fifth open register, tech5-040 and tech5-048, settled by consent, 11 December 2026).

## Where it comes from

- Steward survey decision, Experimentation & Innovation 12 (`ontologies/technical/domain-models/decisions-steward-survey.md`): a reserved share of capacity for scouted work that the researcher may use alone. Point 1.
- Third open register, P-75 (The Board, 10 December 2026): 20% of planned research capacity, reviewed each agenda cycle. Point 2.
- Fourth open register, P-25 (The Board, 11 December 2026): counted as person-days from the work plan. Point 3.
- Fifth open register, tech5-040 (this entry sits in Experimentation & Innovation and also names Team work planning) and tech5-048 (the row from Project management carries "the planned research person-days and the scouted person-days used, from the work plan"). Point 4.

## Standing of this entry

Draft. A policy, not an invariant: a choice about how the team plans its research, which a later decision could change. The 20% is The Board's figure and is not checked against any cost or capacity data. It states no law.

## Not settled by this rule

- No context-map row is drawn yet from Project management to Technology research & experiments for the counts; the row is agreed (tech5-048) and is the cartographer's to draw.
- How a scouted topic's person-days are recorded against the share in the work plan (which record, by whom) is not stated.

## Governs

- [`../capabilities/research-agenda-setting.md`](../capabilities/research-agenda-setting.md)
- [`../capabilities/team-work-planning.md`](../capabilities/team-work-planning.md) (the counting only)
