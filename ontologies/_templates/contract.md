---
id: <prefix>:catalog/contract/<slug>   # capability contract: the capability's slug. Cross-domain: <owner-subdomain>-to-<other-subdomain>-<what-crosses>
status: draft                          # draft | proposed | accepted | retired
steward: TBD                           # person or role who validates changes
version: 0.1.0
supersedes:                            # id of the contract this replaces, if any
contract_kind:                         # capability | cross-domain
capability:                            # capability contracts only: <prefix>:capability/<slug> (one contract per capability)
context_map_link:                      # cross-domain contracts only; the link exactly as the context maps state it
  from:                                #   <prefix>:subdomain/<slug>, or the external party's name
  to:                                  #   <prefix>:subdomain/<slug>
  carries:                             #   the "what crosses" text, copied from the context-map row
  maps: []                             #   every context-map.md that shows the link (both teams' maps when it crosses teams)
graph_nodes: []                        # knowledge-graph ids this contract covers (the capability, or both ends of the link)
sources: []                            # RAG ids, domain-map and context-map paths, catalog ids the contract rests on
---

<!--
TEMPLATE STATUS: Proposed (status: draft). Proposed by the Technical Team (Knowledge Engineering,
Specification & contract methods); not approved as a standard. Delete this comment in a real contract.

How to use it
- One file, two kinds. Keep the block for your `contract_kind` and delete the other. Aim for under a page.
- Save it as `knowledge-catalog/contracts/<slug>.md` in the team that owns the capability, or, for a
  cross-domain contract, the team that owns what is exposed. The other team links to it; it does not copy it.
- Write from the business side: what is handed over, what comes back and what is promised, whoever or
  whatever does the work (a person, AI, a third party, later a tool). Do not name forms, screens, APIs or fields.
- State only what a catalog entry, a specification scenario or a recorded decision supports, and cite it.
  Where nothing supports a line, write "Open" and add it to Open questions. Do not fill gaps with a guess.
- A contract adds no rule. Rules live in policies/ and invariants/; the contract points to them.

Personal data: never in a contract
- No names, contact details, identifiers, dates of birth, results of checks, pay of a named person, or
  examples built from a real person. No invented "sample" person either.
- Name an input or output that is personal data by the KIND OF FACT, never a value: "the selected
  person's identity", "evidence of the right to work", "the outcome of the background check (met / not met)".
- Mark each such row "yes" in the "Personal data" column and say which subdomain holds it. The contract
  describes the fact; the record itself stays in that subdomain's own system.
-->

# <Title>: <capability contract | cross-domain contract>

<One or two sentences: what this contract promises, and to whom.>

<!-- ============ CAPABILITY CONTRACT (delete this block for a cross-domain contract) ============ -->

## Inputs

What the caller hands over to start the capability.

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| | | | yes / no | always / when ... |

## Outputs

What the capability hands back or passes on when it ends.

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| | | | yes / no |

## Preconditions

What must already be true before it starts. Each one is checkable, and names the capability or rule that makes it true.

1.

## Guarantees

What is true when it ends, whoever did the work. Include what it promises never to do. Each guarantee should match a scenario in the specification; name the scenario.

1.

## Error behaviour

What happens when it cannot finish as promised. Use codes from the team's `contracts/errors.md`; add a code there before using it here.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| | | | |

## Rules enforced

Policies and invariants this capability must uphold, by catalog id. Say in a few words how each shows in the contract (a precondition, a guarantee or an error).

- `<prefix>:catalog/policy/<slug>`:

## Related capabilities

Report only what the contract shows; the graph is updated from this list on request.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| | requires / precedes / triggers / parallel_with | | |

## Links

- Capability entry:
- Specification:
- Rules:
- Decisions (domain map "Decisions from review" row, ADR or DDR):
- Cross-domain contracts it relies on:

<!-- ============ CROSS-DOMAIN CONTRACT (delete this block for a capability contract) ============ -->

## Context-map link realized

The link named in the front matter, with the path of each context map that shows it. If the maps word it differently, quote both and list it under Open questions; do not pick one.

## Owner

The subdomain (and team) that owns the meaning of what is exposed, and so governs this contract. The other side is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

What the owner makes available.

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| | | yes / no | |

## Required

What the owner needs from the other side to do so.

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| | | yes / no | |

## Permitted interactions

What each side may do, and what it may not. Say which kind of interface this is: a service, a published constraint with help to meet it, or an agreed message. Between a team and a Product Team it is never a routine approval gate, unless a recorded decision says otherwise (cite it).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| | | |

## Shared meaning

The terms both sides use with one meaning. Each must be in a glossary; name which. A term the two teams define differently is an open question, not a choice for the author.

| Term | Glossary | Note |
| --- | --- | --- |
| | | |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| | | |

## Links

- Capability contracts on each side:
- Specifications:
- Rules:
- Decisions:

<!-- ============ BOTH KINDS ============ -->

## Open questions

1.
