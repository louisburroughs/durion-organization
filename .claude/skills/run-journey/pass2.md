# Pass 2 brief: competency questions for one journey

The journey your prompt names now has, for every capability it uses, a catalog entry, a specification, a contract and a tool design (`ontologies/<team>/knowledge-catalog/` and `tools/`; start at each `index.md`), and the graphs hold their rules, documents, terms and typed edges. Review notes so far: `ontologies/<journey team>/domain-models/reviews/<journey-slug>.md`.

Your task, for YOUR TEAM's part of this journey:

1. **Competency questions.** Propose 5 to 6 questions a person doing or automating this work would ask of the ontology (a mix: what must be true before X; who is accountable; what is affected if rule Y changes; what crosses a boundary; what happens when Z fails). Word each question as a person outside the specialty would ask it (`.claude/skills/write-plainly/SKILL.md`). Test each against the graph, catalog and tools files only, never from outside knowledge. Add them to your team's `domain-models/competency-questions.md` in exactly the format of the existing questions in `ontologies/management/domain-models/competency-questions.md` (heading with an id `<prefix>-<journey word>-NN`, kind, asked by, answered today yes/partly/no, how, answer, gap), under a new line saying they are for this journey, proposed and tested by you on the date of the run, Proposals, none agreed. If your team's file does not exist, create it with the same front matter (`id: <prefix>:domain-model/competency-questions`, `status: draft`, `owner: Management Team (Governance)`, `version: 0.1.0`) and intro. Edit no other existing text in it.
2. **Only if your prompt says so:** external-constraint rules from the new research notes.

Do not edit any other file. Do not run git. No personal data. Write a notes file (valid YAML, every string quoted) at the path your prompt gives:

```yaml
run: "<run name>"
files: ["..."]
questions: {yes: 0, partly: 0, no: 0}
for_steward: [{question: "...", would_change: "..."}]   # only NEW points that would change a stage, an owner or a specification outcome; do not repeat the review notes
parked: [{point: "...", park_in: "..."}]
```

Reply in under 100 words.
