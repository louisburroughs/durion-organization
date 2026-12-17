---
id: tech:domain-model/review/tool-implementation-spec-round-1-tech-experimentation-innovation
status: draft
owner: Technical Team (Experimentation & Innovation)
version: 0.1.0
---

# Round 1: Experimentation & Innovation on the backend and frontend ontology specifications

Everything below the "From the repository" section is a **Proposal** unless it quotes a recorded decision. Every guideline item is tagged *Proposed*.

## Answer

Rebuilding Positivity in Go and Angular is a **technology transfer**: moving an application to another technology without losing its ontology. That is my domain's subdomain *Technology portability & migration methods*. The **reverse-engineering method** itself is not mine: it sits in Knowledge Engineering's *Ontology engineering methods* (`tech:capability/reverse-engineer-existing-product`, accepted). So my part is three things:

1. how the rewrite is run as a **series of measured experiments** (pilot slices), not a big-bang build;
2. **where** those experiments run and with what data (my *Tools-development sandboxes*);
3. what the **new Positivity repository** needs from the guidelines so the transfer keeps the ontology.

Both specifications already say the old code is evidence, not authority (backend spec section 17, step 1; frontend spec section 15). That agrees with our Established rules 2, 5 and 6 and with the accepted reverse-engineering entry. What they lack is how a rewrite runs beside the old product, how a recovered behaviour is kept or dropped, how a pilot is measured, and where it may run. I add those as gaps G16 to G21.

## From the repository

- **My subdomain's capabilities** (`ontologies/technical/domain-models/capability-map.md`, Experimentation & Innovation): *Migration method development*, *Technology transfer experiments* (trial transfers in a sandbox; a role judges whether each preserved the ontology), *Technology transfer support* (the Product Team carries out its own transfer), *Portability pattern capture*, *Cross-team migration method* (only for a change every team must make by a fixed date; offered only after a trial, Experimentation & Innovation 8). Also *Cross-context validation* and *Sandbox provisioning*.
- **Context map** (`ontologies/technical/domain-models/context-map.md`): *Technology portability & migration methods* reaches the Product Team two-way with "technology transfer support" (row at line 205); transfer experiments come from *Technology research & experiments*; portability patterns go to *Reference architectures & patterns*.
- **Reverse-engineering method** (`ontologies/technical/knowledge-catalog/capabilities/reverse-engineer-existing-product.md`, accepted 1.0.0): AI-led and human-approved; drafts are proposals the Product Team reviews; the Technical Team reads a product's artifacts only at the team's request (Product Ontology 17; Q-126); personal data is masked first (C-05, a Business Support privacy rule); tooling reads artifacts only inside the Product Team's own environment and drafts carry no values (P-69).
- **Sandbox policy** (`ontologies/technical/knowledge-catalog/policies/tools-development-sandboxes-are-non-production.md`, accepted): Technical sandboxes hold only synthetic data, the team's own test accounts, public data about no person and Durion's own non-personal artifacts (point 4). A copy of a product's application counts only if it is code, configuration and schema, has no secrets or production addresses, holds no personal data, and the owning team agreed (P-21). Product Teams keep their own sandboxes. A validation may run in a willing Product Team's own sandbox under that team's data rule (Q-126; `cross-context-validation` contract, guarantee 10).
- **Product Team journey** *Building the ontology of an existing product* (`ontologies/product-team/domain-models/journey-map.md`, from line 1439): 24 stages, ending with "Adoption of the bundle as the team's working source". Stage 19 is "Alignment of existing API documentation and permissions", which assumes the old code's contracts become the source. Stage 24 carries a gap: all at once or domain by domain is not decided.
- **Engineering principle EP-ARC-07** (`ontologies/technical/knowledge-catalog/policies/engineering-principles-architecture.md`, accepted): a breaking change is planned as a migration with a defined overlap. It applies to my subdomain by name.
- **Guide 8**: step 3 (inventory, currency column), step 16.3 (the old id goes in `x-durion-source-ids`), step 22 (tools; item 1 still says OpenAPI is generated from the implementation).
- **The Board, 17 December 2026** (Technical domain map, Decisions from review): rewrite of Positivity, starting with reverse engineering carried down to tool generation; a new Positivity repository created when reverse engineering starts; contract-first everywhere; SilverGraph is the reference. Who owns the Positivity IP is still undecided (CLAUDE.md, Known gaps).

## From research

No outside research was needed for this part. The two specifications are evidence in the Technical RAG (`tech:rag/backend-business-ontology-specification`, `tech:rag/frontend-ontology-specification`), cited by section.

## 1. Gaps

