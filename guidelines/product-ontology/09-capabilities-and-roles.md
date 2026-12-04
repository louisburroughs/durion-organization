# 9. Capabilities and roles

How to say **where** a responsibility sits and **who** carries it, without mixing the two. *(Proposed)*

These practices come from building this repository's own ontology in December 2026: the candidate capabilities and candidate roles in the four team graphs, and the decisions recorded in the team domain maps. The [Management](../../ontologies/management/domain-models/capability-map.md), [Business Support](../../ontologies/business-support/domain-models/capability-map.md), [Technical](../../ontologies/technical/domain-models/capability-map.md) and [Product Team](../../ontologies/product-team/domain-models/capability-map.md) capability maps, and the role map beside each, are the worked examples. They still need ratification for product ontologies.

## Where, not who

A domain or subdomain says **where** a responsibility sits. It is not a person and it does not act. **Who** does the work is a role question (recorded in the Management Team's [domain map](../../ontologies/management/domain-models/domain-map.md), "Does a subdomain say who does the work?").

- Write "X sits in" or "X is handled in" a subdomain, and ask "where does X sit", not "who does X".
- In descriptions, don't make a domain or subdomain the subject of a verb. Teams, roles and external parties may act; domains don't.
- Notes on relationships (what a spanned subdomain contributes, what a role does in a domain) are **noun phrases** with no subject and no finite verb: "Source of the cash receipts", "Drafting of the vendor terms".
- Until roles are agreed, park "who does X" questions as open questions. Don't answer them with a subdomain.

## Candidate capabilities

A capability is something the business can do, not a screen or an endpoint ([guide 8, step 7](08-how-to-build.md#step-7-organize-capabilities-and-write-specifications)). Before stories and specifications exist, collect candidates for **breadth, not depth**:

1. Ask each domain agent to propose the capabilities of its own subdomains ([guide 7](07-domain-agents.md)).
2. Each candidate is `part_of` **exactly one** subdomain, the one that owns it.
3. It `relates_to` every other subdomain or domain it spans, in the product or in the organization, with a note saying what that node contributes or receives.
4. It records `status: candidate` and a **basis**: *map* when it restates a responsibility the domain map already gives, *proposal* when the agent inferred it.
5. A candidate becomes a capability concept in the catalog ([guide 8, step 7](08-how-to-build.md#step-7-organize-capabilities-and-write-specifications)) only once it is agreed.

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

## In the knowledge graph

In the [shared format](../../ontologies/_schemas/README.md):

| What | How |
| --- | --- |
| Candidate capability | `Capability` node `<prefix>:capability/<slug>`, `part_of` its subdomain, `relates_to` each spanned node with `props.role` |
| Role | `Actor` node `<prefix>:role/<slug>`, `relates_to` each domain it works in, with `props.home: true` on its home domain, `props.role` and `props.subdomains` |
| Accountable role | The capability is `owned_by` the role |
| Contributing role | The role `relates_to` the capability, with `props.role` |
| Candidate status | `props.status: candidate` and `props.basis: map` or `proposal` on capabilities and roles |

## Readable views

Generate a readable **capability map** and **role map** from the graph, as [`scripts/generate_capability_maps.py`](../../scripts/generate_capability_maps.py) does here, and never edit them by hand. The capability map lists, per subdomain, each capability, its basis, what it spans and its roles; the role map lists, per domain, the roles at home there, what each is accountable for and contributes to, and the roles from other domains that work in it. Check in CI that both are current ([guide 6](06-quality.md)).
