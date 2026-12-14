---
id: tech:domain-model/review/runtime-orchestration-round-2-tech-knowledge-engineering
status: draft
owner: Technical Team (Knowledge Engineering)
version: 0.1.0
---

# Round 2: Knowledge Engineering

Everything here is a **Proposal**; every guideline item stays *Proposed*.

## 1. The other members, restated

| Member | Wants ... to protect ... within ... | Worst outcome it prevents |
| --- | --- | --- |
| AI & Agent Engineering | one guide 5 section of ten safeguards for choosing tools at run time, to protect safe, provider-independent tool choice, within guide 5's Established authorization rule and the mode decision | a model's confident choice running a tool above its capability's mode or past authorization |
| Architecture & Standards | a reference architecture plus rule 26, recorded per product in ADRs, to protect Product Teams' freedom and provider swaps, within Standards' sole approval and the optional tooling decision (11 Dec) | a guideline that locks products to one provider or to Jev, which is unverified |
| Delivery Practices & Tooling | numbered revisions behind one pointer and three check outcomes, to protect a trustworthy pipeline and rollback, within Product Teams running their own pipelines | a green run that hides a crash, or a bad revision that cannot be rolled back |
| Data Management & Security (input) | guidelines that point to Business Support's policies and set none of their own, to protect personal and customer data, within the binding security and privacy policies | personal data leaving the Product Team's environment through a store, a node, an IRI or telemetry |

## 2. Can I live with each?

- **AI & Agent Engineering:** yes. Its item 6 ("each decision has a versioned definition") is my Decision Definition; it asked where it lives, and my answer is below.
- **Architecture & Standards:** yes, if rule 26 is worded as below. "Record each runtime choice as an ADR" sits beside, not instead of, a decision definition (see 3.5).
- **Delivery Practices & Tooling:** yes. I read its "promotion counts only runs that ended in 0 or 1" as: an exit 1 breaks the clean-run streak, an exit 2 or 3 neither counts nor breaks it. If that reading is right, it meets my constraint that a clean result never hides a crash.
- **Data Management & Security:** yes; its policies are outside my domain and I stand aside on them.

No objections left.

## 3. The five differences

1. **Exit codes.** The guidelines name three outcomes (passed, findings, could not run), not numbers. For this repository: 0 passed, 1 findings, 2 could not run, and 3 accepted as a time-out, documented as a kind of "could not run". pySHACL's own 3 means an unimplemented SHACL feature (research note, finding 23); our scripts call pySHACL as a library, so its code never reaches CI, but the shapes README should say our 3 is not pySHACL's 3.
2. **Guide 5.** Mostly outside my domain (AI & Agent Engineering, Architecture & Standards). Semantics view: **one section**, AI & Agent Engineering's ten items as its body, with Architecture & Standards' "read generated views, never the source" added as an eleventh item and its ADR item kept as the closing line. A rule 26 is not needed for my items (they extend rules 20, 23 and 25), but I can live with one worded as: *Proposed:* "A runtime reads the ontology only from a published, generated revision and never writes to it. A model's choice is a proposal until it is checked against the permitted candidates and authorized when the tool runs."
3. **Operation and permission nodes.** In their own **generated named graph**, apart from the asserted and the inferred graph; a product may publish or withhold it on its own. Changed position, below.
4. **A second validator.** Wording I can accept with all three others: "Use one reference SHACL validator. Another engine may run as an extra check, never as the result of record or a gate; if it runs, test that both give the same findings on the seeded faults." Name the pattern, not n10s.
5. **Decision Definition.** Keep it as a catalog concept (`type: Decision Definition`, `plk:decision-definition/<slug>`) in guide 8 step 16; AI & Agent Engineering's item 6 links to it. It is neither a DDR (a choice made once) nor an ADR (a product's architecture choice): it describes a choice the runtime makes again and again. Whether it is a new OKF type or a profile of `Decision` stays my open question 1.

## 4. Data Management & Security's conditions

- **Graph store:** met. The export holds the ontology, not customer data; queries run from approved templates (step 20), and authorization is checked live (guide 5). I add: "the store runs inside the Product Team's environment, with the caller's access and tenant scope."
- **Permission nodes:** met. Add to step 18: "A Permission node names a permission and the operations it covers, never who holds it."
- **IRIs:** met. Add to guide 1: "An identifier never contains personal data (no names, emails or account ids)."
- **Telemetry:** outside my domain. My guide 3 item already says a model's judgement is never written into the graph; I agree telemetry never changes the catalog or graph by itself.

## 5. Position change

- **previous:** operation and permission nodes generated and kept in the product's graph with `sources`; a private named graph only if Data Management & Security objected.
- **updated:** generated into their own named graph, separate from asserted and inferred facts, published or withheld by the product.
- **new_evidence:** Data Management & Security's round-1 condition (permissions only, never who holds them; no personal data leaving the Product Team) and AI & Agent Engineering's separate-graph proposal, both unseen in round 1. A separate graph lets a product meet the condition without touching the asserted graph.
- **constraint_check:** wording *Proposed* and from a decision once recorded (met); tooling optional for products (met, the graph is only made if the product generates nodes); derived or generated facts apart from authored ones (met, own graph); RDF generated, never authored (met); `durion` evidence only (met, nothing copied); this repository's private tool facts unchanged (met).