**Gaps in the list:** none of G1 to G15 is in my part. On G15 (fit with sourcing) I add one point for `tech-ai-agent-engineering`: a pilot slice for the Go and Angular generators must be a capability whose realization is *build*; a *buy* or *provider hand-over* capability tests a bought product's contract points instead.

**Gaps the list misses:**

| # | Gap | Current state | Who it is for |
| --- | --- | --- | --- |
| G16 (tech-experimentation-innovation) | **No journey for rewriting a product on a new technology from its ontology.** The existing-product journey ends when the bundle becomes the working source, and its stage 19 aligns the *old* code's API documentation, which contract-first replaces. | Neither specification has a journey either; backend section 17 and frontend section 15 are task lists. | Product Team journey; needs agreement from `pt-product-ontology` and `pt-product-development` |
| G17 (tech-experimentation-innovation) | **Behaviour disposition.** Each behaviour recovered from the old product needs a record: kept, changed or dropped, with the decision behind it. Frontend spec 15 says "preserve required behavior only when supported by approved product decisions", but neither spec has a record for it. A difference found by running old and new side by side is a question for the steward, never an automatic failure. | No record kind. `x-durion-source-ids` traces an id, not a disposition. | Record kind: `tech-knowledge-engineering`; the decision: the Product Team |
| G18 (tech-experimentation-innovation) | **Coexistence and cut-over.** The old product keeps running while the new one is built. Neither spec covers running both, moving data, the switch, the way back, or retiring the old code. | EP-ARC-07 requires a defined overlap. Journey stage 24 leaves "all at once or domain by domain" open. | Product Team (its product, its switch); method: my subdomain |
| G19 (tech-experimentation-innovation) | **Pilot measurement.** Backend spec 17 step 6 and frontend spec 15 step 5 list what to measure (agent tokens and correction cycles, generation and test time, semantic defects, architecture violations, deployment resources, regressions) but give no baseline, no target, no owner and no record. | None. No figure may be invented here. | My subdomain (record and method); targets: a steward |
| G20 (tech-experimentation-innovation) | **Where pilots run and with what data.** Backend spec 17 step 5 pilots an accounting posting "using the domain owner's actual financial rules"; neither spec says in which environment or with which data. | Our sandbox policy and C-05 and P-69 decide it. | My subdomain; `bss-data-management-security` for the data |
| G21 (tech-experimentation-innovation) | **No check that the ontology survives the transfer.** Backend spec section 2 separates the business ontology from the Go binding, but nothing tests that the business, data and UI layers name no technology. Without that, the next transfer (off Go or Angular) loses the ontology. | Engineering principles are technology-neutral; my subdomain's purpose is "without losing its ontology". | Check: `tech-knowledge-engineering` (validation tooling); method: my subdomain |

## 2. Guideline wording (all *Proposed*)

**Guide 8, step 3, new paragraph after the inventory table.**
> *Proposed:* **When the product will be rebuilt on a new technology,** its code, generated contracts and screens are evidence of behaviour, never the target. Draft from them only at the team's request, from masked artifacts, inside the team's own environment, and with no values copied. Give each behaviour found a disposition (kept, changed or dropped) and the decision behind it. List a conflict between code and documents as a gap for the steward.

Source: The Board, 17 December 2026 (rewrite of Positivity); Product Ontology 17 and Q-126; C-05; P-69; rules 2, 5 and 6 (Established). Evidence: backend spec 17 step 1, frontend spec 15.

**Guide 8, step 3, inventory table, new row.**
> | Disposition | *Proposed, rebuild only:* kept, changed or dropped, and the decision record that says so |

**Guide 8, step 22, new item 8.**
> *Proposed:* **Rebuilding on a new technology: pilot first.** Before generating the whole product, generate and test a few pilot slices, one for each kind of behaviour the product has (for example a simple record with create, read, update and delete; a multi-step transaction; a workflow heavy with conflicts and errors). The team chooses them from capabilities whose records are approved and whose realization is *build*. Record for each pilot what it tests, the ontology revision it was generated from, what was measured, the baseline from its first run, and the outcome (adopt, revise or drop). Targets are set by a steward after the baseline, never assumed. Then change one ontology record on purpose, regenerate, and check that only the expected outputs change.

Source: The Board, 17 December 2026; rule 26 (a published revision); my subdomain's *Technology transfer experiments*. Evidence: backend spec 17 steps 4 to 6, frontend spec 15 steps 3 to 5.

