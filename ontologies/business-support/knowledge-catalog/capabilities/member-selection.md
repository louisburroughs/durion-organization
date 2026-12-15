---
id: bss:catalog/capability/member-selection
status: accepted
steward: bss:role/bss-membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/member-selection]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - bss:catalog/contract/hiring-under-corporate-procedures
  - pt:catalog/capability/member-selection-and-hiring
  - bss:rag/research-note-selection-and-applicant-records
  - mgmt:rag/organizational-operating-model
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 3)
---

# Member selection

Choosing who joins the Business Support Team, with the team making the selection decision. It ends with the team's selection; carrying the selected person through to employment is a separate capability, Hiring under corporate procedures.

## Where it sits

Subdomain **Membership & hiring**, in the Business Support Team's **Team Management** domain. (A subdomain says where the responsibility sits; it does not act.) The domain map: "Selecting and hiring the team's own members within corporate personnel and budget procedures."

The graph relates the capability to Candidate screening support ("preliminary candidate filtering on request"), a subdomain of the same team's People Enablement domain.

## Roles

- **Accountable:** Business Support membership coordinator (`bss:role/bss-membership-coordinator`).
- **Contributing:** the graph lists no contributing role for this capability.
- **In the journey, stage 6:** Business Support consensus steward (the team's consensus decision) and People-practice trainer (hiring and interviewing training and materials).

The coordinator is accountable for the selection being run and recorded. The choice of person is the team's, made in Consensus decision-making (`bss:capability/consensus-decision-making`).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **human-only**; provider **in-house**. Reason given there: "Choosing a colleague rests on trust and the team's own judgement; automated selection may also be restricted by law (jurisdiction to check)." The legal part of that reason is not sourced; see Open questions.

## Starts when

The team has a vacancy opened within corporate hiring procedures and candidates for it (`bss:journey/member-hiring`, stages 3 to 5), and is to choose its new member (stage 6, "Selection of the new member by the team"). Candidates reach the team through application intake, and the applicant record starts at the first application, for every open role of the team; screening is added only when the team asks (steward survey, Team Management 1, 7 December 2026).

The team interviews the candidates and selects by consensus. A member who screened the candidates takes part in the interviews and the selection as an ordinary member (steward survey, Team Management 3, 7 December 2026).

## Ends when

The candidate the team reached consensus on is recorded as the team's selection and passes to [Hiring under corporate procedures](hiring-under-corporate-procedures.md) (stage 7); or nobody is selected.

## Exceptions

Settled by a recorded decision:

- **Preliminary screening never decides, and never includes a background check.** Screening is "at a team's request; the team makes the hiring decision" (domain map, Candidate screening support). A background check is carried out only in the Management Team's Human Resources domain, after the team has selected (domain map, Decisions from review, 4 December 2026).
- **The member who screened takes part as an ordinary member.** Where a member of the team screened the candidates in Candidate screening support, that member interviews and takes part in the selection like any other member; the screening stays advisory and the choice is the whole team's (steward survey, Team Management 3).
- **Only the team hands its selected hire over.** The selection passes to Hiring under corporate procedures, in which the team alone hands the selected person over; Candidate screening support does not hand over from the applicant record (steward survey, Team Management 3).
- **Selection does not offer or employ.** The Management Team makes the offer, in Talent acquisition, on the team's selection, and approves the hire against published conditions of employment only (Management domain map, Decisions from review, 4 December 2026).

- **The team does not reach consensus on any candidate.** Nobody is selected. The matter goes first to Business Support's consensus facilitation, then, if still unresolved, by escalation to the Management Team (Governance), the same route as a Product Team's. The outcome is not the team's selection: it only returns the matter to the team, as input (K-03), and the team must then reach consensus on a candidate itself before anything passes to the hand-over (decisions of 5 December 2026, Management domain map, Decisions from review; [Consensus decision-making](consensus-decision-making.md), Exceptions). The team's own disagreement is facilitated by a Coaching & Advice member who steps outside the debate (steward survey, Coaching & Advice 6).

Not settled; each is an open question:

- A member of the team has a personal stake in a candidate.
- The member comes by transfer from the Technical Team (`tech:journey/transfer-to-business-support`), which does not use this capability.

## Rules it depends on

No new rule is written for this capability.

- [Hiring within corporate procedures](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md) (Management Team, draft): "Every team selects and hires its own members within corporate personnel and budget procedures"; point 1, "The team decides".
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft), as the Business Support domain map and the operating model extend it to this team: the selection is a collective decision.
- [Screening is advisory](../policies/screening-is-advisory.md) (draft). Its open question 1 asks whether it reads for every requesting team; the domain-map row it rests on says "at a team's request".
- [Hire approval on published conditions only](../../../management/knowledge-catalog/policies/hire-approval-on-published-conditions.md) (Management Team, draft): what follows the selection.
- [The team selects its own members](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md) (Product Team, draft) is the Product Team's counterpart, linked for comparison only; the Business Support Team's own statement is the domain-map row for Membership & hiring.

