---
id: bss:catalog/capability/ip-registration-preparation
status: accepted
steward: bss:role/ip-recorder
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/ip-registration-preparation]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/domain-map.md, ontologies/management/domain-models/context-map.md, ontologies/management/domain-models/journey-map.md, bss:catalog/policy/legal-advice-from-third-party-expert-service, mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team, bss:catalog/capability/ip-recording, bss:catalog/capability/ip-assignment-preparation, mgmt:catalog/contract/ip-ownership-and-assignment-approval, "ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 13)"]
---

# IP registration preparation

Prepares patent, trademark and similar registrations for Management Team approval and handles the filings with the offices.

## Where it sits

Intellectual property support, in the Legal domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.) The graph relates it to the Management Team's Product portfolio management for "approval of registrations".

## Roles

- Accountable: IP recorder (`bss:role/ip-recorder`).
- The graph names no contributing role. The journeys that use it name others at neighbouring stages: in `bss:journey/ip-registration`, the Brand and communications steward (`mgmt:role/brand-communications-steward`) at the proposal (stage 1), the Portfolio steward (`mgmt:role/portfolio-steward`) at the approval (stage 3) and the Payables specialist (`mgmt:role/payables-specialist`) at the payment of office fees (stage 5). They are the journey's roles, not roles of this capability.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-led and human-approved**, **third-party**. "Patent and trademark filings need specialist practitioners, who may be required by law (jurisdiction to check); Durion reviews and approves." The provider follows the decision that legal advice is given by a third-party expert service ([policy](../policies/legal-advice-from-third-party-expert-service.md)). Whether the law requires a registered practitioner is not evidenced in the RAG (see Evidence).

## Starts when

A recorded IP asset is proposed for registration (`bss:journey/ip-registration`, trigger: "A recorded asset is proposed for registration"; `bss:journey/ip-recording` leads to it "if the asset should be registered"). In `mgmt:journey/ip-assignment-approval`, stage 4, "Registration where chosen", it follows the approval and signature of an assignment; which IP Durion registers, and in which jurisdictions, is not decided (gap on that stage).

## Ends when

Twice, in `bss:journey/ip-registration`:

- **Preparation** (stage 2): the application, prepared by the third-party expert service and checked and approved by the IP recorder, is put forward for Management Team approval (Business Support domain map: "preparing assignments and registrations for Management Team approval").
- **Filing** (stage 4, "Filing and prosecution with the offices"): after approval, the application is filed with the offices (context map, section 3, "Patent & trademark offices | Intellectual property support | registrations | Two-way") and the offices' outcome, granted or refused, is passed on to be recorded (journey outcome: "The registration is granted (or refused and recorded)"). Recording and keeping up the registration is `bss:capability/ip-recording` (stage 6).

## Exceptions

Settled by a recorded source:

- **Preparing is not approving.** Intellectual property support "records IP and prepares assignments and registrations for Management Team approval. It prepares; it does not approve" ([Management policy](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md), point 3).
- **Registering assigns nothing and decides no ownership.** Durion's intellectual property is owned in Product portfolio management (same policy, point 1). An asset that must first move into Durion goes to `bss:capability/ip-assignment-preparation`.
- **The preparation judgement is the outside service's;** the IP recorder instructs it and checks what comes back ([policy](../policies/legal-advice-from-third-party-expert-service.md)).
- **The offices' terms are translated at the edge** and never become Business Support's model (context map, section 3).
- **A licence of Durion's IP to others is not prepared here.** Licensing is out of scope for now (Management domain map, Decisions from review; Management policy, point 5).
- **Registrations are approved in Product portfolio management** (decided 7 December 2026, Strategy & Governance 13, Management Team): on Legal's advice, with a decline recorded; approval ends at "approved".
- **A filing waits for an executed assignment** (same decision), where the asset needs one to be Durion's.

Not settled; each is an open question:

- What follows a decline, beyond its record.
- The offices object to or ask for changes to an application (prosecution).
- The outside service cannot deliver, or delivers late.
- The IP recorder does not accept the prepared application.
- Office fees are to be paid.

## Rules it depends on

- [Legal advice comes from a third-party expert service](../policies/legal-advice-from-third-party-expert-service.md) (Business Support Team, draft).
- [Assigning intellectual property is reserved to the Management Team](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md) (Management Team, draft); point 3 names registrations; Product portfolio management approves them (Strategy & Governance 13; Conflict 11).

No external constraint is linked: the RAG holds no source on patent or trademark registration in any jurisdiction.

## Used by

- `mgmt:journey/ip-assignment-approval`, stage 4, "Registration where chosen"
- `bss:journey/ip-registration`, stage 2, "Preparation of the application", and stage 4, "Filing and prosecution with the offices"

## Specification

[`../specifications/ip-registration-preparation.feature`](../specifications/ip-registration-preparation.feature)

## Contract

[`../contracts/ip-registration-preparation.md`](../contracts/ip-registration-preparation.md) (draft). No cross-domain contract was written: the only context-map row to the Management Team from Intellectual property support carries "IP assignments for approval", not registrations (open question 1).

## Evidence

The RAG holds no source on: which offices register patents, trademarks and similar rights for Durion (US federal and the states involved, which are not listed; Canada); whether a registered practitioner must file; what an application must contain (including whether it names the persons who created an invention); fees; or maintenance and renewal. This entry states no law.

## Open questions

1. *Closed by Strategy & Governance 13 and Conflict 11 (second open register, confirmation 16, 10 December 2026):* registrations go to approval in Product portfolio management, and the row "IP assignments and registrations for approval, and the decision back" (both context maps) carries the application there and the decision back; `mgmt.undecided.ip-registration-approval` is no longer raised in Business Support's files. History: Earlier text: the Business Support domain map and the graph description say "for Management Team approval", and the Management policy, point 3, repeats it; the Management domain map's decision, the Management capability `mgmt:capability/ip-ownership-and-assignment-approval` and both context maps name assignments only, and the Management contract raises `mgmt.undecided.ip-registration-approval`. No row carries an application to the Management Team or the decision back.
2. **Which IP Durion registers, and in which jurisdictions**, is not decided (gap on `mgmt:journey/ip-assignment-approval`, stage 4). Who chooses is not recorded.
3. *Closed by Strategy & Governance 13:* a filing waits for an executed assignment where the asset is not yet Durion's.
4. Is the third-party expert service the context map's "External law firms" party, and does `bss:capability/outside-counsel-engagement` (used at stage 2 of `bss:journey/ip-registration`) put it in place? (Policy, open question 1.)
5. Who files with the offices: the outside service on Durion's behalf, or Intellectual property support? "Handling the filings" is in the graph description; the mode reason says practitioners may be required by law.
6. How prosecution is handled (the offices' objections and requests), and who approves a response.
7. How office fees reach the Management Team's Payables: `bss:journey/ip-registration`, stage 5, uses `mgmt:capability/supplier-payment`, and no context-map row carries it.
8. How a proposal to register reaches Intellectual property support from Brand & corporate communications (`bss:journey/ip-registration`, stage 1); no row (Management entry `corporate-brand-stewardship`, open question 4).
9. Where an application would identify a person (for example a person who created the asset), which subdomain holds that and what may go to the outside service and the offices.
10. Renewal and maintenance dates: no capability tracks them (gap on `bss:journey/ip-registration`, stage 6).
11. Whether a prepared application and the offices' correspondence are kept, where and for how long (the retention schedule sets no period).
