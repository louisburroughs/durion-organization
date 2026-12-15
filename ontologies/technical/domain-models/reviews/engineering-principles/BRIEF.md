---
id: tech:review/engineering-principles/brief
status: draft
owner: tech:domain/architecture-standards
---

# Engineering principles from Positivity's decision records: brief

**What this is.** The Board asked (15 December 2026) for the architecture decision records (ADRs) of Positivity's repository to become part of this ontology, so that they shape how the Technical Team and Product Teams work. The ADRs are in the private `durion` repository, `docs/adr/`, read at commit `e70fccb` (checked out at `/home/user/durion`). This repository is **public**.

**The Board's answers (15 December 2026):**
1. **Themed principles.** Write short, technology-neutral principles, grouped by theme. Put the citations (which ADRs each principle comes from) only in a **disposable side note**, `side-notes/<theme>.md`, which is deleted once the principles are approved.
2. **Business-domain ADRs** (inventory, customers, pricing, suppliers, tax, accounting and so on): keep only the general lessons any product could use; drop the product details.
3. **Authority.** The principles are **proposed standards**: guidance until Management's Standards subdomain approves them, binding after.
4. **Public repository.** Neutral wording only. Copy no ADR text, and do not name Positivity's modules, services, entities, events, endpoints or vendors in the principles file.
5. Superseded ADRs (0002, 0008, 0023) are not imported; where a current ADR has a section marked superseded, use only what still stands.

**Your task.** Read the ADRs on your list (the whole of each, but skim long examples). Write `principles-<theme>.md` in this folder and `side-notes/<theme>.md`. You are a domain agent: the principles are **Proposals** of yours, drawn from the evidence in the ADRs. Invent nothing that the ADRs do not support, beyond phrasing it without technology.

**Extract the spirit, not the technology.** Ask of each decision: what problem did it solve, what rule would solve it in any stack? Example: "UUID v7 identifiers" becomes "identifiers are globally unique, never reused, assigned by the system that owns the record, and sort by creation time where order matters". "Angular effect cancellation" becomes "a screen discards a stale answer when a newer request has replaced it". Merge ADRs that share one spirit into one principle. Drop decisions that are only about one tool's mechanics and carry no lasting rule (say so in the side note).

**Format of `principles-<theme>.md`:**

```
---
id: tech:review/engineering-principles/<theme>
status: draft
owner: <your domain id>
---
# <Theme>: proposed engineering principles
<two-sentence introduction>

## EP-<THEME CODE>-01 <short title>
**Principle.** One or two sentences, imperative, testable.
**Why.** One to three sentences: the problem it prevents.
**Technical Team.** What it asks of the Technical Team (practices, reference patterns, tooling, review).
**Product Teams.** What it asks of a Product Team building a product.
**Applies to.** The subdomains or candidate capabilities of this repository it governs, by graph id where you can find one (grep the graph.yaml files; do not read them whole).
```

Aim for one principle per distinct idea: typically 5 to 15 per theme. Write plainly (the `write-plainly` skill): short sentences, everyday words, each term explained once.

**Format of `side-notes/<theme>.md`** (disposable; one line per principle): `EP-XX-01: ADR-0013, ADR-0027 (docs/adr/<file>) — one line on what was generalised; dropped: ...`. At the end, list ADRs on your list that gave no principle, with the reason. Start the file with: "Disposable: delete when the principles are approved (The Board, 15 December 2026)."

**Rules.** Write only your two files. Do not edit graphs, catalogs, domain maps or tool designs. Keep your report back under 150 words: the number of principles, any ADR you dropped, any cross-team conflict (for example with Business Support's security and privacy policies, which bind as they are), and questions for The Board.
