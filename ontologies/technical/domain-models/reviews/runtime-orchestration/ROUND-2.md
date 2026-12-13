---
id: tech:domain-model/review/runtime-orchestration-round-2-brief
status: draft
owner: Technical Team (Knowledge Engineering)
version: 0.1.0
---

# Round 2 (consent): runtime orchestration and the product-ontology guidelines

Read [the ledger](LEDGER.md), the other members' files in `round-1/` (including Data Management & Security's input) and, where it bears on your answer, the [research note](../../../rag/sources/research-notes/runtime-orchestration-primary-sources.md). The ground rules of [the brief](BRIEF.md) still hold.

**Agreeing is not the aim.** Keep your position unless something new moves it. Another member repeating itself is not new evidence; the research note and another member's hard constraint you had not seen may be.

## Do this

1. For each other Technical member, restate its answer in one line as "wants *position* to protect *interest* within *hard constraint*", and name the worst outcome it is trying to prevent.
2. Say whether you can live with each other member's answer. If not, give your objection and which of your hard constraints it breaks. On a point outside your domain, say so and stand aside.
3. Answer the five differences in the ledger ("Differences to settle in round 2") that touch your domain:
   1. exit codes for the check scripts;
   2. guide 5: one section or two, and whether a rule 26 is needed (AI & Agent Engineering and Architecture & Standards: say how your two proposals fit together, and give the wording you could both accept);
   3. where generated operation and permission nodes live;
   4. n10s or any second validator as an extra check;
   5. Knowledge Engineering's "Decision Definition" concept type.
4. Check your answer against Data Management & Security's conditions (graph store, permission nodes, IRIs, telemetry) and say whether it meets them.
5. If you change your position, show it: `previous`, `updated`, `new_evidence` (a fact, source, recorded decision, constraint or option you did not have in round 1), and `constraint_check` (each of your hard constraints, and how the new position meets it). With no new evidence, the change does not count.

## Output

Write `round-2/<your-agent-name>.md` (front matter `id: tech:domain-model/review/runtime-orchestration-round-2-<your-agent-name>`, `status: draft`, `owner: <your domain>`, `version: 0.1.0`). Reply in at most 200 words: objections left (or none), position changes with their new evidence, and your answer on each of the five differences in one line.
