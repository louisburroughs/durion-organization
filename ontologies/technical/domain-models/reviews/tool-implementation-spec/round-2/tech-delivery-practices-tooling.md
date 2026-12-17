---
id: tech:domain-model/review/tool-implementation-spec-round-2-tech-delivery-practices-tooling
status: draft
owner: Technical Team (Delivery Practices & Tooling)
version: 0.1.0
---

# Round 2: Delivery Practices & Tooling on the round 1 answers

Everything here is a **Proposal** of the Delivery Practices & Tooling domain agent. It answers the four questions of [ROUND-2](../ROUND-2.md) from the six round 1 files. Gap numbers use the member prefixes ROUND-2 sets (DMS-, AAE-, AST-, DPT-, EXI-, KEN-).

## Answer

I consent to almost everything. I have **one objection**: AAE's Q1-A would move OpenAPI and permissions generation into MCP tool generation. Today that generation sits in my subdomain, API documentation & contract tooling, as an accepted subdomain and an accepted capability. I consent to the team position on **EP-OPS-06** (amend it, in the same pull request as guide 5 rule 8) and to amending EP-SEC-06 with it, provided `bss-data-management-security` agrees. My own Board question on the OpenAPI dialect can be dropped: it follows from the answer to the bindings question. My question on gates can be settled in the team, because EP-ARC-04 already decides who grants an exception.

## 1. Objections and consents

### My one objection

**O1. AAE Q1-A (where the ontology compiler sits).** Option A widens MCP tool generation to "generators … to OpenAPI, permissions, language bindings and the MCP tool catalog", with the gates left to me.

