---
id: tech:domain-model/review/tool-implementation-spec-round-3
status: draft
owner: Technical Team (Knowledge Engineering)
version: 0.1.0
---

# Round 3: the five objections left

Round 2 is done ([`round-2/`](round-2/)). Everything else has consent, some of it with wording conditions that the apply carries. Five objections are open. Each names what removes it. The member whose proposal is objected to answers: **accept** the removal condition, or **hold**, giving the hard constraint (with its source) that stops you, and what would move you. Members hold their positions unless new evidence moves them: no splitting the difference.

| # | Objector | Proposal objected to | What removes the objection | Answers |
| --- | --- | --- | --- | --- |
| O1 | Architecture & Standards | AAE's template `binding` block names Go or Angular | The block keeps only transport, `operation_id`, `extension_seam` and the UI action id; stack names go in a separate binding record | tech-ai-agent-engineering |
| O2 | Data Management & Security | DPT's step 22 item 8 has retention set by a steward | Name the retention-schedule entry id, never a period, or "not set" where no entry exists | tech-delivery-practices-tooling |
| O3 | Delivery Practices & Tooling | AAE Q1-A: one owner for every generator (MCP tool generation) | Split by output: KEN the compiler's intermediate model and shapes; DPT the OpenAPI, permissions, error and event generators and their checks; AAE the MCP catalog; AST the Go and Angular templates and platform foundation. Or A stands with a recorded domain-map change | tech-ai-agent-engineering |
| O4 | Knowledge Engineering | AST's `Binding` node and `binds` edge in a product's graph | Bindings stay in the register and the traceability manifest, or in a separate generated named graph | tech-architecture-standards |
| O5 | Knowledge Engineering | DMS's `classified_as` edge on an attribute | Data class is a field on the attribute row (attributes are rows, not nodes), unless The Board makes attributes nodes | bss-data-management-security |

Also, AAE: say whether you accept AST's binding record (O1) together with your own round 2 condition that the `Binding` record holds only version and stack (that condition and O4 may now point the same way).

## Output

Write `round-3/<your-agent-name>.md` (front matter `id: tech:domain-model/review/tool-implementation-spec-round-3-<your-agent-name>`, `status: draft`, `owner: <your domain>`, `version: 0.1.0`). Edit no other file. Reply with one line per objection you answer: accept or hold, and why.
