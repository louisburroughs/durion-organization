---
id: mgmt:catalog/capability/common-hiring-within-corporate-procedures
status: accepted
steward: mgmt:role/management-membership-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/common-hiring-within-corporate-procedures]
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/_schemas/README.md
  - pt:catalog/capability/member-selection-and-hiring
  - pt:catalog/contract/member-selection-and-hiring
  - bss:catalog/capability/hiring-under-corporate-procedures
  - bss:catalog/contract/hiring-under-corporate-procedures
  - tech:catalog/capability/hiring-within-corporate-procedures
  - tech:catalog/contract/hiring-within-corporate-procedures
  - mgmt:catalog/capability/team-hiring-within-procedures
  - mgmt:catalog/contract/team-hiring-within-procedures
  - mgmt:catalog/contract/new-hire-intake
  - mgmt:rag/organizational-operating-model
---

# Hiring within corporate procedures (common)

The team hands its selected hire over for employment and follows the corporate hiring procedures. The team has chosen the person; this capability is the team's side of the hire, and the Management Team employs the person.

This is a **slot**: an abstract capability of the common shape *Hiring a team member* (`mgmt:journey/common-member-hiring`). It is written once, for "the team" (any of the four teams). Each team fills it with its own capability (`is_a`) and adds only its bindings and recorded differences (Management domain map, Decisions from review, 4 and 5 December 2026).

## Where it sits

In each team's **Team Management** domain (in the Product Team, the **Management** domain), in the subdomain its filler is `part_of`. A subdomain says where the responsibility sits; it does not act.

## Filled by

| Team | Filler |
| --- | --- |
| Product Team | Member selection and hiring (`pt:capability/member-selection-and-hiring`), which also fills Member selection (common) |
| Business Support Team | Hiring under corporate procedures (`bss:capability/hiring-under-corporate-procedures`) |
| Technical Team | Hiring within corporate procedures (`tech:capability/hiring-within-corporate-procedures`) |
| Management Team | Team hiring within procedures (`mgmt:capability/team-hiring-within-procedures`) |

## Roles

No role id is used here; roles are bound per team.

- **Accountable:** the team's membership role (the role each filler is `owned_by`).
- **Contributing:** none in the common version. The team's budget role does not contribute to the hand-over: there is no budget confirmation (decision of 5 December 2026; see Differences, 2).
- **From the Management Team:** the roles behind the shared capabilities of stage 7 (New-hire intake, Offer of employment, the checks, Employment agreements).

The accountable role is accountable for the hire being carried through. The choice of person is the team's, made in [Member selection (common)](common-member-selection.md).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

A slot has no mode and no provider. Each filler carries its own candidate mode in its team's graph.

## Starts when

The team has selected a candidate by consensus (stage 6 of the shape) and the selected hire is to be handed over for employment (stage 7). In `mgmt:journey/new-hire-employment` this is stage 1, "Receipt of the selected hire from the team".

## Ends when

