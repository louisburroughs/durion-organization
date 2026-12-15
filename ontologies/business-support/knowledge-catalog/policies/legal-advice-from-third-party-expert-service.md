---
id: bss:catalog/policy/legal-advice-from-third-party-expert-service
status: accepted
steward: bss:role/regulatory-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [bss:subdomain/regulatory-compliance-advisory, bss:capability/legal-constraint-explanation, bss:subdomain/contract-support, bss:subdomain/intellectual-property-support, bss:capability/contract-drafting, bss:capability/contract-negotiation-support, bss:capability/contract-template-maintenance, bss:capability/contract-obligation-advice, bss:capability/contract-ending-and-transfer-support, bss:capability/compliant-path-design, bss:capability/legal-obligation-tracking, bss:capability/dispute-case-support, bss:capability/legal-hold-requests, bss:capability/legal-awareness-training, bss:capability/trade-compliance-advice, bss:capability/ip-assignment-preparation, bss:capability/ip-registration-preparation, bss:capability/open-source-licence-advice]
rule_kind: application-policy
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md]
---

# Legal advice comes from a third-party expert service; a Business Support role instructs it and approves or works with the result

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

The decision speaks of "the Legal domain's legal-advice capabilities". Which capabilities count is recorded on each graph node as `provider: third-party`; the graph also holds Legal capabilities marked `in-house` with the reason "not legal advice". They are listed in `graph_nodes`.

## Open questions

1. Is the third-party expert service the same party as the "External law firms" on the context map (section 3), or a separate one? The decision says "a person, AI or any combination"; the map names law firms only and no row names the service.
2. Whether outside law restricts who may give legal advice, or how advice passed on by a role that is not a lawyer is protected from disclosure, is not evidenced in the RAG (US states first, then Canada). If such a rule applies it is an external constraint with its own entry and evidence, not part of this policy.
3. What happens when the service cannot deliver is not recorded.
