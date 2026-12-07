---
id: bss:catalog/capability/tmlu-needs-identification
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/tmlu-needs-identification]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/business-support/domain-models/journey-map.md, ontologies/technical/domain-models/journey-map.md, bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, mgmt:rag/organizational-operating-model, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 5), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 6), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 13)]
---

# TMLU needs identification

Supports a team in identifying the needs its members' TMLUs must cover.

## Where it sits

TMLU facilitation, in the Coaching & Advice domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

Candidates from the graph; none is agreed.

- Accountable: `bss:role/tmlu-facilitator`.
- Contributing: none recorded on the capability. The journeys that use it list, in the same stage, the team's own role for its TMLUs: `bss:role/bss-tmlu-record-keeper` (`bss:journey/new-member-onboarding`), `tech:role/tmlu-steward` and `tech:role/work-coordinator` (`tech:journey/first-tmlu-agreement`).

## How it is done

Candidate, from the graph: **AI-assisted**, **in-house**. "A person helps the team surface its real needs; AI helps with structure, prompts and drafting the list the team keeps."

## Starts when

A team asks for support in identifying the needs its members' TMLUs must cover. It is a service the team requests (context map, section 4: "Every interface is a service they request or a published constraint with help to meet it"). The request reaches TMLU facilitation through Service request intake (steward survey, Coaching & Advice 4).

In every journey, including a rebuilt team (where the members in place are "the team"), a team's needs are identified before responsibilities are allocated and commitments negotiated (steward survey, Coaching & Advice 5).

- In `bss:journey/new-member-onboarding` that is stage 4, "Negotiation and recording of the first TMLU"; the journey still allocates first responsibilities in stage 3, before it, and its stages are to be reordered.
- In `tech:journey/first-tmlu-agreement` that is stage 1, "Identification of the responsibilities to offer", alongside the Technical Team's own responsibility allocation, which is to come after it.

## Ends when

The team has identified the needs, and keeps the list itself (the graph's mode reason: "the list the team keeps"). Business Support holds no TMLU record (domain map, TMLU facilitation). Whether the list of needs is itself a TMLU record is not stated (open question 3).

What a "need" is has one source, the operating model (evidence, a working draft): in "Identify team needs", "The team defines its desired outcomes, necessary responsibilities and dependencies." No recorded decision adopts that wording (open question 4).

## Exceptions

- The team does not ask: it identifies its needs itself. The support is a service, never an approval or a condition of a TMLU (context map, design principle 2 and section 4).
- The facilitator, or AI, is asked to decide what the team needs: declined. Business Support supports the process only (context map, section 2, "ACL: confidentiality wall"); in the operating model's words (evidence) "the team defines" them.
- The facilitator is asked to keep or supply a TMLU: not permitted (`bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`).
- Another team or the Management Team asks what was said: not permitted (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`).
- The request comes from the Business Support Team itself: the support proceeds, given by a Coaching & Advice member who is not party to the matter, or by an outside coach the team buys within its limits (steward survey, Coaching & Advice 6).
- The request comes from the Technical Team or from the Management Team: open (open question 5). Management Team members have TMLUs agreed by consensus (steward survey, Coaching & Advice 13), but no context-map row carries TMLU facilitation to either team.

## Rules it depends on

- [`../policies/tmlu-facilitation-holds-no-tmlu-record.md`](../policies/tmlu-facilitation-holds-no-tmlu-record.md) (`bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`): process only, no TMLU record held.
- [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md) (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`).
- [`../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md`](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md) (`pt:catalog/policy/team-keeps-its-own-tmlu-records`).
- The TMLU procedures, which sit in Governance (Management Team) and flow into TMLU facilitation (context map, section 4, Management Team: "TMLU facilitation | TMLU procedures | Into Business Support"). Their content is not recorded (open question 6).

## Used by

- `bss:journey/new-member-onboarding`, stage 4, "Negotiation and recording of the first TMLU"
- `tech:journey/first-tmlu-agreement`, stage 1, "Identification of the responsibilities to offer"
- `bss:journey/new-team-self-management-start`, stage 3
- `bss:journey/tmlu-establishment-for-new-member`, stage 1
- `bss:journey/quarterly-tmlu-review`, stage 1
- `mgmt:journey/mgmt-member-tmlu`, stage 1
- `pt:journey/tmlu-agreement`, stage 1

This entry, its specification and its contract were written for the first two. The graph relates the capability to a Product Team's Responsibilities & TMLUs only, and the context map carries TMLU facilitation to Product Teams only. The scenarios speak of "a team"; the Business Support Team's own case is settled (steward survey, Coaching & Advice 6); for the Technical and Management Teams the contract raises an undecided code (open question 5).

## Specification

[`../specifications/tmlu-needs-identification.feature`](../specifications/tmlu-needs-identification.feature)

## Contract

[`../contracts/tmlu-needs-identification.md`](../contracts/tmlu-needs-identification.md) (draft). The link to the Product Team is in [`../contracts/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md`](../contracts/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md) (draft), which so far covers the facilitation of commitment negotiation only.

## Open questions

1. Partly closed (steward survey, Coaching & Advice 4): a request arrives through Service request intake. What intake may record of it is open (`bss.undecided.confidential-request-record`).
2. Closed (steward survey, Coaching & Advice 5): needs are identified before responsibilities are allocated and commitments negotiated, in every journey. How a need relates to a responsibility and to a TMLU commitment is still not defined (the Product Team glossary notes the same gap).
3. Whether the list of needs is a TMLU record. The graph has the team keeping it; if it is a TMLU record Business Support may hold no copy, and what a facilitator's engagement note may hold is then the question already open in the policy (open question 1 there).
4. What a "need" is. Only the operating model, a working draft, says.
5. Other teams. No context-map row carries TMLU facilitation to the Technical Team, the Management Team or the Business Support Team's own Responsibilities & TMLUs. The Business Support Team's own case proceeds (steward survey, Coaching & Advice 6). Management Team members have TMLUs agreed by consensus (steward survey, Coaching & Advice 13); whether TMLU facilitation serves them is not decided.
6. What the TMLU procedures require of needs identification. They sit in Governance and are not in the catalog or the RAG; needs agreement from `mgmt-strategy-governance`.
7. A first TMLU for one new member: whether "the team's needs" are identified afresh for each new member, or the needs already identified are used. The domain map speaks of "supporting teams through identifying needs"; neither journey says.
8. The operating model (a working draft) proposes "restricted AI access for gap/dependency analysis" and says "AI must not make consequential personnel decisions". No recorded decision turns either into a rule, and no law on AI use in employment matters is in the RAG (US federal and the states involved, which are not listed; Canada). The scenarios keep AI to structure, prompts and drafting, as the graph's mode reason says.