The selected hire has been handed over to the Management Team for employment; or the hire has ended without a new member (a decline on a published condition, or the person's withdrawal).

The shape's outcome, "the selected person is employed by Durion and is a member of the team", is reached after the hand-over and depends on the Management Team's shared capabilities of stage 7. The order of the offer, the checks, the approval and the agreement is not decided (shape, stage 7 gap).

## Exceptions

Settled by a recorded decision:

- **A published condition of employment is not met.** The Management Team declines the hire on that condition, and on no other ground ([hire approval on published conditions only](../policies/hire-approval-on-published-conditions.md)).
- **The offer.** The Management Team makes it, in Talent acquisition, on the team's selection; this capability never makes an offer (Management domain map, Decisions from review, 4 December 2026).

Not settled; each is an open question:

- The hire does not fit the corporate personnel and budget procedures. The procedures are not defined.
- The selected person withdraws, or the team changes its selection after the hand-over.

## Rules it depends on

No new rule is written.

- [Hiring within corporate procedures](../policies/hiring-within-corporate-procedures.md)
- [Hire approval on published conditions only](../policies/hire-approval-on-published-conditions.md)
- [Published roles and base pay](../policies/published-roles-and-base-pay.md)
- [Only the Management Team ends employment](../invariants/only-management-ends-employment.md) (the limit of what the team's side covers)
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (worded for a Product Team; extended to the other teams by their domain maps and the operating model)
- For a Product Team: [The team selects its own members](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md)

## Used by

- `mgmt:journey/common-member-hiring`, "Hiring a team member (common shape)", stage 7 (`employment`), Hand-over of the selected hire for employment.
- Through its fillers: each team's own hiring journey, and `mgmt:journey/new-hire-employment`, stage 1.

## Specification

[`../specifications/common-hiring-within-corporate-procedures.feature`](../specifications/common-hiring-within-corporate-procedures.feature)

## Contract

[`../contracts/common-hiring-within-corporate-procedures.md`](../contracts/common-hiring-within-corporate-procedures.md) (draft)

## Personal data

Who the selected person is, and how the hire ended, are the team's own records, held in its Membership & hiring subdomain. After the hand-over the person's records are held in Human Resources (Management Team). Nothing about a person is stored in this repository.

## Differences between the teams' versions

Where the versions differ the Product Team's wording is kept. Nothing here is decided, except items 2 and 4.

1. **One capability or two.** In the Product Team the selection and the hand-over are one capability filling two slots; in the other three teams the hand-over is its own capability.
2. **Budget confirmation as a condition of the hand-over.** Settled by the decision of 5 December 2026 (Management domain map, Decisions from review): the budget check is the hiring team's own check at stage 2, not an approval; nobody confirms or approves the budget for a hire, and no budget confirmation is a condition of the hand-over. The common contract has no budget condition. The Business Support, Technical and Management versions carried a budget confirmation as a precondition of the hand-over; they were brought into line on 5 December 2026 (the precondition is removed in each contract), and the Product Team's had none. The graphs no longer carry the confirmation.
3. **Approval of the hand-over by the team's membership role.** Technical Team only (from its filler's candidate mode). Left out.
4. **Budget confirmation inside the capability, at an earlier stage.** The Technical Team's filler was also used at its stage 2 and took the staffing need and the operating budget as inputs. Left out; settled with item 2 (there is no budget confirmation), and that version was brought into line on 5 December 2026: it is no longer used at stage 2 and the two inputs are removed. Still differing, by that entry's own open question 4: the name of stage 2 in `tech:journey/member-hiring`, "Confirmation of budget for the hire".
5. **The hand-back and placement.** Business Support's version receives the employee back and places the person in the team, then passes to onboarding. The Product Team's says the person is a member of the team once employed by Durion. The Product Team's wording is kept; when a person counts as placed is open.
6. **Published base pay in the hand-over.** The Management Team's version guarantees that no base pay other than the published rate is put forward. The others name the published role only.
7. **Own-team conflict of interest and C-level roles.** Management Team only: the people who receive, approve or offer belong to the team that selected; the board sets C-level roles.
8. **Whether an agreed message carries the hand-over.** A context-map row and a cross-domain contract exist for Product Teams only; the other three teams have none.
9. **Whether the checks and published conditions apply to the non-Product teams' own hires** as to a Product Team's is parked in the Management domain map (open question 8).

## Open questions

1. Corporate personnel and budget procedures are not defined, so a hire that does not fit them has no outcome.
2. Settled; no longer open (difference 2). The number is kept so that references to the questions below still hold.
3. What the team hands over beyond the selected person's identity and the published role: no agreed message exists.
4. What the team does when a hire is declined at intake, the person withdraws, or the team changes its selection after the hand-over.
5. When a person counts as a member of the team (hand-back, start date, first day) is not recorded.
6. Who tells the selected person and the candidates not selected what happens next.
7. Which hiring rules are law: none is stated here. US federal law first, then the states involved, which are not listed; Canada differs by province.
8. **Role question, parked:** who holds each team's membership role is a role question for the Management domain map's open questions.
