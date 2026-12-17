---
id: tech:domain-model/review/tool-implementation-spec-round-2-bss-data-management-security
status: draft
owner: Business Support Team (Data Management & Security)
version: 0.1.0
---

# Round 2: Data Management & Security on the round 1 answers

Cross-team input from `bss-data-management-security`, for the security, privacy and retention parts only. Everything that is not a quotation of an accepted policy or a recorded decision is a **Proposal**. My hard constraints are H1 to H11 in my [round 1 answer](../round-1/bss-data-management-security.md); I cite them by number.

## In short

I consent to almost everything that touches my domain. I raise **one objection**, which one change of wording removes: a retention period is never a product's measurable requirement (DPT, step 22 item 8). My other points are **conditions of consent**: small additions that carry a policy that already binds. I also **withdraw or narrow** three of my own round 1 proposals where another member's wording is better or an approved standard already covers the point.

I consent to the team's position on **EP-OPS-06 and EP-SEC-06**: propose the amendment to Standards in the same pull request as guide 5 rule 8. For EP-SEC-06, my condition is that only the source moves. The amendment keeps one machine-readable permissions file per product, never hand-written, checked for drift, with every operation's permission declared (H1, H3).

## 1. Objections and consent

### Objection

| # | Proposal | Why | Source (hard constraint) | What removes it |
| --- | --- | --- | --- | --- |
| O1 | DPT, guide 8 step 22 item 8: "retention" listed among each operation's measurable requirements, with a threshold "set by a steward" | Retention periods and legal holds are set once, in Records management & retention, for everything Durion holds. The holder only carries them out. A product steward who sets a period creates a second retention rule. | H8 (`bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`) | Take "retention" out of the list. Add: "Name the retention-schedule entry that applies, by id, never a period. Where no entry exists, record it as *not set* and ask Records management & retention." |

### Conditions of consent