**Guide 8, step 22, new item 9.**
> *Proposed:* **Where the work runs.** The generators and checks are developed in the Technical Team's tools-development sandboxes, on synthetic data only. A product's pilots run in the Product Team's own product-development sandbox, under that team's data rule. A copy of the product's code enters a Technical sandbox only as code, configuration and schema, with no secrets, production addresses or personal data, and with the team's agreement.

Source: sandbox policy points 2 and 4 (accepted); P-21; Q-126.

**Guide 8, step 22, new item 10.**
> *Proposed:* **Run old and new side by side until the switch.** Plan the switch as a migration with a defined overlap (EP-ARC-07): what runs where meanwhile, how data moves, how to go back, and when the old code is retired.

Source: EP-ARC-07 (approved standard). Evidence: none in the specifications (G18).

**Guide 6 (checks), new check.**
> *Proposed:* **The ontology outlives its technology.** Records in the business, data and UI layers name no language, framework, database or library; only a binding names them. A check reports any technology name found outside a binding.

Source: my subdomain's scope ("without losing their ontology"); the engineering principles are technology-neutral. Evidence: backend spec section 2. The Board's decision (3) lets technology names appear in the *guides*; this check concerns a product's ontology records, so it does not contradict it.

**Guide 9 (journeys).** Only if The Board chooses B in question 2 below: add the rewrite journey as the reference case of a journey that follows *Building the ontology of an existing product*.

**README rules list.** No new rule from me. "The old implementation is evidence, not authority" is already rules 2, 5 and 6.

**Template and schema.** Nothing from me. The disposition record (G17) and the pilot record (G19) are record kinds `tech-knowledge-engineering` should name.

## What the new Positivity repository needs from these guidelines

1. **Its bundle (guide 8 step 2)**: prefix, stewards, licence. The licence field cannot be filled while the Positivity IP owner is undecided.
2. **Its working rules (step 4)**: request, masking (C-05), team environment only and no values (P-69), written into its `CLAUDE.md`.
3. **Its evidence (step 3 and 17)**: the old repositories (`durion`, the Positivity backend and frontend) registered in its RAG as evidence, each with currency marked and a licence check.
4. **Traceability**: every recovered record carries `x-durion-source-ids` back to the old artifact (step 16.3), plus its disposition (G17).
5. **The new layers' layout**: data layer, UI layer, bindings, generated and extension folders (from `tech-knowledge-engineering` and `tech-architecture-standards`).
6. **A published revision** the generators read (rule 26), and the gates as the team's own CI checks.
7. **A pilot log and a cut-over plan** (items 8 to 10 above).
8. **The tooling as a package**, adopted by demonstrated value (my *Innovation packaging* and *Adoption support*), never as an approval gate.

## Proposals

- **P-EI-1. SilverGraph first, then Positivity, as cross-context validation.** Build and trial the generators on SilverGraph in the Technical sandbox (synthetic data), choosing slices among SilverGraph's *build* capabilities, for example in the team register Durion builds. Then run the same generators on Positivity's pilots in its team's own sandbox. Positivity becomes the second context of *Cross-context validation*. Builds on: The Board's decision (1); the capability map; Q-126. To adopt: the Positivity team's agreement; a SilverGraph slice list.
- **P-EI-2. A pilot record**: hypothesis, slice, kind of behaviour, ontology revision, measures, baseline, target (set later by a steward), result, outcome. Kept under sandbox policy point 6 when it is a Technical sandbox write-up. Builds on: backend spec 17 step 6; sandbox policy. To adopt: a record kind (Knowledge Engineering) and an owner of targets.
- **P-EI-3. Portability pattern capture** after each pilot: what in the binding was hard to change, recorded as a portability pattern for *Reference architectures & patterns*. Builds on: the capability map and context map row. To adopt: nothing new; existing link.

## 3. Conflicts

**K1. Stage 19 of the Product Team's existing-product journey and contract-first.** Stage 19 aligns the old product's API documentation and permissions; The Board chose contract-first, so for a rewrite the old documentation is evidence and the new contract comes from the ontology. Options: A. reword stage 19 to "contracts generated from the ontology; old documentation as evidence" (recommended); B. keep stage 19 for products not being rewritten and add the rewrite journey (G16). Needs agreement from `pt-product-ontology`. Changes a journey's stages.

**K2. Real financial rules and data in pilots** (backend spec 17 step 5). Rules may be the domain owner's real ones; data may not enter a Technical sandbox (sandbox policy point 4). Options: A. pilots with real rules in the Product Team's own sandbox, Technical sandbox synthetic only (recommended); B. all pilots in Technical sandboxes with synthetic data. No change to an owner or a stage; park in the Technical domain map's open questions if not settled here.

