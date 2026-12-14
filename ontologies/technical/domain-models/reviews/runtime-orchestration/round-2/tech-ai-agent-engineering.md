---
id: tech:domain-model/review/runtime-orchestration-round-2-tech-ai-agent-engineering
status: draft
owner: Technical Team (AI & Agent Engineering)
version: 0.1.0
---

# Round 2: AI & Agent Engineering

Everything here is a **Proposal**. All guideline wording stays *Proposed* until Standards (`mgmt-shared-operations`) approves it.

## 1. The other members, restated

| Member | Wants, to protect, within | Worst outcome it prevents |
| --- | --- | --- |
| Knowledge Engineering | Wants a runtime that reads but never writes the ontology, derived facts kept apart and a "Decision Definition" concept, to protect the catalog and graph as the only home of meaning, within rule 25, the 11 December decisions and *Proposed* tagging. | A projection, a derived fact or a model's score becomes truth by the back door. |
| Architecture & Standards | Wants a reference architecture (not a rule) with one provider-independent interface, ADRs and build-or-buy records, plus rule 26, to protect Product Teams' freedom and provider swaps, within "only Standards approves" and "tooling optional for a product". | A guideline that locks products into one vendor, or rests on the unverified Jev provider. |
| Delivery Practices & Tooling | Wants numbered revisions published by the Product Team's pipeline with a pointer and rollback, and three check results, to protect trust in a green pipeline, within "Product Teams run their own pipelines" and "generated files never hand-edited". | A bad revision goes live and cannot be rolled back, or a crash reads as "clean". |
| Data Management & Security (input) | Wants the guidelines to point to Business Support's policies, not restate them, to protect customer and personal data, within the security, privacy and retention policies. | Personal data reaches a hosted provider or a log with no approved policy. |

## 2. Can I live with each answer?

- **Knowledge Engineering:** yes. Its "read only, never write" and "derived facts apart" support my item 4 and my separate named graph.
- **Architecture & Standards:** yes, with the merged wording in 3.2 below.
- **Delivery Practices & Tooling:** yes. Its revision pointer gives my "record the revision a decision read" something to point to.
- **Data Management & Security:** yes; see section 4.

**Objections left: none.**

## 3. The five differences

1. **Exit codes.** Outside my domain; I stand aside. I note only that pySHACL already uses 3 for "unimplemented feature" (research note, finding 23), so whatever scheme is chosen should not reuse 3 with another meaning.
2. **Guide 5.** **One section, and a rule 26.** See 3.2.
3. **Operation and permission nodes.** I keep my position: **generated** from `OpenAPI.yaml` and `permissions.yaml` into **their own named graph** of the export, linked to capability ids. This does not conflict with "generated" from the others; it applies Knowledge Engineering's own constraint (derived facts kept apart from authored ones, 11 December). I would not block plain "generated" if the others prefer it.
4. **n10s or a second validator.** Outside my domain; I stand aside. I can live with Knowledge Engineering's and Delivery Practices' common ground: allowed as an extra check with parity tests, never the result of record and never a gate.
5. **"Decision Definition."** Yes. It is the home my item 6 ("write each decision down") was missing, and it settles my round-1 layout question in the catalog's favour. Whether it is a new concept type or a profile of `Decision` is Knowledge Engineering's call. One condition: its thresholds stay calibrated per product, never default figures (my item 7; research note finding 36 confirms a provider's confidence is not a measured chance of being right).

### 3.2 Guide 5 and rule 26: wording I believe Architecture & Standards and I can both accept

The two proposals overlap on four points (find then choose, one interface, output is a proposal, authorization at run time). Merged:

> ## Runtime decisions over the ontology (Proposed)
>
> A product's runtime may use its ontology to choose an intent, a capability, a workflow or a tool. This is a reference pattern a Product Team may adopt, not a requirement. If it does:
>
> 1. **Choose a capability, then a tool.** Never map a request straight to a tool name.
> 2. **Find candidates first, then choose.** Rules and queries find the candidates the ontology allows; a model only chooses among them, or answers "none fits". Test the two steps separately.
> 3. **Skip the model when nothing needs judgement.**
> 4. **Treat model output as a proposal.** It grants no permission, proves no identity and replaces no approval. Check each chosen id against the candidates, validate every argument against the contract, and check authorization at retrieval and again when the tool runs.
> 5. **The capability's mode limits what runs without a person** (guide 9). A high score never raises a capability above its mode.
> 6. **Write each decision down** as a decision definition in the catalog (guide 8 step 16), versioned, with its candidates, acceptance policy, fallback and budgets.
> 7. **Calibrate thresholds per product; never invent a score.**
> 8. **Every failure has a path**, and retries, time, tokens and traversal have limits.
> 9. **Run in shadow before enforcing**, one decision and one risk class at a time.
> 10. **Use one decision interface that works with any provider.** Each result is *resolved*, *ambiguous*, *unknown* or *error*, and names the provider, the model version and the ontology revision it read.
> 11. **Read generated, read-only views, never the source.**
> 12. **Record each runtime choice in an ADR** (provider, store, reasoner, deployment, fallback).
>
> Data handling is not a design choice here: Business Support's security, privacy and retention policies bind the runtime as they are (see `bss-data-management-security`'s wording for this section).

**Rule 26 (*Proposed*):** "A runtime reads the ontology only through generated, read-only views and a decision interface that works with any provider. Model output is a proposal until it has been checked: it grants no permission and never raises a capability above its mode."

The added clause is the one point I need in the rule itself; the rest is Architecture & Standards' wording.

## 4. Data Management & Security's conditions

| Condition | Met? |
| --- | --- |
| Graph store: no personal data leaves the Product Team's environment; queries run with the caller's access and tenant scope | Yes. Item 4 checks authorization at retrieval; I add "and tenant scope" to it. |
| Permission nodes name permissions only, never who holds them | Yes. They are generated from `permissions.yaml`, which names permissions, not holders. |
| IRIs contain no personal data | Yes; accepted. |
| Telemetry: a record under the retention schedule; ids, versions and outcomes, not request text | Yes. My round-1 default was "do not record raw user content"; item 10 records ids and versions only. Periods stay with Business Support. |

## 5. Position change

| | |
| --- | --- |
| `previous` | My own guide 5 section "Choosing tools at run time" (10 items); no view on rule 26; decision definitions' home left as a layout question. |
| `updated` | One merged section (3.2) under Architecture & Standards' title; rule 26 accepted with one added clause; decision definitions live in the catalog as Knowledge Engineering proposes. |
| `new_evidence` | Hard constraints I had not seen in round 1: Architecture & Standards' "tooling optional for a product" and "no guideline relies on Jev" (its round-1 file), and Data Management & Security's requirement that the section point to binding policies (its round-1 file); Knowledge Engineering's "Decision Definition" proposal (step 16), which answers my open layout question. |
| `constraint_check` | Authorization at execution: kept (item 4). Filtering is not access control: kept (items 2, 4). OpenAPI and `permissions.yaml` feed the tool catalog: kept (difference 3). Procurement holds the provider contract; the Technical Team selects the provider: untouched (item 12 records the choice, does not move it). Hosted-provider data: Business Support's policy only (closing paragraph). Mode values from the Management decision: kept (item 5, rule 26). |

## Cross-team conflicts

None. The data-handling paragraph needs agreement from `bss-data-management-security`. It would change no journey stage, capability owner or specification outcome; if unsettled, park it in the Technical domain map's open questions.
