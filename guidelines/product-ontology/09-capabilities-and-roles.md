# 9. Capabilities, roles and journeys

How to say **where** a responsibility sits and **who** carries it, without mixing the two, and how work **flows** across them. *(Proposed)*

These practices come from building this repository's own ontology in December 2026: the candidate capabilities, roles and journeys in the four team graphs, and the decisions recorded in the team domain maps. The [Management](../../ontologies/management/domain-models/capability-map.md), [Business Support](../../ontologies/business-support/domain-models/capability-map.md), [Technical](../../ontologies/technical/domain-models/capability-map.md) and [Product Team](../../ontologies/product-team/domain-models/capability-map.md) capability maps, and the role and journey maps beside each, are the worked examples. They still need ratification for product ontologies.

## Where, not who

A domain or subdomain says **where** a responsibility sits. It is not a person and it does not act. **Who** does the work is a role question (recorded in the Management Team's [domain map](../../ontologies/management/domain-models/domain-map.md), "Does a subdomain say who does the work?").

- Write "X sits in" or "X is handled in" a subdomain, and ask "where does X sit", not "who does X".
- In descriptions, don't make a domain or subdomain the subject of a verb. Teams, roles and external parties may act; domains don't.
- Notes on relationships (what a spanned subdomain contributes, what a role does in a domain) are **noun phrases** with no subject and no finite verb: "Source of the cash receipts", "Drafting of the vendor terms".
- Until roles are agreed, park "who does X" questions as open questions. Don't answer them with a subdomain.

*Proposed:* **A fact sits where its meaning lives.** Place each business fact in the one domain whose rules change it and whose questions it answers, not where a screen or story first names it. A story that names a fact another domain owns uses that domain's published contract instead of copying the fact. *Source: EP-DOM-01, Technical catalog policy [engineering-principles-domain-modelling](../../ontologies/technical/knowledge-catalog/policies/engineering-principles-domain-modelling.md), approved as a standard by The Board on 15 December 2026.*

## Candidate capabilities

A capability is something the business can do, not a screen or an endpoint ([guide 8, step 15](08-how-to-build.md#step-15-organize-capabilities-and-write-specifications)). Before stories and specifications exist, collect candidates for **breadth, not depth**:

1. Ask each domain agent to propose the capabilities of its own subdomains ([guide 7](07-domain-agents.md)).
2. Each candidate is `part_of` **exactly one** subdomain, the one that owns it.
3. It `relates_to` every other subdomain or domain it spans, in the product or in the organization, with a note saying what that node contributes or receives.
4. It records `status: candidate` and a **basis**: *map* when it restates a responsibility the domain map already gives, *proposal* when the agent inferred it.
5. A candidate becomes a capability concept in the catalog ([guide 8, step 15](08-how-to-build.md#step-15-organize-capabilities-and-write-specifications)) only once it is agreed.

*Proposed:* **The mode reaches the tools.** The capability's mode sets the default `ai_agent` value and approval point of its operations, and a generated MCP tool enforces both. A binding never raises an operation above its mode. *Source: The Board, 17 December 2026 (Technical domain map, "What do the guidelines take from the backend and frontend ontology specifications?"), AI & Agent Engineering's agreed wording; [guide 5](05-contracts-and-tools.md) "Runtime decisions"; [guide 8](08-how-to-build.md) step 14.*

## Roles

**A role is not a person and not a position.** It is a named set of responsibilities that someone holds. One person may hold several roles, and one role may be held by several people or rotate.

| Notion | What it describes | Where it lives |
| --- | --- | --- |
| **Persona** | A kind of person the product serves, for design | `domain-models/actors/` |
| **Role** | A set of responsibilities in the domain, for the model | `domain-models/roles/` |
| **Access capability or access role** | The permissions a job needs, for authorization | `tools/` ([guide 5](05-contracts-and-tools.md)) |

Keep the three apart. A persona never grants access, and a role says what someone is answerable for, not what they may do in the software.

- A role may be held by someone **outside** the organization (an outside auditor, a registered agent). The role says what they answer for; as an external party they still connect through an anti-corruption layer ([guide 2](02-lifecycle.md)). Who holds a role is a separate fact from the role.
- Give each role **one home domain**, and tie it to every other domain it works in, naming the subdomains and adding a note on what it does there.
- Propose roles per domain, from that domain's agent: 2 to 6 is usually enough to cover its subdomains.
- **Respect the authority model.** Where the operating model rules out a kind of authority, no role holds it. Product Teams have no managers, so a Product Team role facilitates or keeps something going for the team; it never approves for or directs other members. A decision reserved to a group (a team, a board) stays with that group; a role may prepare it but doesn't take it.
- Keep roles free of policy detail: no pay, seniority levels, headcounts, thresholds or procedures.
- Mark a role *map* only when the domain map already names it; everything else is a *proposal*.

## Roles and capabilities

Once both exist, link them:

- Each capability has **one accountable role**, the one answerable for it. Other roles may **contribute** (usually no more than three), each with a note on its part.
- Link only roles that already work in the capability's domain. If a role should contribute but doesn't work there, report it, so a person decides whether to widen the role, instead of linking it anyway.
- A capability that a group holds as a whole (for example a decision reserved to the whole team) may have no accountable role. Record why.
- Every role should carry at least one capability. A role that carries none, or a capability that no role carries, is a gap to review.

*Proposed:* **Say which role may set each value.** For each value a person may set, name the role that may set it; mark a value that is always worked out as never edited by anyone. Each configuration record has one declared source, and changes from any other source are refused. *Source: EP-DOM-14, Technical catalog policy [engineering-principles-domain-modelling](../../ontologies/technical/knowledge-catalog/policies/engineering-principles-domain-modelling.md), approved as a standard by The Board on 15 December 2026.*

## Journeys

A **journey** takes something from a **trigger** to an **outcome** through ordered **stages**. Each stage names the capabilities it uses and the roles involved, from any team. Capabilities say what the business can do; journeys show how that work actually flows, across subdomains and teams, which is what applications are later built or bought to support.

- **One journey per flow**, in the domain that **answers for its outcome**, even when it starts in another team. The other domains appear in its stages.
- Each journey has a **kind**: *lifecycle* (the start to the end of something), *cycle* (recurring work), *event* (something happens) or *request* (one team asks another). The kinds are a prompt for completeness; they don't change how a journey is recorded.
- Record what comes before and after it (*comes from*, *leads to*), as text naming the other journeys.
- Stage names and notes are **noun phrases** ("Approval of first meaning"), with no policy detail: no thresholds, terms, amounts or procedures.
- Mark a stage with a **gap** when no capability fits it or a question is still open. A gap is information, not a fault: it shows where a capability, a role or a decision is missing.
- **Never answer an open question by filling a stage.** Adding a role or a capability to a stage must not settle who decides or whether something needs approval; keep that question as the gap.
- Personas come later, when applications are discussed. A journey names roles, not personas.

*Proposed:* **Business journeys and UI journeys are kept apart.** A business journey says how work flows. A UI journey says how a person moves through screens to do one stage of it. Keep them separate, and link each UI journey to the business journey whose stage it serves: it never redefines that journey, its stages or its capabilities. UI journeys, views and UI actions (`<prefix>:view/<slug>`, `<prefix>:ui-action/<slug>`) sit in a separate UI layer, which names no technology ([guide 8](08-how-to-build.md) step 13; record types in the [shared format](../../ontologies/_schemas/README.md)). *Source: The Board, 17 December 2026 (Technical domain map, "How do the backend and frontend ontology specifications enter the ontology?", point 7, and "What do the guidelines take from the backend and frontend ontology specifications?").*

*Proposed:* **A journey that follows another.** Record the hand-off in *comes from* and *leads to*, as for any journey. The reference case is in the Product Team's graph: *Rewriting a product on a new technology from its ontology* (`pt:journey/product-rewrite-from-ontology`) follows *Building the ontology of an existing product* (`pt:journey/existing-product-ontology-build`). The old product is evidence, not the target, and old and new run side by side until the switch. *Source: The Board, 17 December 2026 (Technical domain map, "What do the guidelines take from the backend and frontend ontology specifications?", point 4); Experimentation & Innovation's agreed wording.*

### Journeys that several groups run *(Proposed)*

When several groups run the same journey (here, each of the four teams hiring a member), describe it **once** as an **abstract journey** and make each group's journey a kind of it. This gives one shape to compare against, and still leaves each group its own roles, names and deliberate differences.

- The abstract journey is written for "the team". Each stage has a stable key and uses **shared capabilities** (one capability serves every group as it is) and **slots** (something every group does itself; each group fills the slot with its own capability).
- A group's journey points at the abstract journey, and each of its stages says which abstract stage it realizes. Filling a slot needs no record.
- Any other difference (a capability or stage added, left out or moved, or a slot the group cannot fill) is listed on the group's journey with a **reason** and a **decision**. Listed with a decision, it is deliberate; listed without one, it is proposed and waits for the steward; not listed, it is **drift** and the check fails.
- A difference every group turns out to need is a change to the abstract journey, not one deviation per group.
- A slot is written up once (entry, specification, contract); each group adds only its bindings and its recorded differences.

> **Reference: this repository.** The format is in [`ontologies/_schemas/README.md`](../../ontologies/_schemas/README.md) ("Abstract and concrete journeys"); the first shape is `mgmt:journey/common-member-hiring`, shown with the four teams' conformance in the Management Team's journey map. The method is a Technical Team proposal (`ontologies/technical/domain-models/reviews/abstract-and-concrete-journeys.md`), adopted here by decisions of 4 and 5 December 2026 and not yet an approved standard.

### Steps taken to build them

This repository's journeys were built in these steps, after the candidate capabilities and roles existed. *(Proposed for product ontologies)*

1. **Brief every domain agent at once** ([guide 7](07-domain-agents.md), "Proposing in batches"). Each proposes **every journey whose outcome its domain answers for**, and is asked to be exhaustive across the four kinds: from about a dozen to thirty journeys per domain here. Each stage lists existing capability and role ids from any team.
2. **Validate before applying.** A script checks every id, kind and required field, and reports unknown ids and how many capabilities the journeys use. Apply nothing until it reports no errors.
3. **Check coverage.** Every capability should be used by at least one journey. Send each domain its unused capabilities to place in a journey, or to explain why none applies. (Here every capability was used on the first pass.)
4. **Look for duplicates.** List pairs of journeys from different domains that share half or more of their capabilities. Most are one flow seen from two sides (one team advises, another acts) and stay as they are. Ask the steward about the rest, then have the **owning domain's agent merge** each set into the domain that answers for the outcome, keeping every capability, role and gap, and fix the *comes from* and *leads to* text that named the removed journeys.
5. **Check that the central work is there.** Ask the steward whether each team's core work has a journey. Here the Product Team's most important journey, building its product ontology, was only partly covered, and comparing it with [guide 8](08-how-to-build.md) found missing capabilities as well. The domain agent proposed both.
6. **Use the gaps.** Read the gaps for missing roles and missing capabilities, and ask the steward about them one at a time (here they led to the board member, outside auditor and registered agent roles, and to new capabilities). Ask **where** a capability or role sits, never what a policy should say; leave policy questions as gaps.
7. **Carry each decision through** (rule 21): record it in the owning domain map, add the context-map links it implies on both sides, then have the owning agent update the stages it affects. A gap that only said something was missing is removed; a gap that also held a real question keeps that question.
8. **Regenerate and check.** Regenerate the journey maps and run the checks before every commit.

## In the knowledge graph

In the [shared format](../../ontologies/_schemas/README.md):

| What | How |
| --- | --- |
| Candidate capability | `Capability` node `<prefix>:capability/<slug>`, `part_of` its subdomain, `relates_to` each spanned node with `props.role` |
| Role | `Actor` node `<prefix>:role/<slug>`, `relates_to` each domain it works in, with `props.home: true` on its home domain, `props.role` and `props.subdomains` |
| Accountable role | The capability is `owned_by` the role |
| Contributing role | The role `relates_to` the capability, with `props.role` |
| Journey | `Journey` node `<prefix>:journey/<slug>`, `relates_to` its home domain with `props.home: true`; `props.kind`, `trigger`, `outcome`, `hands_from`, `hands_to` and the ordered `stages` (each with `name`, `roles` and an optional `gap`) |
| Capabilities a stage uses | The journey `uses` each capability, with `props.stage` (1-based) |
| Candidate status | `props.status: candidate` and `props.basis: map` or `proposal` on capabilities, roles and journeys |

## Readable views

Generate a readable **capability map**, **role map** and **journey map** from the graph, as [`scripts/generate_capability_maps.py`](../../scripts/generate_capability_maps.py) does here, and never edit them by hand. The capability map lists, per subdomain, each capability, its basis, what it spans and its roles; the role map lists, per domain, the roles at home there, what each is accountable for and contributes to, and the roles from other domains that work in it; the journey map lists, per domain, each journey with its trigger, outcome, hand-offs and a stage table, and ends with any capability no journey uses. Check in CI that all three are current ([guide 6](06-quality.md)).
