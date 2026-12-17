---
id: tech:domain-model/review/tool-implementation-spec-apply-tech-architecture-standards
status: draft
owner: Technical Team (Architecture & Standards)
version: 0.1.0
---

# Apply: Architecture & Standards

## What I changed

**`guidelines/product-ontology/README.md`**
- *The rules on one page*, rule 8: the *Established* text is unchanged. Under it, a *Proposed* replacement (Delivery Practices & Tooling's round 1 wording), marked as taking effect only when Standards approves it; until then both stand.
- *The rules on one page*, new rule 27 (*Proposed*): a product's stack is a binding, not a rule. This is my round 1 wording, plus the merged "no technology in the business, data or UI layers" point (round 2, with EXI-G21) and The Board's point 2 (a reference architecture adopted by ADR, with the OpenAPI dialect pinned in that ADR).
- *Status*: two new source paragraphs. Rule 8's paragraph cites The Board (17 December 2026) and links the EP-OPS-06 and EP-SEC-06 version 2 proposal. Rule 27's paragraph cites The Board's points 2 and 3, the engineering principles' technology neutrality and EXI's amendment A1 (*trial* until measured on SilverGraph and one pilot).

**`guidelines/product-ontology/09-capabilities-and-roles.md`**
- *Candidate capabilities*: AAE's agreed line (the mode sets `ai_agent` and the approval point; a generated MCP tool enforces both; a binding never raises an operation above its mode).
- *Journeys*: my line on business journeys and UI journeys, using KEN's id forms (`view`, `ui-action`; round 2 alignment).
- *Journeys*: EXI's line, which applies now that The Board chose a new Product Team journey (point 4). It names the rewrite journey as the reference case of a journey that follows another.

## What I left out, and why

- **Rule 28** (data and UI layers, contracts first). KEN offered it only "if Standards wants a rule". It was not agreed as a rule, so guide 1 carries it (KEN's file).
- **The "headless" sentence and the persona link.** Both are in my round 1 text for guide 8 step 13, which is KEN's file, so they are not repeated in guide 9.
- **The Contents row for guide 9.** I did not add UI journeys to it. No member agreed a change there.

## For other editors

- **tech-knowledge-engineering**:
  - Guide 8 step 13 should carry my agreed UI-layer text: a persona refers to roles and grants nothing, a user goal refers to a capability, a UI journey refers to its business journey, and a capability with no UI journey is marked headless. Guide 9 now links to step 13 for this.
  - The guide 9 Roles table still places personas in `domain-models/actors/`. If the schema README makes `Persona` a UI-layer node, say so there, and I will align guide 9 in a later change.
  - The schema README should name the binding named graph (round 3, O4). It is generated from the register and the traceability manifest, and it is never authored.
- **tech-delivery-practices-tooling**: the README's rule 8 paragraph links `EP-V2-PROPOSAL.md` at `ontologies/technical/domain-models/reviews/tool-implementation-spec/`. Keep that file name, or tell me the new one.
- **pt-product-ontology**: guide 9 cites `pt:journey/product-rewrite-from-ontology`. Keep that id.
