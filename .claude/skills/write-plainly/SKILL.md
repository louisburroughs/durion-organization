---
name: write-plainly
description: 'Write anything people will read (guides, READMEs, domain maps, catalog entries, review notes, decisions, research reports, questions to The Board) clearly and briefly, for readers who are not specialists. Specialist documents are referenced, not copied, and their meaning is said simply. Use whenever a skill or agent writes or rewrites prose.'
---

# Write plainly

**Assume the reader is not a specialist.** They know Durion but not law, accounting, ontology engineering or software design. They should understand each sentence the first time they read it.

## Rules

1. **Say the point first.** Open with what the reader needs to know or decide. Background comes after, if at all.
2. **Be brief.** One idea per sentence, one topic per paragraph. Aim for sentences under 25 words. Cut words that add nothing: "in order to", "it should be noted that", "with respect to".
3. **Use everyday words.** Write "use", not "utilize"; "before", not "prior to"; "must", not "shall". Prefer active verbs: "Payroll pays the bonus", not "the bonus is paid".
4. **Explain every term the reader may not know**, once, the first time it appears, in a few plain words. Link the glossary entry if there is one. Don't use an abbreviation without spelling it out first.
5. **Ids and codes come after the words.** Name the thing plainly, then give its id: "the hiring journey (`pt:journey/member-hiring`)". Never let an id stand alone in a sentence a person must understand.
6. **Use lists and tables for steps, options and comparisons**, not long paragraphs.
7. **Say what something means in practice.** For a rule, a decision or an option, add what changes for the reader: what they must do, can do, or must not do.

## Specialist documents: reference them, then simplify

A guide, entry or report often rests on a document only a specialist reads in full: a law or regulation, a standard, a contract, a schema, the operating model, a research note.

- **Reference it; don't copy it.** Give its name, where it is (a RAG id, a repository path or a URL) and, for a legal source, its jurisdiction.
- **Say in one or two plain sentences what it means for the reader.** For example: "US federal law requires the employer to check a new employee's right-to-work documents within three business days of the hire (research note `mgmt:rag/research-note-employment-eligibility`, finding 6)." Keep the precise wording in the source, not in the guide.
- **Don't simplify away a duty, a limit or a condition.** If the plain version would lose something that matters, say so and point to the source: "There are exceptions; see …".
- **Never invent a meaning.** If the source is unclear or the repository holds no source, say that and leave it as an open question. Simplifying is not a licence to fill gaps.

## What keeps its format

Files that machines read (YAML, JSON, Gherkin keywords, Graphviz, front matter) keep the format their template or schema sets. Their human text (labels, descriptions, `when_to_use`, scenario wording, permission descriptions) follows the rules above.

Precision still wins over brevity where the two conflict: never drop a jurisdiction, a citation, a "Proposed" or "draft" label, or the line between fact and proposal to make a sentence shorter.

## Check before you finish

- Could someone outside the specialty explain each paragraph back after one reading?
- Is the point in the first sentence?
- Is every specialist term explained or linked, and every specialist document referenced rather than copied?
- Can any sentence, paragraph or section be cut without loss? Cut it.
