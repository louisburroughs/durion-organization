---
id: bss:catalog/capability/vendor-security-requirements-guidance
status: accepted
steward: bss:role/vendor-security-liaison
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/vendor-security-requirements-guidance]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/policy/procurement-advice-is-advisory
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/contract/security-policy-risk-to-vendor-management-vendor-security-requirements
  - bss:catalog/capability/vendor-security-requirements
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 12)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 10)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 6)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-022)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-051)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-100, Q-067)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-27, C-28)
---

# Vendor security requirements guidance

Explains the security requirements vendors must meet and the vendor security checklist, helps a team work out which evidence to gather, and points it to the vendor check held in Security policy & risk, whose signed-off result it can explain. It produces, approves and declines no check result (second confirmation cycle, 10 December 2026: Q-100 option (a), C-27 A). The team decides what to do about the vendor.

It is written for the journey *Finding and engaging a recruiting partner for a team* (`bss:journey/recruiting-partner-engagement`, stage 3). What the capability does in the other journeys that use it is covered only as far as the graph's description reaches.

## Where it sits

Subdomain **Vendor management advice**, in the **Procurement Advisory** domain of the Business Support Team (`bss:subdomain/vendor-management`). The domain map gives the subdomain "Guidance on choosing vendors, on their performance, renewals and exit (including exit and data-return terms), and on the security requirements vendors must meet. On request, supplier-risk guidance and a checklist for a team's own vendor contract; the team makes and keeps its own result". (A subdomain says where the responsibility sits; it does not act.)

The graph relates the capability to two other places:

