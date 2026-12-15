---
id: bss:catalog/capability/legal-hold-requests
status: accepted
steward: bss:role/legal-hold-requester
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/legal-hold-requests]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Legal; Records management & retention; Decisions from review, "Who may request a legal hold?", "How far do legal holds and the retention schedule reach?" and "Is legal advice given in-house or by an outside expert service?")
  - ontologies/business-support/domain-models/context-map.md (section 1, Regulatory & compliance advisory to Records management & retention, "Legal hold requests"; section 3, External law firms; section 4, Management Team, Records management & retention, "Legal hold requests")
  - ontologies/business-support/knowledge-graph/graph.yaml (bss:capability/legal-hold-requests, its relates_to edges and roles; bss:journey/legal-hold; bss:journey/legal-hold-lifecycle; candidates)
  - bss:catalog/policy/who-may-request-a-legal-hold
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/policy/legal-advice-from-third-party-expert-service
  - bss:catalog/capability/legal-hold-handling
  - bss:catalog/contract/legal-hold-handling
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 13)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-048)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (R-01, C-06)
---

# Legal hold requests

Works out which records, systems and people a hold must cover across everything Durion holds, requests the Legal domain's own holds directly from Records management & retention, and asks for them to be lifted when the matter ends.

This entry is written for the journey *Placing and lifting a legal hold* (`bss:journey/legal-hold`), stage 1, "Receipt of the hold request", where this capability is the Legal domain's side of the request. The other journeys that use it are listed under Used by and are not covered in detail.

## Where it sits

Regulatory & compliance advisory subdomain, Legal domain, Business Support Team (graph, `part_of`). (A subdomain says where the responsibility lives; it does not act.)

The graph relates it to:

- Records management & retention (Business Support, Data Management & Security): "intake of the hold request, suspension and resumption of disposal, and the hold rules that whoever holds the record carries out". The context map carries the link: "Regulatory & compliance advisory | Records management & retention | Legal hold requests | Legal may request a hold directly".
- Compliance (Management Team): "its own hold requests, made directly to Records management, including those needed in Tax & statutory filings; not routed through Legal".
- Disputes & claims (Management Team): "its own hold requests for a lawsuit or claim, made directly to Records management; not routed through Legal".

So this capability makes the Legal domain's requests only. Placing, upkeep and lifting of a hold sit in [Legal hold handling](legal-hold-handling.md), in Records management & retention.

## Roles

- Accountable: Legal hold requester (`bss:role/legal-hold-requester`), "deciding when a legal matter needs records preserved and for requesting and releasing legal holds through Records management & retention".
- Contributing: Contract counsel (`bss:role/contract-counsel`), "Scope of records from contract matters"; Regulatory advisor (`bss:role/regulatory-advisor`), "Scope of records from regulatory matters".
- At the journey's stages: the Records manager (`bss:role/records-manager`) receives the request (stage 1) and approves the lifting (stage 6); `bss:journey/legal-hold-lifecycle` stage 1 also names the Data steward (`bss:role/data-steward`) for scoping.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-led and human-approved**, with **deterministic** as a secondary mode; provider **third-party**. Reason given: "What a hold must cover is legal judgement from the outside service; a role holder approves, and requests to Records follow rules." The provider follows the decision that the Legal domain's legal advice comes from a third-party expert service ([policy](../policies/legal-advice-from-third-party-expert-service.md)).

*Proposed:* the work is in three parts: the question of what a hold must cover is put to the outside service; what it returns is drafted into a request; a person holding the Legal hold requester role approves the request before it goes to Records management & retention. Asking for a lifting follows the same approval.

## Starts when

- A matter the Legal domain advises on makes records likely to be needed as evidence (`bss:journey/legal-hold-lifecycle`, trigger).
- For lifting: the matter the hold serves has ended (graph description).

## Ends when

- For a request: Records management & retention has received the Legal domain's legal hold request. Whether and what it places is decided there ([Legal hold handling](legal-hold-handling.md), guarantee 1).
- For a lifting: Records management & retention has received the request to lift the hold. The hold is lifted only once the Records manager approves the release (Legal hold handling, guarantee 6).

## Exceptions

Settled by a recorded source:

- **Directly, with no one else's agreement.** The Legal domain requests its holds directly from Records management & retention; it needs no agreement from Disputes & claims or Compliance to ask ([policy](../policies/who-may-request-a-legal-hold.md), statement 1).
- **Not on others' behalf.** Disputes & claims and Compliance make their own requests directly; they are "not routed through Legal" (graph `relates_to` edges). A need in Tax & statutory filings goes through Compliance, not through Legal (policy, statement 2).
- **The judgement is the outside service's.** What a hold must cover is said by the third-party expert service; a Business Support role approves (graph mode reason; [policy](../policies/legal-advice-from-third-party-expert-service.md)).
- **A request preserves nothing.** The hold is placed in Records management & retention and carried out by whoever holds the records ([policy](../policies/retention-schedule-and-legal-holds-reach-everything.md)).
- **A request reaches anything Durion holds**: company records, customer data inside a product, workplace mail and chat, AI agent logs and the records each team keeps itself (same policy).
- **Lifting only its own holds.** Only the requester that placed a hold may ask for it to be lifted; the Legal domain asks only for the lifting of its own holds (Data Management & Security 13).
- **A hold on finance records: the Compliance officer judges first** (The Board, R-01, mgmt4-073, fourth open register, 11 December 2026; draft). Before the Legal domain requests a hold on finance records, it asks the Compliance officer (`mgmt:role/compliance-officer`), who judges whether Accounting may be implicated and records the judgement in the hold request. Where it cannot be ruled out, the Records manager places the hold and the records-to-preserve contract goes to Records management & retention (C-06); otherwise the Financial controller approves and places it. The Legal domain does not judge it (contract, precondition 5 and guarantee 10).

