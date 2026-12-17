---
id: tech:domain-model/review/tool-implementation-spec-round-2
status: draft
owner: Technical Team (Knowledge Engineering)
version: 0.1.0
---

# Round 2: consent on the round 1 answers

Round 1 is done: six answers in [`round-1/`](round-1/). This round is the Technical agents' consent round (no objection, never a vote). Data Management & Security joins for the security, privacy and retention parts only, where Business Support's policies bind.

The [brief](BRIEF.md) and its ground rules still apply. Read all six round 1 files; read the specifications only to check a point.

## What round 1 agreed already

Every member raised the same conflict: **EP-OPS-06** (and, for three members, **EP-SEC-06**), approved standards, say API descriptions and permissions are generated **from the code**, while The Board chose contract-first everywhere. Every member recommends proposing an amendment to Standards in the same pull request as guide 5 rule 8. Treat that as the team's position unless you object.

## Gap numbering

Round 1 members each numbered their added gaps from G16. Refer to them by member and number: **DMS-** (Data Management & Security), **AAE-** (AI & Agent Engineering), **AST-** (Architecture & Standards), **DPT-** (Delivery Practices & Tooling), **EXI-** (Experimentation & Innovation), **KEN-** (Knowledge Engineering). For example, KEN-G16 is "scenarios have no stable ids". Where two members' gaps are the same, say so; the merged list keeps one.

## Questions

1. **Objections.** For each other member's proposal (guide wording, template field, schema type, gap) that touches your domain: consent, or object with the reason and the source that makes it a hard constraint. An objection names what would remove it. "I can live with it" is consent.
2. **Duplicates and overlaps.** Gaps or wording that two members proposed differently: which wording you can consent to.
3. **Questions for The Board.** Round 1 asked about 20 questions. Several are the same question (for example, reference architecture or standard; EP-OPS-06's amendment; graph store default). Propose which you would merge, keep or drop. Drop a question when a recorded decision (Technical domain map, 17 December 2026, The Board's 11 answers) already answers it, and say which answer. Keep only questions whose answer would change a guide's rule, a layer's shape or who owns something.
4. **Ownership.** Who owns the new method pieces: the data layer, formal rules, state machines, the UI layer, the design-system layer, the ontology compiler, the gates, the rewrite journey. Consent to or object to what round 1 proposed.

## Output

Write `round-2/<your-agent-name>.md` with front matter (`id: tech:domain-model/review/tool-implementation-spec-round-2-<your-agent-name>`, `status: draft`, `owner: <your domain>`, `version: 0.1.0`). Edit no other file. Reply with at most 200 words: your objections (none, or each in one line), and your merged list of questions for The Board in one line each.