## Used by

- `bss:journey/member-hiring`, "Hiring a Business Support Team member", stage 6, Selection of the new member by the team.

## Specification

[`../specifications/member-selection.feature`](../specifications/member-selection.feature)

## Contract

[`../contracts/member-selection.md`](../contracts/member-selection.md) (draft)

## Personal data

Who the candidates are, what the team learned of them, any screening result and the team's selection are personal data, held in Membership & hiring, the team's own records (a screening result is held in Candidate screening support until it is handed back). Nothing about a person is stored in this repository.

## Evidence

Outside evidence on selection of candidates and applicant records is in the Business Support RAG: [`bss:rag/research-note-selection-and-applicant-records`](../../rag/sources/research-notes/selection-and-applicant-records.md), at US federal and Canadian federal level only. Evidence is not policy: no catalog entry yet states a rule for Durion from it, and this entry states none.

## Open questions

1. **No context-map row carries the Business Support Team's own selection.** The team's own screening request and training request have rows (open register 3, bss3-028); no row carries the selection itself, and no cross-domain contract was written.
2. Settled; no longer open: the member who screened the team's own candidates takes part in the selection as an ordinary member (steward survey, Team Management 3, 7 December 2026).
3. Settled; no longer open: the team interviews the candidates before it selects (steward survey, Team Management 3, 7 December 2026). Still open: the journey's stage 6 names no interviewing capability (a graph question).
4. **Which selection criteria are lawful, and what AI may do in comparing candidates.** No rule is in a catalog. The research note (Evidence) holds general US federal findings on selection practices and tests (its findings 7 to 11) and records as gaps that no position specific to software or AI in selection could be fetched and that no US state was surveyed, state and local rules on automated hiring tools included. So the graph's remark that automated selection "may also be restricted by law" has no specific source in the RAG. US federal law first, then the states involved, which are not listed; Canada differs by province.
5. Settled; no longer open: where a failed consensus on a candidate goes. Business Support's consensus facilitation first, then escalation to the Management Team; the outcome only returns the matter to the team, which must then reach consensus on a candidate itself, and nobody is handed over for employment on the outcome of an escalation alone (decisions of 5 December 2026, Management domain map, Decisions from review; Exceptions). The number is kept so that references to the questions below still hold. Still open: whether the team may keep looking or give up the vacancy instead; what happens if the team still cannot reach consensus after the matter has returned to it.
6. **A personal stake in a candidate.** Depends on the Management Team's conflict-of-interest rule, which is not in a catalog. Settled in part (The Board, K-24, 10 December 2026): at the meeting a member with a personal stake gives facts when asked, then leaves (P-40); what is recorded follows P-27; both apply in every team. Governance's conflict-of-interest rule itself is still not in a catalog.
7. **Who tells the candidates not selected**, and what record of the selection the team keeps and for how long. The retention schedule sets no period for candidate records (Non-hire record disposal, open question 1).
8. **Role question, parked:** who holds the Business Support membership coordinator role is a role question for the Management domain map's open questions.