| # | Proposal | I consent if |
| --- | --- | --- |
| C-a | KEN P1, attribute row (class per EP-SEC-11) | The row also says **whether it can hold personal data**. Class and personal data are separate facts: masking before reverse engineering (H10) and the 1,133 personal-data permissions rest on the second. The class is proposed by the owning part and approved by the Data steward, never by an AI (EP-SEC-11; KEN P4 already says this). |
| C-b | KEN P3, `refers_to` with `on_delete: restrict or transfer, never cascade` | It does not block disposal under the retention schedule or a deletion a privacy law requires. Disposal is **its own recorded operation**, and it checks for a legal hold first (H8). Which US state privacy laws apply to Positivity's customers is still parked (E-02, E-03). |
| C-c | AST C3 (store-level tenant isolation, PostgreSQL row-level security as the candidate) | The tenant the store filters on is set only from the verified identity, never from the request (H4, EP-SEC-04), and a missing tenant shows nothing (EP-ARC-15). With that, I consent to C3 A, and it settles the store side of my C1. |
| C-d | EXI, guide 8 step 3 wording (masked artifacts, team's own environment, no values copied) | Add: "Send nothing to a hosted AI provider without an approved data-handling entry" (H11). |
| C-e | DPT C2 (gates: some block, some start as warnings) | A gate that starts as a warning never makes the policy behind it a warning. A sensitive value in a log or a cross-tenant read found in a running product is a policy breach. A suspected real leak goes to Security operations & incident response as an incident (H6). |
| C-f | DPT G22 and BE-G7 supply-chain outputs | A vulnerability found by a scan is tracked in Security operations & incident response, with one notice to the owning team (Data Management & Security scope). The scan is the team's own check; the tracking is not a second copy of it. |
| C-g | Amending EP-SEC-06 | As stated in "In short": only the source moves. |

### Consent, no condition

- **AAE**: G16 (keep `ai_agent`, `on_behalf_of`, `approval`); guide 5 "Generate MCP tools from the same revision", items 1 to 6 (item 2 carries H1; item 3 carries H7; item 5 carries H6); the error-vocabulary rule that `not-permitted` may answer 404 where the record's existence must not be disclosed; G20 outcome lookup.
- **AAE G19 (system and event-consumer callers).** Consent. AAE says the policy content is mine. My proposal: a system or event-consumer caller has a **registered service identity** (Identity & access management creates it; EP-SEC-09). It **acts for a named accountable person or carries an exception record** (runtime access rules 8 and 9). It gets only the permissions the operation lists.
- **AST**: C4 A (cite EP-UX-12 and Business Support's policies, not the specification's sentence); G22 (any retrieval index is a runtime component, and the hosted-AI-provider policy applies, H11); C2 A.
- **DPT**: C3 (a), the gate exception is EP-ARC-04's record plus scope and compensating tests, with security and privacy exceptions going by the one route (H9). This is the same as my round 1 C2. Step 22 item 9, telemetry with no sensitive value (EP-SEC-14).
- **EXI**: K2 A (pilots that use real rules run in the Product Team's own sandbox; Technical sandboxes stay synthetic); step 22 item 9 (where the work runs). I do not need K2 B. Whether masked product material may enter a Technical sandbox is already answered: The Board's open-register-4 answer (masking first) together with the sandbox policy, point 4 (`ontologies/technical/knowledge-catalog/policies/tools-development-sandboxes-are-non-production.md`).
- **KEN**: P4 envelope (`classification` as `x-durion-class`, the four classes) and K6 A; Q3 A (attributes as rows, not nodes), provided the export can show an attribute's class to a query (KEN's named-graph expansion is enough).

### Round 1 proposals I withdraw or narrow

- **My schema edges** `classified_as` and `retained_under`: withdrawn. KEN's attribute row and record fields carry the class and the retention-schedule entry id. I keep only the **audit requirement** as a record kind (not necessarily a node) for KEN to place.
- **My browser-storage proposal** ("nothing above Internal in browser storage"): **narrowed**. Browser and device storage is already governed by EP-UX-12 and EP-SEC-13 (no revealed value, never the most sensitive class, unreachable after sign-out). My proposal was stricter than an approved standard, which would be a new rule. DMS-G17 now covers only **URLs, analytics events and telemetry**. There, privacy point 8 and AI log rule 7 give de-identification but no rule for what may appear. Security policy & risk will write that rule.
- **My `reveal: true` template field**: the same as AAE-G18. Keep AAE's wording, adding "never cached in the browser" from EP-SEC-13.

## 2. Duplicates and overlaps

| Merged gap | Same as | Wording I consent to |
| --- | --- | --- |
| Reveal flag | DMS template item, AAE-G18 | AAE-G18, plus "never cached in the browser" (EP-SEC-13) |
| Service and agent callers | DMS-G20 (second half), AAE-G19 | AAE-G19, with my policy content above. DMS-G20 keeps only the first half: which identity authority a product names (EP-SEC-01) |
| Gate exceptions | DMS C2, DPT-G19 / C3, AST hard constraint 1 | DPT C3 (a) |
| Tenant isolation | DMS-G8 and C1, AST-G20 and C3 | One gap, two parts: tenant from identity only (DMS C1 A) and isolation in the store (AST C3 A), with condition C-c |
| Browser storage | DMS-G17, AST C4 | AST C4 A for storage; DMS-G17 narrowed to URLs, analytics and telemetry |
| Classification | DMS-G16, KEN P1 and P4, KEN K6 | KEN P1 and P4, with condition C-a (personal-data flag kept) |
| Measurable requirements and audit | DPT G7 parts, DMS G7 parts | DPT step 22 item 8 with O1 removed; the audit requirement stays DMS (an audit requirement plus a retention-schedule entry id) |
| Contract-first against standards | AAE C1, DPT C1, AST C1, KEN K1 | DPT C1 (a), with condition C-g |
| Hosted provider for retrieval or reverse engineering | AST-G22, EXI step 3, DMS H11 | Covered by C-d and AST-G22 |

DMS-G18 (denied attempts and audit failure) and DMS-G19 (threat model, with the threats the specification misses) have no duplicate; they stay.

## 3. Questions for The Board

**Drop, because already answered** (Technical domain map, 17 December 2026):
- **Graph store default** (AST Q2): answered by point 9. An ADR records the choice; the team's recommendation goes into the ADR.
- **Contract-first itself:** point 4. What is left is EP-OPS-06's amendment (kept below as Standards' question).

