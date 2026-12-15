---
id: mgmt:catalog/capability/investor-pitching
status: accepted
steward: mgmt:role/investor-relations-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/investor-pitching]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, New investor relations; Governance, the disclosure policy; Decisions from review, "Is investor relations its own domain?")
  - ontologies/management/domain-models/context-map.md (section 1, Capital planning to New investor relations, Compliance to New investor relations; section 2, the disclosure gate; section 3, Prospective investors)
  - ontologies/management/domain-models/journey-map.md (Raising capital from new investors)
  - ontologies/management/knowledge-catalog/glossary.md (Prospective investor, Investor record, Disclosure gate)
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
---

# Investor pitching

Prepares and presents the case for investment to prospective investors, sized to the funding needs in the capital plan.

## Where it sits

New investor relations subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The funding need comes from Capital planning. What may leave the company is defined in Governance (the disclosure policy) and checked at the disclosure gate in Governance and Compliance. Answering due diligence requests and negotiating terms are capabilities of their own ([Due diligence support](due-diligence-support.md), [Term sheet negotiation](term-sheet-negotiation.md)).

## Roles

- Accountable: Investor relations officer (`mgmt:role/investor-relations-officer`).
- Contributing: Chief executive officer (representation of the company to prospective investors); Treasurer (funding needs from the capital plan).
- In `mgmt:journey/capital-raise`, stage 3 also names the Compliance officer and the Brand and communications steward.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: investors back people they have met and trust; AI prepares the material but a person presents and answers.

## Starts when

A raise has been decided and the funding need is sized. In `mgmt:journey/capital-raise` that is after stage 1 ("Sizing of the funding need") and stage 2 ("Decision to raise"). Where the decision to raise sits is not recorded (journey gap, stage 2; Open questions 1).

## Ends when

The case for investment has been presented to prospective investors with material cleared for release. In the journey, a prospective investor who takes it further makes due diligence requests (stage 4). When pitching for a raise stops (the raise is covered, or abandoned) is not recorded (Open questions 5).

## Exceptions

Settled by a map or a catalog entry:

- Material that has not passed the disclosure gate is not presented; internal plans and the portfolio model are never exposed directly ([What leaves the company passes the disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md)).
- Presenting the case agrees no term: terms are negotiated in [Term sheet negotiation](term-sheet-negotiation.md).

Not settled; each is an open question:

- No decision to raise has been taken, or it is unclear where that decision sits.
- A prospective investor asks, while the case is presented, for something the cleared material does not hold.
- Which prospective investors may be approached, and how (securities and offering rules; no source in the RAG).
- A prospective investor withdraws.
- The funding need changes while the case is being presented.

## Rules it depends on

- [What leaves the company passes the disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft).
- "Raises are sized to the plan" (Management context map, Capital planning to New investor relations, "Funding needs"). Recorded on the map; no catalog entry.
- "Securities and offering rules" (context map, Compliance to New investor relations: "Raising capital is regulated"). Which rules bear on approaching prospective investors is not in the RAG (run notes, evidence needed). No rule is stated here.
- "One investor record from first contact to reporting" (context map, New investor relations to Existing investor relations).

## Used by

- `mgmt:journey/capital-raise`, stage 3, "Preparation of the pitch and materials cleared for release".
- No other journey uses it in the graph.

## Specification

[`../specifications/investor-pitching.feature`](../specifications/investor-pitching.feature)

## Contract

[`../contracts/investor-pitching.md`](../contracts/investor-pitching.md) (draft). No cross-domain contract was written: the case goes to an external party; the funding need arrives inside the domain; the row "Compliance to New investor relations, Securities and offering rules" is for Compliance to write, as the owner of what is exposed; and no row carries the disclosure policy to New investor relations (Open questions 2).

## Personal data

A prospective investor may be a person, and the people who act for one are persons: their identity is held in New investor relations, in the investor record, and flagged in the contract.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a legal rule. See the run notes, evidence needed.

## Open questions

1. Where the decision to raise sits (the board, the CEO or Management Team consensus): a gap in the journey, stage 2. Pitching starts from that decision, so the contract stops on `mgmt.undecided.decision-to-raise-authority` when it is asked whether a raise is decided.
2. No context-map row carries the disclosure policy to New investor relations (the row is to Existing investor relations), though pitch material must be cleared under it. The same gap is in the due diligence support entry.
3. Which prospective investors may be approached, in what manner, and what must or must not be said (US federal securities law and the states involved; then Canada). No source in the RAG; Compliance supplies the rules.
4. What a person may say in answer to a question the cleared material does not cover.
5. When pitching for a raise ends, and what the investor record holds of a pitch.
6. Whether an undertaking of confidence comes before any material is shown (also open in due diligence support).
7. How the Brand and communications steward contributes (journey role): no context-map row links Brand & corporate communications and New investor relations.
