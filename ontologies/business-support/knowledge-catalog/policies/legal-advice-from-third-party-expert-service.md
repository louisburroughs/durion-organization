---
id: bss:catalog/policy/legal-advice-from-third-party-expert-service
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [bss:subdomain/regulatory-compliance-advisory, bss:capability/legal-constraint-explanation]
rule_kind: application-policy
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md]
---

# Legal advice comes from a third-party expert service; a Business Support role instructs it and approves or works with the result

Draft. Not agreed until a steward approves it.

The Legal domain's legal-advice capabilities are provided by outside legal experts (a person, AI or any combination). A Business Support role instructs them and approves or works with the result. Business Support does not give the legal judgement itself.

Two things follow from the recorded decision:

1. **The judgement is the outside service's.** Which legal constraints apply, and what is compliant, is said by the third-party expert service.
2. **A Business Support role stands between the service and the team.** The role instructs the service and either approves what comes back before it is passed on, or works with the service and the team on the result. Which of the two applies is recorded per capability as its mode in the graph (a candidate, not agreed).

## Where the rule is recorded

- Domain map, Decisions from review, "Is legal advice given in-house or by an outside expert service?": "**By a third-party expert service.** The Legal domain's legal-advice capabilities are provided by outside legal experts (a person, AI or any combination); a Business Support role instructs them and approves or works with the result. Recorded on each capability as `provider: third-party`." (`ontologies/business-support/domain-models/domain-map.md`)
- Context map, section 3: every external interface goes through an anti-corruption layer; "an outside party's terms (a law firm's templates, a vendor's contract, a regulator's notice) are translated at the edge and never become Business Support's model." (`ontologies/business-support/domain-models/context-map.md`)

## Why it is a policy, not an invariant

It is a choice about how Durion sources legal advice, recorded as a decision in a domain map that is itself `status: draft`. It could be changed by a decision. It is classified `application-policy`.

## Scope

The decision speaks of "the Legal domain's legal-advice capabilities". Which capabilities count is recorded on each graph node as `provider: third-party`; the graph also holds Legal capabilities marked `in-house` with the reason "not legal advice". This entry does not list them.

## Open questions

1. Is the third-party expert service the same party as the "External law firms" on the context map (section 3), or a separate one? The decision says "a person, AI or any combination"; the map names law firms only and no row names the service.
2. Whether outside law restricts who may give legal advice, or how advice passed on by a role that is not a lawyer is protected from disclosure, is not evidenced in the RAG (US states first, then Canada). If such a rule applies it is an external constraint with its own entry and evidence, not part of this policy.
3. What happens when the service cannot deliver is not recorded.