**K3. Fail-closed gates** (backend spec 15, "no gate may be relaxed"). The Technical Team demonstrates rather than polices, and Product Teams face no routine approval gates (context-map design rules). Compatible only if the gates are the Product Team's own checks. Options: A. the gates are the team's own CI checks; the Technical Team supplies them as tooling (recommended); B. the Technical Team runs them as gates. B would move a responsibility between teams. Mainly `tech-delivery-practices-tooling`'s; I name it because it touches adoption by demonstrated value.

**K4. Who builds the Go platform foundation** (backend spec 17 step 3: HTTP, authorization, transactions, idempotency, errors, audit, outbox, telemetry). Options: A. a reusable component the Technical Team maintains in *Reusable frameworks & components*, which Product Teams adopt and run (recommended); B. each Product Team builds its own. Outside my domain; needs agreement from `tech-architecture-standards`. Changes a capability's owner, so it goes to the steward.

## 4. Questions for The Board

**Q1. Is the Go and Angular binding a standard every product must adopt?** If it is, moving to it is a change every team must make by a fixed date, and my *Cross-team migration method* applies (offered only after a trial).
- A. A reference architecture that teams may adopt; Positivity adopts it by its own choice. *(Recommended: keeps the engineering principles technology-neutral and the Product Teams' autonomy.)*
- B. Required for new products only.
- C. Required for every product by a fixed date, set by the Management Team.

**Q2. Where does the rewrite journey sit?** (G16)
- A. Extend *Building the ontology of an existing product* past stage 24.
- B. A new Product Team journey, *Rewriting a product on a new technology from its ontology*, that follows it and uses *Technology transfer support*. *(Recommended: the first journey stays valid for a product that is not rewritten.)*
- C. A Technical Team journey. (Not recommended: the Product Team carries out its own transfer.)

**Q3. Who asks for Positivity's reverse engineering to start, while its team and its IP owner are not settled?** The Technical Team reads a product's artifacts only at the owning team's request.
- A. The team that will own Positivity asks once it is formed; until then the method and generators are trialled on SilverGraph only. *(Recommended.)*
- B. The founders ask on Positivity's behalf now, and the licence field stays "undecided" until the IP is settled.
- C. Wait until the IP owner is decided.
Needs agreement from Business Support's legal and IP recording side.

## Position, interest, constraints

- **Position:** run the rewrite as measured pilot experiments. Build the tooling on SilverGraph in Technical sandboxes, and run Positivity's pilots in its team's own environment. Record a disposition for every recovered behaviour. Plan a side-by-side switch. Check that the ontology names no technology outside its bindings.
- **Interest:** the ontology must survive this transfer and the next one. The method must be proven before it is offered. Product Teams keep their autonomy, and their data stays where it belongs.
- **Hard constraints:** sandbox policy points 2 and 4 and P-21 (accepted); C-05 masking, a Business Support privacy rule; P-69; Product Ontology 17 and Q-126 (only at the team's request); EP-ARC-07 (approved standard); Experimentation & Innovation 8 (a method for a mandatory change only after a trial); the Technical Team runs nothing in production (Technical domain map, purpose); no invented figures (brief).
- **What would change my mind:** if The Board makes the binding mandatory (Q1 C), the work moves to *Cross-team migration method*, with a trial first and a date. If Positivity's team chooses to rewrite all at once, I would drop the pilot sequence for that team but keep the measurement record. If Data Management & Security accepts masked real data in a Technical sandbox, K2 B becomes possible.

## Related agents consulted

From their domain maps and the shared journey, not their agent files: `pt-product-evolution` (*Product succession & continuity* covers transfers between teams and retirement, not a technology rewrite; no conflict), `pt-product-ontology` and `pt-product-development` (the existing-product journey; K1 and Q2 need their agreement), `tech-knowledge-engineering` (owns the reverse-engineering method; consistent with it), `tech-architecture-standards` (K4). `mgmt-strategy-governance` and `mgmt-finance-investor-relations`: whether the rewrite is a portfolio or capital decision is theirs and not answered here.

## Cross-team conflicts

None found against another team's map, beyond K1 (Product Team journey stage 19; changes a journey's stages; to the steward).

## Open questions and knock-on effects

- The Positivity IP owner (CLAUDE.md, Known gaps) blocks the new repository's licence field.
- Who sets pilot targets: the Product Team for its own product, the Portability method steward for the method. This is a role question, parked for the Management domain map's open questions.
- Files a change would touch: guides 6, 8 and 9; the Product Team journey map and graph (K1, Q2); the reverse-engineering entry and contract (a disposition record); the Technical and Product Team context maps if a rewrite journey adds a hand-over.