- **Why I object.** Generating a product's API description, and checking it for completeness and compatibility, already sits in my subdomain. The domain map says so (API documentation & contract tooling, "generating each product's API description from its code"; subdomain accepted in approval round 2). So does an accepted capability, `tech:capability/openapi-specification-generation` (approval round 3). Option A moves that responsibility without changing the domain map. Inside one team that is not a matter for The Board on its own, but it is a domain-map change, and the change-subdomain skill would have to carry it.
- **What removes it.** Either (a) the split I propose under "Ownership" below (this is roughly AAE's option C), or (b) A as worded, with a domain-map change that moves `openapi-specification-generation` and the documentation and permissions checks into MCP tool generation, recorded as such. I prefer (a). I would accept (b) if the team thinks one generator owner is worth more than the split.

### Consents, per member

| Member and item | Verdict | Note |
| --- | --- | --- |
| **KEN** K1, **AAE** C1 and Q3, **AST** C1 and Q4: amend EP-OPS-06 (and EP-SEC-06) | **Consent** | Same as my C1(a). EP-SEC-06 is applied by Business Support's security policy, so its amendment needs agreement from `bss-data-management-security`. I would still accept my fallback (a Standards note reading "code" as "authored source") if Standards prefers it. |
| **KEN** P3, guide 8 step 18 item 2 (operation and permission nodes generated from the authored operation records) | **Consent** | Consistent with my wording of guide 5 "Generate the human and machine interfaces". |
| **KEN** P7, "not applicable" with a reason, and open questions that block generation (KEN-G17, KEN-G18) | **Consent** | This is what lets the completeness gate (BE-G1, FE-G1) tell a missing answer from "not needed". A blocking open question makes the check end in *findings*, never *passed*. |
| **KEN** P9, publication steps 0, 2a and 6 (revision manifest with generator and toolchain versions) | **Consent** | Same need as DPT-G18. One manifest, not two (see Duplicates). |
| **KEN** P10, strict compiler input | **Consent** | It becomes a check in BE-G2 and FE-G2. |
| **KEN** Q1-A, house *deprecated* mapped to OKF `deprecated`, *retired* to OKF `deprecated` plus `x-durion-retired: true` | **Consent** | My "Contract compatibility between revisions" text uses *deprecated* for an old operation still served; A gives it that meaning. |
| **AAE** template blocks (`class`, `consistency`, `idempotency`, `query`, `outcomes`, `binding`), `reveal` | **Consent** | These are the inputs my contract-compatibility check compares between revisions. Adding a required block is a breaking change of the template; the 695 designs here keep loading only if the blocks are optional until a product generates code, which AAE already says. |
| **AAE** errors: an eighth class `conflict`; one class-to-transport table per product; `undecided` blocks generation | **Consent** | This settles my C4 (spec section 11 against EP-OPS-01 and -02). The per-product table becomes an input of the generated OpenAPI and of the contract lint. |
| **AAE** guide 5 "Generate MCP tools from the same revision" items 1 to 6 | **Consent** | My pipeline step "refresh the MCP catalog from the revision, then verify it against the deployed API version" runs it. |
| **AAE** guide 5 "Generated and written code are kept apart" | **Consent** | Same rule as my "Protect generated paths" and AST's binding item 3. Merged wording below. |
| **AAE** guide 8 step 22 item 1 wording | **Consent, prefer it** | "generated from the published ontology revision (the contracts, the tool designs and the data layer) and never hand-edited" names the sources more fully than mine. |
| **AAE** guide 8 step 22, "binding by `realization`" and "ready to generate" | **Consent** | For *buy*, the generated OpenAPI is the acceptance test of the adapter, and my compatibility check runs on it just the same. |
| **AST** reference bindings (guide 5), rule 27, step 22 item 8 (binding ADR) | **Consent** | My dialect pin goes in the same ADR: the binding's version, its OpenAPI dialect and its generator versions (see Q3 dropped). |
| **AST** C2 (EP-ARC-05), C3 (store-level isolation), C4 (EP-UX-12), C6 (tokens per product) | **Consent** | Outside my domain, except that each becomes a check in BE-G5 or BE-G7 and FE-G7. |
| **AST** G12 and Q2 (no default graph store, Oxigraph as the reference recommendation) | **Consent** | See Q2 dropped. |
| **EXI** step 3 (old code as evidence), step 22 items 8 to 10 (pilots, where work runs, side by side) | **Consent** | My change-propagation check (BE-G9, FE-G8) is EXI's "change one record on purpose, regenerate, check only the expected outputs change". One check, run in both places. |
| **EXI** K1 (stage 19 of the existing-product journey) | **Consent to A** | Contract-first makes the old documentation evidence. My DPT-G20 parity check is how stage 19 uses it (see Duplicates). Needs agreement from `pt-product-ontology`. |
| **EXI** K3 (gates are the team's own CI checks) | **Consent to A** | Same as my position and C2. |
| **EXI** check "the ontology outlives its technology" | **Consent** | A lint in the completeness gate. Its word list is a binding's, and only a binding may name technology (AST rule 27). |
| **DMS** guide 5 "point to the policies", "tenant from identity" | **Consent** | |
| **DMS** template `class`, `audit`, `scope`, `acts_for`/`exception` | **Consent** | My telemetry item (guide 8 step 22 item 9) reads `class`: nothing above Internal reaches a span, a metric label or a log unless a Security policy & risk rule allows it. This is a Proposal until DMS-G17's rule is written. |
| **DMS** C2 (who grants a gate exception) | **Consent, with a precision from EP-ARC-04** | EP-ARC-04 (approved) already names three deciders: the product's team for its own rules, Standards for a requirement of an approved standard, and Security policy & risk for a security or privacy control. "Other gates by Standards" would make every exception to a team's own check a routine approval, which the context-map rules forbid. So a gate exception goes to whoever decides the rule that the failing check enforces, on the one exception record, with scope and compensating tests added. I believe DMS can live with this; it changes nothing on the security side. |
| **DMS** G7 correction ("not none": EP-SEC-10, -13, -14 already set audit content) | **Consent** | My G7 widening (frontend performance budgets, browser matrix, telemetry events) stands beside it. |
| **DMS-G19** (threats: a compromised generator template or ontology revision) | **Consent** | The reproducibility check (DPT-G17) and the pinned generator lockfile are part of the control. The threat model itself is DMS's and the Product Team's. |

## 2. Duplicates and overlaps

| Merged gap | Members | Wording I consent to |
| --- | --- | --- |
| Generated paths are protected; authored code sits behind named seams | **DPT-G17**, **AAE-G21**, AST binding item 3 | One gap. The check is DPT-G17 (two clean generations identical, no generated file edited). Who may write behind a seam is AAE-G21. Guide 5 wording: AAE's "Generated and written code are kept apart" paragraph, with my sentence added: "Each generated path is marked as generated; the pipeline regenerates and fails if any file differs." |
| Revision manifest and traceability manifest | **DPT-G18**, **KEN-G21** (step 6) | One manifest per revision. KEN owns its format. The pipeline writes it, mapping each generated file to its semantic id, the revision and the generator version. The impact report stays a separate pipeline output (DPT-G18). |
| Gate exceptions | **DPT-G19**, DMS C2, my C3 | One gap, settled by EP-ARC-04 as above. No Board question. |
| Old contracts during the rewrite | **DPT-G20**, **EXI-G17**, EXI K1 | Keep EXI-G17 (behaviour disposition) as the gap. My parity check is its tooling: compare the reverse-engineered contract with the legacy generated description and list each difference as a question for the steward, never as an automatic failure. |
| Event and error contract outputs | **DPT-G21**, G6 (KEN), G5 (AAE) | Fold DPT-G21 into G6 (KEN: an event is a data record) and G5 (AAE: outcomes). What is left to me is one line: the pipeline generates an event contract per event and version, in a format the binding's ADR names. |
| Reveal flag | **AAE-G18**, DMS template `reveal: true` | One field, `reveal`. |
| Supply chain | **DPT-G22**, **AST-G17** | Two gaps that meet. AST-G17 is the decision per library (build or buy, licence). DPT-G22 is the per-build output (component list, vulnerability scan, licence list). Keep both. |
| Blocking open questions | **KEN-G17**, AAE "`undecided` blocks generation", my guide 6 "could not run" sentence | Consistent. A blocking question or an `undecided` code gives *findings*; a missing input gives *could not run*; neither is *passed*. |
| Guide 8 step 22 item numbers | AST item 8, EXI items 8 to 10, AAE two items, my items 8 and 9 | Not a disagreement. Whoever applies the merge numbers them in one pass. |

## 3. Questions for The Board

Round 1 asked about 20 questions. This is my proposed merge.

**Keep (8):**

1. **Amend EP-OPS-06 and EP-SEC-06** to "generated from the published ontology revision, never written by hand", in the same pull request as guide 5 rule 8 (merges DPT Q1, AAE Q3, AST Q4, KEN K1). A: amend both, *recommended*. B: a Standards note reading "code" as "authored source". C: an exception per product until Standards acts. It changes an approved standard.
2. **How binding are the Go and Angular bindings?** (merges AST Q1, EXI Q1). A: a reference architecture that products adopt by ADR, *recommended*. B: a standard for new products. C: a standard for every product by a fixed date. It changes rule 27, and it decides whether EXI's cross-team migration method applies.
3. **Where *deprecated* maps in OKF** (KEN Q1). Point 8 decided that *deprecated* will be proposed, not where it maps.
4. **How far formal rules go** (KEN Q2). It changes a layer's shape.
5. **Are attributes graph nodes?** (KEN Q3). Point 6 says the data layer is graph and catalog records, but not at what grain.
6. **Is SilverGraph single-tenant?** (DMS Q1). It changes the scope layer of the reference product.
7. **Where the rewrite journey sits** (EXI Q2). It changes a journey's stages and the Product Team's journey map.
8. **Who asks for Positivity's reverse engineering to start** while its team and IP owner are unsettled (EXI Q3). It changes who acts. It needs Business Support's legal side.

**Keep, but merge into one ownership question (9):** where the compiler, the generators, the Go platform foundation and the archetypes sit (AAE Q1, AST Q3, EXI K4). See section 4. Everything else in section 4 can be settled by the team, so The Board would confirm it rather than choose it. If the team reaches consent on section 4, this question becomes a point to confirm.

**Drop:**

- **Graph store default** (AST Q2, AST C5, KEN K5). Point 9 already decides the route: the agents propose and an ADR records the choice. The team's proposal (no default, Oxigraph as the reference recommendation) goes into the pull request as a point to confirm.
- **OpenAPI dialect** (my Q3, my C5). It follows from question 2: if the bindings are a reference architecture, the dialect is pinned in the product's binding ADR (AST step 22 item 8).
- **Gates in a new repository** (my Q2, my C2). This is a team design choice inside a *Proposed* guide (guide 8 step 10 already starts checks as warnings, by the product's rule). I propose the split (reproducibility, hand-edit and contract-compatibility checks block from the first generated file; the rest start as warnings) as team consensus, for confirmation in the pull request.
- **Gate-exception authority** (DMS C2, DPT-G19). EP-ARC-04 decides it (see section 1).
- **Error classes** (AAE C2). The team has consented. It goes to The Board only for confirmation.
- **One file per capability** (AAE Q2) and **AI-agent fields kept** (AAE C3). No member objects, so they are points to confirm.
- **Binding by realization** (AAE C4). Consent here, and point 1 does not require every capability to be built.
- **Real rules in pilots** (EXI K2). The sandbox policy (accepted) already decides it. This is A.
- **DMS C3 to C5.** EP-SEC-03, -07 and the runtime-access rules decide them. They are wording only.

## 4. Ownership

| New method piece | Round 1 proposal | My verdict |
| --- | --- | --- |
| Data layer (records, attributes, value types, shared types in the registry) | KEN method; each product writes its records | **Consent** |
| Formal rules | KEN method; the rule language by ADR (AST) | **Consent** |
| State machines | KEN | **Consent** |
| UI layer (persona, user goal, UI journey, view, action) | KEN record types; links stated by AST; each product designs | **Consent** |
| Design-system layer (tokens, archetypes, component contracts) | AST; a product keeps its own and may adopt a shared catalog | **Consent** |
| **Ontology compiler** | AAE Q1-A: one generator owner in MCP tool generation | **Object (O1).** Counter-proposal, split by artifact: the IR, strict input and shapes sit with **KEN** (validation tooling). The generators to OpenAPI, `permissions.yaml`, the error and event contract outputs and the traceability manifest, with their completeness and compatibility checks, stay in **DPT** (API documentation & contract tooling, as accepted). The MCP tool catalog generator sits with **AAE** (MCP tool generation). The Go and Angular binding templates and the platform foundation sit with **AST** (Reusable frameworks & components), which agrees with EXI K4-A. Every generator reads the same published revision, so one owner per output does not let outputs drift apart. |
| **Gates** (BE-G1 to BE-G9, FE-G1 to FE-G8) | DPT supplies them as pipeline tooling; Product Teams run them (EXI K3-A) | **Consent.** Each gate's check content comes from its owner: shapes from KEN, architecture rules from AST, security checks from DMS's policies, MCP checks from AAE. I own the pipeline that runs them, the three results, the exception record fields and the promotion from warning to blocking. |
| **Rewrite journey** | A new Product Team journey (EXI Q2-B), using EXI's technology transfer support; reverse engineering is KEN's method | **Consent** |
| Testing practice for BE-G6 and FE-G6 | No Technical owner (EP-OPS "Not settled" item 4) | **Open.** It is still unowned. I list it so the merge doesn't lose it. |

## Related agents consulted

I read all six round 1 files and the Technical domain map's 17 December 2026 row. I also read EP-ARC-04 in `ontologies/technical/knowledge-catalog/policies/engineering-principles-architecture.md`, which settles the gate-exception authority. I read no other agent file in this round. I found no contradiction beyond O1.

## Cross-team conflicts

- **EP-SEC-06 amendment.** It touches Business Support's security policy. It needs agreement from `bss-data-management-security`, which did not address it in round 1. It changes a specification's outcome (what the permissions check tests), so it goes to the steward with question 1.
- No other cross-team conflict.

## Open questions and knock-on effects

- If O1 is settled by the split, no domain map changes. If it is settled by AAE's A, the Technical domain map (API documentation & contract tooling, and MCP tool generation), `tech:capability/openapi-specification-generation`, `documentation-and-permissions-checks` and `contract-compatibility-checking` move, and `generate_agents.py` must be rerun.
- My subdomain text "from its code" changes with question 1 in either case.