- **Security policy & risk** (Business Support, Data Management & Security), "setting of the vendor security requirements". The context map carries the row "Security policy & risk | Vendor management advice | vendor security requirements | Vendors must meet security requirements"; its cross-domain contract exists. The requirements are set there and only explained here.
- **Purchasing & outside services** (Product Team, Finance), "application of the requirements to its vendors". The row "Vendor management advice" (supplier-risk guidance and checklist, on request, for a team's own vendor contract, out to the team) carries the security part of that guidance together with Vendor dependency advice (open register bss-022); the row "sourcing and vendor advice" names Sourcing & purchasing advice and is left as it is. A request, the vendor's evidence or a result in the other direction is still open (Open questions, 3).

The vendor check is held by Vendor security requirements (`bss:capability/vendor-security-requirements`, Security policy & risk): Security policy & risk assesses a vendor against versioned requirements and signs off the result, not the purchase (decisions-steward-survey.md, Legal 3; open register bss-041). In the second confirmation cycle (Q-100 option (a); The Board, C-27 A) the check operations left this capability, which keeps the explanation, help working out which evidence to gather, and a read of the signed-off result so that it can be explained to the team. The team asks for the check, gives the vendor's evidence and receives the signed-off result on the two-way row Purchasing & outside services to Security policy & risk (Q-100).

## Roles

- **Accountable:** Vendor security liaison (`bss:role/vendor-security-liaison`), "Responsibility for helping Product Teams understand and check the security requirements their vendors must meet, using Business Support's published security and privacy policies".
- **Contributing:** Vendor relationship advisor (`bss:role/vendor-relationship-advisor`), "Placement of the security check in vendor selection and renewal"; Procurement guidance curator (`bss:role/procurement-guidance-curator`), "Vendor security checklist for self-service use".
- **In this journey** (stage 3, "Vendor security and privacy check of candidate-data handling"): the Vendor security liaison, the Privacy officer (`bss:role/privacy-officer`), who is accountable for Data protection impact checks at the same stage, and the Security risk architect (`bss:role/security-risk-architect`). The stage names no Product Team role.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Mode **AI-autonomous** (The Board, C-28 A, 10 December 2026; it was AI-led and human-approved, with AI-autonomous as a secondary mode, while the check was held here); provider **in-house** (candidate, from the graph). With the check gone, only explanation and reads are left, so an explanation reaches a team without a prior review; the approval of each assessment is in Security policy & risk, where the Security risk architect signs off and the Privacy officer contributes where personal data is involved (The Board, third open register R-11, bss3-079). The graph's mode reason ("Only explanation and reads are left; the vendor check and its sign-off are held in Security policy & risk ...") is agreed by Business Support as it stands (third open register bss3-023, 10 December 2026).

## Starts when

- A team asks which security requirements a vendor must meet, which evidence to gather, or whether a vendor meets them (`bss:journey/vendor-security-check`, trigger: "A team asks whether a vendor meets the security requirements, at selection, renewal or after a change at the vendor").
- In `bss:journey/recruiting-partner-engagement`, stage 3: suitable recruiting partners have been found (stage 2) and their handling of candidate data is to be checked before the team's choice (stage 4). The check is a condition of engaging any recruiting partner who handles personal data, so it runs for every partner the team would engage (decisions-steward-survey.md, People Enablement 10); it runs in Security policy & risk, and this capability explains it.

## Ends when

- For an explanation: the team knows which published vendor security requirements apply to the vendor, what they ask and which evidence to gather.
- For a question whether a vendor meets them: the team has been pointed to the check in Security policy & risk, or, once a result has been signed off there, has had it explained. The journey's outcome ("The team knows whether the vendor meets the requirements and what is missing, and decides what to do", `bss:journey/vendor-security-check`) is reached with the result signed off in Security policy & risk.

The capability never ends with a vendor chosen, refused, contracted or paid, and never with a requirement set, changed or waived.

## Exceptions

Settled by a recorded source:

- **Only published requirements are explained or checked against.** Vendor management advice may "Read the published requirements; explain them to a team in its guidance" and may not "Treat a draft as a requirement; set, change or waive a requirement" (cross-domain contract `security-policy-risk-to-vendor-management-vendor-security-requirements`, Permitted interactions).
- **No check is made, and no result produced, approved or declined, here.** A team that asks whether a vendor meets the requirements is pointed to the check in Security policy & risk; a result is explained only once signed off there (Legal 3; bss-041; Q-100 option (a); C-27 A).
- **A result is not a purchase decision.** It says what is met and what is missing; the team places its own orders and manages its own vendors within its limits ([policy](../policies/procurement-advice-is-advisory.md)). The security requirements themselves are a constraint the team accepts as it is, "with an explanation and help to meet them" (context map, design principle 2).
- **Privacy requirements are not set or checked here.** They are published in Privacy & data protection ([policy](../policies/privacy-requirements-published-once-for-every-team.md)); at stage 3 of this journey the privacy side of a recruiting partner's handling of candidate data is Data protection impact checks (`bss:capability/data-protection-impact-checks`, Privacy & data protection).
- **The data classification sets which requirements apply.** The requirements explained are those the classification of the data the vendor will handle makes apply (decisions-steward-survey.md, Data Management & Security 12).
- **The check comes before the team's choice.** The result signed off in Security policy & risk reaches the team before it chooses the vendor, and the team is told so here; security and privacy results reach contract drafting as recommended terms the team adopts, which is Security policy & risk's and Contract support's side (Data Management & Security 12).
- **A recruiting partner who handles personal data.** The vendor security check (with the privacy impact check) is a condition of engaging the partner. A partner who fails is not engaged unless the owning team accepts the risk in writing, for a limited time and within appetite, where the policy allows it, or an exception is recorded in Security policy & risk; nobody accepts a risk above appetite. Otherwise another partner is sought. A changed requirement starts a re-check (People Enablement 10, as amended in review).
- **Any vendor that does not meet a requirement.** A "not met" is a risk the owning team handles by an exception in Security policy & risk, a compensating control, or not buying; nobody accepts it above appetite (decisions-steward-survey.md, Legal 3). This capability chooses none of the three.
- **The Management Team's own purchases.** Vendor security, privacy, supplier-risk and sanctions checks run during vendor assessment and are conditions of signature; a failed check returns the purchase to selection (Management decisions-steward-survey.md, Shared Operations 6; needs agreement from `bss-data-management-security` and `bss-legal`).

Not settled; each is an open question:

- The content of the requirements: none is in the repository (`bss:catalog/capability/vendor-security-requirements`, open question 10), so nothing can be explained today.
- Which evidence from a vendor is acceptable (`bss:journey/vendor-security-check`, stage 2, gap): a question of the check in Security policy & risk; here only what the published requirements ask for is named.
- A request from a team that is not a Product Team (Open questions, 5).

## Rules it depends on

- [Procurement advice is advisory: the team buys](../policies/procurement-advice-is-advisory.md) (`bss:catalog/policy/procurement-advice-is-advisory`, draft): a result chooses no vendor and approves no purchase. Its "What it does not change" section records that the non-negotiable security constraints still apply, with an explanation and help to meet them.
- [Privacy requirements are published once, for every team, with help to meet them](../policies/privacy-requirements-published-once-for-every-team.md) (draft): the privacy side of a vendor's handling of personal data is not this capability's.

Not rule entries, but recorded: the coupling "Data Management & Security → other domains: Open host service, published language" (context map, section 2); teams are not charged (domain map, Scope decisions, "Funding"). No rule in any catalog states that vendors must meet security requirements; the only text is the context-map row's reason (`bss:catalog/capability/vendor-security-requirements`, open question 7).

No new rule is written with this entry.

## Used by

- `bss:journey/recruiting-partner-engagement`, stage 3, "Vendor security and privacy check of candidate-data handling"
- `bss:journey/recruiting-partner-sourcing-advice`, stage 3
- `bss:journey/vendor-security-check`, stages 1 and 2
- `bss:journey/vendor-security-assessment`, stage 1
- `bss:journey/vendor-selection-advice`, stage 2
- `bss:journey/vendor-renewal-or-exit-advice`, stage 1
- `bss:journey/buying-rule-change-propagation`, stages 2 and 4
- `bss:journey/external-programme-adoption`, stage 2
- `bss:journey/external-training-programme-adoption`, stage 3
- `pt:journey/product-purchase-to-payment`, stage 3
- `tech:journey/technology-scouting-to-experiment`, stage 3

Only the first was examined for this draft; `bss:journey/vendor-security-check` was read for where the capability starts and ends.

## Specification

[`../specifications/vendor-security-requirements-guidance.feature`](../specifications/vendor-security-requirements-guidance.feature)

## Contract

[`../contracts/vendor-security-requirements-guidance.md`](../contracts/vendor-security-requirements-guidance.md) (draft). The published requirements arrive under [`../contracts/security-policy-risk-to-vendor-management-vendor-security-requirements.md`](../contracts/security-policy-risk-to-vendor-management-vendor-security-requirements.md) (draft). The rows towards a Product Team are realized by [`../contracts/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md`](../contracts/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md) (draft; its "Vendor advice" line is marked Open) and, for the security part of supplier-risk guidance, [`../contracts/vendor-management-to-purchasing-outside-services-vendor-management-advice.md`](../contracts/vendor-management-to-purchasing-outside-services-vendor-management-advice.md) (draft; second open register bss2-051).

## Evidence

Nothing in the Business Support or Management RAG covers security requirements for vendors, or what Durion owes when a vendor such as a recruiting partner handles candidates' personal data, in any jurisdiction. This entry states no law, standard or contractual duty. The points are listed as evidence needed in the run's notes (United States: federal and the states involved, which are not listed; then Canada, federal and provincial).

## Open questions

1. **Settled and carried through: where the check sits.** Security policy & risk assesses a vendor and signs off the result (Legal 3), by Vendor security requirements (open register bss-041); `bss.undecided.vendor-check-holder` is retired (second open register, point 16). In the second confirmation cycle (10 December 2026) the check parts left this capability (Q-100 option (a), with `bss-data-management-security`'s consent; The Board, C-27 A): this entry, its specification, contract and tool design now describe the explanation, help with evidence and the read of the signed-off result only. The graph's description, mode (C-28 A) and the five stage `uses` edges to `bss:capability/vendor-security-requirements` are the steward's to change. Settled: the Security risk architect signs off, with the Privacy officer contributing where personal data is involved (The Board, third open register R-11, bss3-079). The typed edges that ordered or paired the check (`precedes` `vendor-selection-guidance`, `parallel_with` `data-protection-impact-checks`) move to `bss:capability/vendor-security-requirements` (bss3-021).
2. **Settled: the check comes before the team's choice** (Data Management & Security 12), and for a recruiting partner who handles personal data it is a condition of engaging the partner, with the risk-acceptance and exception route and a re-check on a changed requirement (People Enablement 10). For the Management Team's own purchases it is a condition of signature (Shared Operations 6). Whether a Product Team's other vendors may be contracted while a check is still outstanding, beyond "before the choice", is not recorded.
3. **Settled in part: one row out to a Product Team** (open register bss-022; cross-domain contract written, second open register bss2-051): "Vendor management advice" carries the security part of supplier-risk guidance and the checklist, out to the team. No row carries a request or the vendor's evidence from a Product Team, or anything between Vendor management advice and the Technical Team or the Management Team; both rows to a Product Team are one-way. Needs agreement from `pt-finance`.
4. **Settled: what follows a result of "not met"** (Legal 3; Exceptions above). Still open: which evidence is acceptable, a recorded gap in `bss:journey/vendor-security-check`; the stage 4 gap of that journey on "not met" is for the graph to close. No context-map row carries a result on to Security policy & risk for a risk assessment or a non-conformance. Needs agreement from `bss-data-management-security`.
5. **Which teams may ask.** Business Support's own buying, the Technical Team (`tech:journey/technology-scouting-to-experiment`) and the Management Team's corporate buyer (`bss:journey/vendor-security-assessment`, stage 1) appear as users of guidance the domain map scopes to Product Teams.
6. **How the security check and the privacy impact check at stage 3 relate.** They sit in two domains and are approved by two roles; whether the team receives one result or two, and whether either waits for the other, is not recorded. Their `parallel_with` edge now joins the check itself (`bss:capability/vendor-security-requirements`) and `data-protection-impact-checks` (bss3-021), so the question is `bss-data-management-security`'s.
7. **Whether a vendor's evidence holds personal data** (for example details of the vendor's people), and whether a vendor who is one person (a sole trader, recorded by trading name only, with privacy requirements applying; The Board, C-02, bss5-061) makes the evidence personal data. This entry assumes the evidence holds none; to be reviewed. In this journey the vendor handles candidates' personal data, but no candidate's data is an input here.
8. **How Vendor management advice learns that a requirement changed** (`bss:journey/buying-rule-change-propagation`). For a recruiting partner who handles personal data, a changed requirement starts a re-check (People Enablement 10); for other vendors, what happens to checks already made is not recorded.
9. **Whether a check is recorded, where and for how long** (Records management & retention); the service level; where the vendor security checklist is published; and the candidate role names.
