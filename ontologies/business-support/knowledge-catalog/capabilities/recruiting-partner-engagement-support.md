---
id: bss:catalog/capability/recruiting-partner-engagement-support
status: accepted
steward: bss:role/recruiting-partner-liaison
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/recruiting-partner-engagement-support]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, mgmt:rag/organizational-operating-model, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 10 and 12), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-041), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-074)]
---

# Recruiting partner engagement support

Helps a team engage a chosen recruiting partner, including getting terms and a contract in place. The team is the buyer.

## Where it sits

Recruiting partner sourcing, in the People Enablement domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: `bss:role/recruiting-partner-liaison`.
- Contributing: none recorded on the capability. In `bss:journey/recruiting-partner-engagement` the contract stage also lists `bss:role/contract-counsel`, `bss:role/delegated-contract-signatory` and `pt:role/team-purchasing-coordinator`.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-assisted**, **in-house**. "Agreeing terms with a partner is negotiation and relationship work for a person; AI prepares drafts and comparisons, and Legal supports the contract."

## Starts when

A team has chosen a recruiting partner and asks for help engaging it.

## Ends when

Terms are agreed and a signed contract with the partner is in place. From then on the partner is the team's vendor: the team places its own orders and manages its own vendors, and the Management Team's Payables pays (domain map, Procurement Advisory). The team's purchasing role approves the order within the published limits; a retained or success fee may pass to Payables before receipt, and Payables matches the invoice (decided 7 December 2026, steward survey People Enablement 12, owned by Finance).

## Exceptions

- The contract is within delegated limits: it is signed under that authority (domain map, Contract support).
- The contract is above delegated limits: it goes to the Management Team for signature (domain map, Contract support; Scope decisions, "Contract signature").
- A partner who will handle personal data is engaged only once it has passed the privacy impact check and the vendor security check. A partner who fails is not engaged unless the owning team accepts the risk in writing, for a limited time and within appetite, where the policy allows it, or an exception is recorded in Security policy & risk; nobody accepts a risk above appetite. Otherwise another partner is sought. A changed requirement starts a re-check (decided 7 December 2026, steward survey People Enablement 10, as amended in review). The vendor security check is held in Security policy & risk (`bss:subdomain/security-policy-risk`) by `bss:capability/vendor-security-requirements`, with Privacy & data protection (`bss:subdomain/privacy-data-protection`) holding the privacy check; both results go to Procurement before signature (open register bss-041; `bss-data-management-security`, `mgmt-shared-operations`).
- Drafting and negotiating the partner contract sits in Contract support, in the Legal domain, whose legal-advice capabilities are provided by a third-party expert service (domain map, Decisions from review). This capability asks for that work; it does not do it.

## Rules it depends on

No rule entry of People Enablement's own. This capability depends on rules that belong elsewhere and are not yet written as catalog entries (see Open questions):

- Contract signature: delegated authority within limits; above the limits, Management Team signature (domain map, Scope decisions): Legal domain and the Management Team.
- The Product Team buys; Business Support advises; Payables pays (domain map, Decisions from review, "Who buys, and who advises?"): Procurement Advisory domain and the Management Team.
- The Management Team sets the limits for outside buying and delegated signature; Business Support publishes them in the service catalog (domain map, Decisions from review).

## Used by

- `pt:journey/member-hiring`, stage 4, "Sourcing of candidates and application intake"
- `bss:journey/recruiting-partner-engagement`, stage 5
- `bss:journey/new-team-hiring-readiness`, stage 4
- `bss:journey/recruiting-partner-sourcing-advice`, stage 4
- `bss:journey/member-hiring`, stage 4
- `tech:journey/member-hiring`, stage 4

## Specification

[`../specifications/recruiting-partner-engagement-support.feature`](../specifications/recruiting-partner-engagement-support.feature)

## Contract

[`../contracts/recruiting-partner-engagement-support.md`](../contracts/recruiting-partner-engagement-support.md) (draft)

## Open questions

1. The values of the outside-buying and delegated-signature limits are not defined (known gap in `CLAUDE.md`), so nothing here says which partner contracts fall above or below them.
2. Which role holds delegated signature for a partner contract is a role question; no role is agreed.
3. Who is the contracting party on Durion's side when a team engages a partner, and whether one partner contract can serve several teams, is not stated.
4. What a partner contract must say about candidates' personal data depends on privacy requirements not yet written (Privacy & data protection) and on outside law not in the RAG. That the privacy impact and vendor security checks are conditions of engagement is decided (People Enablement 10).
5. Catalog entries for the signature and buying rules above are needed in their owning domains; needs agreement from `bss-legal`, `bss-procurement-advisory` and `mgmt-governance`.