Not settled; each is an open question below:

- What a request must contain; whether a request may name people.
- How the requester learns which holders exist for a kind of record.
- What counts as urgent, where a hold may go before the outside service's view (Data Management & Security 13), and what follows when the service cannot deliver for a hold that is not urgent.
- What the law requires to be preserved, and from when.

## Rules it depends on

- [Who may request a legal hold](../policies/who-may-request-a-legal-hold.md) (Business Support Team, draft).
- [The retention schedule and legal holds reach everything Durion holds](../policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft).
- [Legal advice comes from a third-party expert service](../policies/legal-advice-from-third-party-expert-service.md) (Business Support Team, draft).

No external constraint is linked: see Evidence.

## Used by

- `bss:journey/legal-hold`, stage 1, "Receipt of the hold request", beside [Legal hold handling](legal-hold-handling.md). The journey also names the Legal hold requester at stage 6, "Lifting of the hold and return to normal retention", where the graph links only Legal hold handling.
- Also, per the graphs and not covered in detail: `bss:journey/legal-hold-lifecycle` (stages 1, 2 and 5), `bss:journey/dispute-case-support` (2), `bss:journey/applicant-record-legal-hold` (1), `bss:journey/team-records-retention-and-hold` (1), `mgmt:journey/legal-hold` (2), `pt:journey/customer-dispute-referral` (4), `pt:journey/tmlu-record-retention` (2).

## Specification

[`../specifications/legal-hold-requests.feature`](../specifications/legal-hold-requests.feature)

## Contract

[`../contracts/legal-hold-requests.md`](../contracts/legal-hold-requests.md) (draft). The context-map row "Legal hold requests" from Regulatory & compliance advisory to Records management & retention is realized in [`../contracts/regulatory-compliance-advisory-to-records-management-retention-legal-hold-requests.md`](../contracts/regulatory-compliance-advisory-to-records-management-retention-legal-hold-requests.md) (draft).

## Evidence

The RAG holds no source on when a duty to preserve records arises, what it covers or what follows a failure to preserve, in the US (federal law, Delaware or the states involved, which are not listed) or in Canada. The only preservation sources in the RAG are employment-record rules in the Management RAG (29 CFR 1602.14, 516.5, 516.6, US federal), which do not speak to legal holds. This entry states no law.

## Open questions

1. **What a request must contain** (the matter, the kinds of record, the systems, the people concerned) is not recorded ([policy](../policies/who-may-request-a-legal-hold.md), open question 3). A request that names people carries personal data; what may be recorded, who may read it, and whether the person is told need a requirement from Privacy & data protection.
2. *Closed by Data Management & Security 13 (7 December 2026):* only the requester that placed a hold may ask to lift it; the Legal domain asks, through this capability, only for the lifting of its own holds. Needs agreement from `bss-legal` (given here) and `mgmt-risk-compliance`. *Decided 9 December 2026 (open register bss-048):* the one existing edge `bss:capability/legal-hold-requests` `triggers` `bss:capability/legal-hold-handling` covers placing and lifting a hold, and no second edge is drawn; a lift asked by Disputes & claims or Compliance goes from their own Management capabilities to `legal-hold-handling`, with no Business Support edge.
3. **How the requester knows where records are held.** The capability works out "which records, systems and people a hold must cover across everything Durion holds". The data inventory and data catalog sit in Data governance & stewardship and Privacy & data protection (journey stage 2), and no context-map row carries them to Regulatory & compliance advisory.
4. **What may go to the outside service** when a matter identifies a person, and whether what passes is protected from disclosure: not recorded, and no source in the RAG (US federal and the states involved, then Canada).
5. *Partly closed by Data Management & Security 13:* an urgent hold may be requested without the outside legal service's view and confirmed after. What counts as urgent, and who in the Legal domain judges it, stay open (policy, open question 3).
6. **Whether Contract support or Intellectual property support may also request directly.** The decision names the Legal domain; the context-map row names Regulatory & compliance advisory; the graph has the Contract counsel contributing (policy, open question 2).
7. **Whether the Legal domain learns that a hold was placed, changed or lifted.** Nothing comes back on the context-map row.
8. **Upkeep while a matter runs.** Whether the Legal domain asks for a hold to be widened when new records or holders appear is not described (`bss:journey/legal-hold`, stage 5 gap).
9. **Double requests.** Disputes & claims and the Legal domain may both ask for a hold for the same case (dispute case support entry, open question 7); nothing says how this is avoided.
10. **What the law requires** to be preserved, and from when, in the US (federal and the states involved) and in Canada: no source in the RAG.
