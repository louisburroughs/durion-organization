---
id: tech:catalog/contract/technology-research-experiments-to-contract-support-research-agreement
status: accepted
steward: tech:role/technology-researcher
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/technology-research-experiments
  to: bss:subdomain/contract-support
  carries: "Request for a research agreement with a named partner, to Contract support; the signed agreement, or that none was made, back (Q-084)"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/business-support/domain-models/context-map.md]
graph_nodes: [tech:subdomain/technology-research-experiments, bss:subdomain/contract-support]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, ontologies/technical/domain-models/decisions-steward-survey.md, tech:catalog/capability/research-partnership-coordination, tech:catalog/contract/research-partnership-coordination, tech:catalog/specification/research-partnership-coordination, ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md, ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md, ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md, bss:catalog/contract/signature-routing]
---

# Technology research & experiments to Contract support, research agreement: cross-domain contract

Promises Business Support's Contract support that a request for a research agreement comes from a recorded research partnership with a named partner organisation and states the research question, the partner and what would be shared; and promises the Technical Team that the signed agreement, or the fact that none was made, comes back on the same row. Contract support drafts and negotiates; the Technical Team signs nothing.

## Context-map link realized

- Technical Team context map, section 4, Business Support Team: "Technology research & experiments | Request for a research agreement with a named partner, to Contract support; the signed agreement, or that none was made, back (Q-084) | Two-way" (`ontologies/technical/domain-models/context-map.md`).
- Business Support Team context map, Technical Team: "Contract support | A research agreement request from Technology research & experiments; the signed agreement, or that none was made, back (Q-084) | Two-way" (`ontologies/business-support/domain-models/context-map.md`).

The two maps word the same two facts.

## Owner

Technology research & experiments (Technical Team, Experimentation & Innovation) owns the meaning of the request. Contract support (Business Support Team, Legal) owns the agreement: drafting, negotiating, and routing it to the Management Team for signature, as a contract with no purchase (C-02 A; `bss:catalog/contract/signature-routing`, guarantee 15 item 3), or by the purchase rule where Durion pays (guarantee 15 item 1). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/research-partnership-coordination` (operation `request-research-agreement`). Receiving capability: `bss:capability/contract-drafting`, which names Technology research & experiments as a requester (bss3-038). Roles: Contract counsel (`bss:role/contract-counsel`) stays accountable for the agreement; the Technology researcher (`tech:role/technology-researcher`) contributes the research question, the partner and what would be shared (The Board, R-10, 11 December 2026).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Request for a research agreement with a named partner | The partner organisation, the shared research question and what would be shared; *Proposed:* what each side would bring, whether any customer or personal data would be shared (by default none), and whether results would be published | no (the partner is named as an organisation; *Proposed:* the counterpart at the partner is passed only if Contract support needs a signatory, under Business Support's privacy policy) | Once the partnership is recorded (capability contract, guarantee 1) |

*Proposed.* Event: `tech:event/research-partnership-coordination/research-agreement-requested` (*Proposed* id; no source names it).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The research agreement | That an agreement with the named partner is signed, and what it lets each side share; or that none was made | no | Before anything is shared with the partner (Talent Development 11) |

What a research agreement must settle is The Board's answer P-14 (bss4-068, 11 December 2026), eight points: (1) parties and scope; (2) background IP, each side keeps what it brings; (3) results, who owns what each side creates and any licence to the other side, with Durion's share recorded by Intellectual property support and any assignment approved by the Management Team; (4) data sharing, no customer or personal data unless the privacy check is on record (as P-78); (5) publication, and Durion's review time; (6) confidentiality; (7) term, ending, and return or deletion of shared data; (8) governing law. The Technical Team relies on the agreement's terms; it does not set them.

The event for the agreement back is Business Support's to name (W row bss4-034, `bss-legal`).

## Permitted interactions

Kind of interface: a **service** Business Support provides the Technical Team as a customer (Business Support "enables rather than gates"). Signature follows the one check in Contract support (Q-084; C-02 A).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Technology research & experiments | Ask for a research agreement for a recorded partnership; give Contract counsel the research question, the partner and what would be shared; read the result | Draft, negotiate or sign the agreement; share anything with the partner before the agreement exists and the Management Team has agreed |
| Contract support (Business Support) | Draft and negotiate the agreement; route it for signature by the one check (C-02 A: with no purchase, to the Management Team); say that none was made | Decide whether the partnership goes ahead (the Management Team's agreement, through Strategy) or what the team researches |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Research partner | Technical Team | In the glossary (draft) |
| *Proposed.* Research agreement | none checked | Whether the Business Support glossary holds it is not checked here; P-14 states what it covers |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Something is to be shared with the partner and no research agreement exists | `tech.not-ready.research-partnership-not-agreed` (existing) | Technology research & experiments shares nothing and waits for the agreement |
| *Proposed.* A request concerns a partnership that is not recorded | `tech.not-found.research-partnership-not-found` (existing) | Records the partnership first |
| Coordination is asked to draft, negotiate or sign the agreement | `tech.declined.outside-research-partnership-coordination` (existing) | Contract support drafts and negotiates; signature follows the one check (C-02 A) |

## Links

- Capability contracts on each side: [`research-partnership-coordination.md`](research-partnership-coordination.md); Business Support: [`contract-drafting`](../../../business-support/knowledge-catalog/contracts/contract-drafting.md).
- Specifications: [`../specifications/research-partnership-coordination.feature`](../specifications/research-partnership-coordination.feature)
- Decisions: Q-084 (confirmed by The Board, 10 December 2026); Talent Development 11; fourth open register: P-14 (what the agreement settles), R-10 (the researcher contributes), tech4-019 (this contract).

## Open questions

1. The event id for the request is *Proposed* here; the event for the agreement back is for `bss-legal` to name (bss4-034).
2. Which US state's or Canadian province's law governs a given agreement is point (8) of P-14 and is settled agreement by agreement; this contract states no law (E-02 parks the list of states).
3. Needs agreement from `bss-legal`: the Business Support side is stated only as its context map and Q-084 state it.