**Merge and keep** (each changes a guide's rule, a layer's shape or an owner):

1. **Amend EP-OPS-06 and EP-SEC-06** to "generated from the authored contract source" (AAE Q3, DPT Q1, AST Q4, KEN K1). Recommended: yes, in the same pull request. Standards approves.
2. **How binding are the Go and Angular bindings, and who fixes the OpenAPI dialect** (AST Q1, EXI Q1, DPT Q3). Recommended: a reference architecture adopted by each product's ADR.
3. **Gates in a new repository: which block from the start** (DPT Q2). Recommended: DPT (a).
4. **What *deprecated* maps to in OKF** (KEN Q1).
5. **How far formal rules go** (KEN Q2).
6. **Data-layer shape: are attributes nodes, and is the tool design still one file per capability** (KEN Q3, AAE Q2). Both are layer shape; ask them together.
7. **Ownership inside the Technical Team: the compiler and the design-system layer** (AAE Q1, AST Q3).
8. **The rewrite journey: a new Product Team journey, and stage 19 of the existing-product journey** (EXI Q2, EXI K1). Merged because both change journey stages.
9. **Who asks for Positivity's reverse engineering to start** (EXI Q3). Keep. From my side: a hosted model for that work also waits on the IP terms needed for a data-handling entry (data-sent-to-a-hosted-ai-provider, rule 4(g)).
10. **Is SilverGraph single-tenant** (DMS Q1). Keep. Recommended: C, single tenant with a fixed tenant id on every query and record. It also fixes what condition C-c filters on for the reference.

## 4. Ownership

I consent to round 1's split, with these points from my side:

| Piece | Round 1 proposal | My position |
| --- | --- | --- |
| Data layer | Knowledge Engineering method; each product writes its own records | Consent. Each attribute's **class is approved by the Data steward** (Data governance & stewardship); the retention-schedule entry comes from Records management & retention; the product carries both out. |
| Formal rules, state machines | Knowledge Engineering | Consent. Outside my domain. |
| UI layer | Knowledge Engineering method, linked to the business layer (with Architecture & Standards) | Consent. A view's fields take their class from the data layer; route guards are for navigation only, and the server decides (EP-SEC-08). |
| Design-system layer | Architecture & Standards, per product with a shared catalog | Consent. Outside my domain. |
| Ontology compiler | AAE Q1 or KEN | No position; outside my domain. |
| Gates | Delivery Practices & Tooling supplies them; the Product Team runs them in its own pipeline | Consent. **The content of the security gate** (tenant isolation, redaction, reveal exclusion) follows Business Support's policies. **Its exceptions** go to Security policy & risk on the one exception record (H9). |
| Threat model (DMS-G19) | Not proposed by others | Each product's threat model is the Product Team's work. Security risk assessment is offered by Security policy & risk as a service, not a gate. |
| Rewrite journey | A new Product Team journey (EXI Q2 B) | Consent. My only stage-level interest: masking (H10) and the hosted-provider entry (H11) come before any reverse-engineering stage. |

None of this moves a responsibility between teams.

## Cross-team conflicts

None new. O1 changes a specification's outcome (what a product records as retention), so it should be settled in this round, not parked. Conditions C-b and C-c change no journey's stages and no capability's owner; if they are not taken now, park them in the Technical domain map's open questions.

## Open questions and knock-on effects

- **Policy work in my domain** (no Board needed): the rule for URLs, analytics and telemetry (narrowed DMS-G17); denied attempts and audit failure (DMS-G18); a retention-schedule entry for business audit records; the service-caller content for AAE-G19.
- **Files a change would touch, beyond round 1's list:** none. O1 touches only DPT's proposed step 22 item 8.
