---
id: bss:catalog/capability/contract-template-maintenance
status: accepted
steward: bss:role/contract-counsel
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/contract-template-maintenance]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/product-team/knowledge-graph/graph.yaml, bss:catalog/policy/legal-advice-from-third-party-expert-service, bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team, bss:catalog/capability/contract-drafting, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 4)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 14)"]
---

# Contract template maintenance

Keeps standard contract templates and clauses that teams can start from, with outside counsel's drafting translated at the edge.

The capability is a proposal in the graph (`basis: proposal`). The steward survey decided on 7 December 2026 (Legal 4) that keeping standard contract templates is part of drafting in Contract support, that no template is a precondition of drafting, and that only a template carrying regulatory terms is held until the law change behind it is assessed.

## Where it sits

Contract support, in the Legal domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: Contract counsel (`bss:role/contract-counsel`).
- Contributing: IP recorder (`bss:role/ip-recorder`), "Standard IP ownership clauses"; Regulatory advisor (`bss:role/regulatory-advisor`), "Standard regulatory and compliance clauses".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-led and human-approved**, **third-party**. "Template and clause wording is legal judgement drafted by the outside service; a role holder approves each change because later contracts inherit it." The provider follows the decision that legal advice is given by a third-party expert service ([policy](../policies/legal-advice-from-third-party-expert-service.md)).

## Starts when

- In `bss:journey/contract-request-to-signature`, stage 2, "Choice of a starting template": a contract request has been taken in and a starting template is looked for.
- In `bss:journey/contract-template-upkeep`: "A review falls due, the law or an obligation changes, or negotiations show a clause no longer works".

## Ends when

- For a choice of template: the team that asked, or the Contract counsel, has the current standard template for the kind of contract, or knows that none exists for it.
- For a change: the changed template or clause, drafted by the third-party expert service and approved by the Contract counsel, is the current one that teams start from (`bss:journey/contract-template-upkeep`, outcome: "Teams start from current, published contract templates and clauses").

## Exceptions

Settled by a recorded source:

- **A template is a starting point and binds nobody.** Drafting, negotiating or preparing a document binds nobody; a contract is signed under delegated authority within the limits and by the Management Team above them ([policy](../policies/contract-signature-by-delegated-authority-or-the-management-team.md), point 1).
- **The wording is the outside service's.** The Legal domain's legal-advice capabilities are provided by a third-party expert service; a Business Support role instructs it and approves the result ([policy](../policies/legal-advice-from-third-party-expert-service.md)).
- **The outside service's own terms are translated at the edge** and never become Business Support's model (context map, section 3: "a law firm's templates ... are translated at the edge").
- **Standard regulatory clauses come from Regulatory & compliance advisory** (context map, section 1, "regulatory terms": "Contracts carry the legal constraints").
- **Standard IP ownership clauses pass to Intellectual property support** (context map, section 1, "IP clauses": "Contracts decide who owns what"; graph, "destination of the IP clauses that decide who owns what").
- **The deal stays with the team.** Product Teams are customers and the interface is a service, never an approval gate (context map, design principles). Nothing recorded obliges a team to start from a template.
- **No template is a precondition of drafting** (Legal 4). Where no standard template exists for the kind of contract, drafting goes ahead without one.
- **A template carrying regulatory terms is held while the law change behind it is unassessed** (Legal 4). Other templates may change without waiting. A law change reaches this capability from Compliance's obligations register, which is the single source (Legal 14), with Regulatory & compliance advisory's assessment.

Not settled; each is an open question:

- The outside service cannot deliver, or delivers late.
- The Contract counsel does not accept a change.
- A team uses a template with no contract drafting (`pt:journey/self-service-subscription`, stage 1).
- Contracts already signed on wording that a later change replaces.

## Rules it depends on

- [Legal advice comes from a third-party expert service](../policies/legal-advice-from-third-party-expert-service.md) (Business Support Team, draft).
- [Contract support prepares; signature is under delegated authority or by the Management Team](../policies/contract-signature-by-delegated-authority-or-the-management-team.md) (Business Support Team, draft).
- "Enable, don't gate" (context map, design principles). Recorded, but no catalog entry states it as a rule.

The steward survey (Legal 4) records that templates are kept as part of drafting; nothing states that they must be used, so no policy was written for it.

## Used by

- Business Support: `bss:journey/contract-request-to-signature` (stage 2), `bss:journey/contract-template-upkeep` (3), `bss:journey/legal-obligation-tracking` (4), `bss:journey/trade-compliance-advice` (5)
- Product Team: `pt:journey/lead-to-signed-contract` (4), `pt:journey/self-service-subscription` (1)

## Specification

[`../specifications/contract-template-maintenance.feature`](../specifications/contract-template-maintenance.feature)

## Contract

[`../contracts/contract-template-maintenance.md`](../contracts/contract-template-maintenance.md) (draft). No cross-domain contract was written: no context-map row carries a template to another domain (open question 3).

## Evidence

The RAG holds no source on contract law, in the US (the states involved are not listed) or in Canada. This entry states no law.

## Open questions

1. *Closed by Legal 4:* keeping standard templates is part of drafting in Contract support. Stage 2 of `bss:journey/contract-request-to-signature` stays, and is not a precondition of drafting.
2. *Partly closed by Legal 4:* where no template fits, drafting starts without one. Whether that leads to a new template stays open.
3. No context-map row carries a template to a Product Team. The one row with Sales & customer contracts reads "contract drafts for deals"; `pt:journey/self-service-subscription` uses a template at stage 1 with no drafting, in a domain (Pricing & subscriptions is its likely home) with no row to Contract support.
4. Where the templates are published (the journey's outcome says "published"; no source says where, and the service catalog is not named for it) and who may read them.
5. Whether a team may use a template without Contract support, and for which kinds of contract.
6. What the Contract counsel's approval covers (that the change is in Durion's terms and fits Durion's obligations, or also its legal soundness).
7. Whether a review of the templates falls due at a set interval. No source gives one.
8. What a change means for contracts already signed, and for drafts in progress.
9. Is the third-party expert service the context map's "External law firms" party ("External law firms | Contract support | specialist drafting | Two-way")? The graph description says "outside counsel's drafting"; `bss:journey/contract-template-upkeep` puts Outside counsel engagement in stage 2, before this capability.
10. Which templates exist, or are to exist first (customer, partner, vendor, self-service terms), is not recorded.
