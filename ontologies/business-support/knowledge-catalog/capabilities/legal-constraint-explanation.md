---
id: bss:catalog/capability/legal-constraint-explanation
status: accepted
steward: bss:role/regulatory-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/legal-constraint-explanation]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/journey-map.md, "ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 3)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 2)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 2)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-120)"]
---

# Legal constraint explanation

Explains to a team which legal constraints apply to what it wants to do, and why.

## Where it sits

Regulatory & compliance advisory, in the Legal domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: Regulatory advisor (`bss:role/regulatory-advisor`), whose description is "explaining the legal constraints that apply to a team's work and designing compliant alternatives with the team, without holding a veto".
- Contributing: none recorded on the capability. In `bss:journey/framework-or-law-change-realignment`, stage 2, the People-practice trainer (`bss:role/people-practice-trainer`) and the Candidate screener (`bss:role/candidate-screener`) appear beside it as the roles whose materials and screening steps are assessed.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-led and human-approved**, **third-party**. "Saying which legal constraints apply is legal advice from the outside service; a role holder reviews and passes it to the team." The provider follows the decision that legal advice is given by a third-party expert service ([policy](../policies/legal-advice-from-third-party-expert-service.md)).

## Starts when

A team asks which legal constraints apply to something it wants to do (`bss:journey/compliant-path-design`: "A team asks whether a plan (a feature, campaign, market, deal or practice) is legally possible").

In `bss:journey/framework-or-law-change-realignment`, stage 2: a change has been received (a changed employment obligation reported by Compliance, or a change to hiring procedures or role and pay frameworks) and the materials and screening steps it affects are being assessed. People-practice training & materials reads Compliance's published obligations register directly and asks here only when it needs an explanation; its revision does not wait for one (decided 7 December 2026, People Enablement 3).

Also on request: the screening role in Candidate screening support checks screening criteria against the published hiring practices and US federal equal-employment rules itself and asks here only when unsure (Team Management 2); and a method steward asks for confirmation of the advertising and consent constraints built into a new or changed marketing or analytics method, template or data-use guidance (Marketing & Analytics Enablement 2).

## Ends when

The team that asked has been told which legal constraints apply and why, in an explanation the Regulatory advisor has reviewed and approved. In `bss:journey/compliant-path-design` the matching outcome is "The team knows which constraints apply".

## Exceptions

Settled by a recorded source:

- **The explanation is not a veto and not an approval.** The accountable role holds no veto (graph), and the Business Support Team enables rather than gates. A legal obligation is one of the constraints a team must accept as it is, and it comes "with an explanation and help to meet them" (context map, design principle 2). Where the team's preferred path is blocked, the help is compliant-path design ([Compliant-path design](compliant-path-design.md)).
- **A jurisdiction that is not known is left open, not chosen.** The US states where Durion's people and customers are located are not listed, so an explanation that depends on the state names that as an open point (gap in `bss:journey/compliant-path-design`, stage 2; repository jurisdiction convention in `CLAUDE.md`).
- **This capability changes nothing but the team's knowledge.** Training, materials and screening guides are changed in People-practice training & materials and Candidate screening support (journey stage 3), contracts in Contract support, privacy requirements in Privacy & data protection.
- **Disputes and litigation** are owned by the Management Team's Disputes & claims; Legal advises and supports the case (domain map, Decisions from review).
- **On request only; nothing waits for it** (People Enablement 3; Team Management 2). A revision of the people-practice materials does not wait for an explanation, and screening does not wait unless the screening role is unsure.
- **Confirming a method's constraints is not approving the method** (Marketing & Analytics Enablement 2). Regulatory & compliance advisory confirms new or changed advertising and consent constraints; Privacy & data protection confirms privacy constraints; the method steward approves; reused confirmed constraints need no second confirmation.
- **Not widened to financing documents, and no capability added** (open register, bss-120, confirmed 9 December 2026). This capability stays framed for a team's own work. Legal's contribution to a financing is limited to explaining Durion-side constraints (what a contract obliges, a compliant path), on request, through the existing row to Finance & Investor Relations, whose wording becomes "legal constraint explanation for a financing, on request" instead of "legal advice on financing documents". Legal does not draft financing documents (bss-119). Securities-offering law and which state's rules apply are evidence still needed (bss-111), not stated here.
- **A reserved matter is referred by the team, not escalated** (Q-046; bss3-039; bss4-049): the team refers it to `mgmt:capability/obligations-register-publication`; Legal makes no referral and keeps no gate.

Not settled; each is an open question:

- The outside service cannot deliver, or delivers late.
- The Regulatory advisor does not accept what the service returns.
- The team disagrees with the explanation.

## Rules it depends on

- [Legal advice comes from a third-party expert service](../policies/legal-advice-from-third-party-expert-service.md) (Business Support Team, draft; written with this entry).
- "Enable, don't gate" and the list of constraints a team must accept as they are (context map, design principles; `CLAUDE.md`, context-map design rules). Recorded, but no catalog entry states them as a rule. See Open questions.
- The Management Team's obligations register is where the obligations that bind the corporation are published (`mgmt:capability/obligations-register-publication`; its entry is being written in the same run). This capability explains; it does not decide which obligations bind Durion.

## Used by

- `bss:journey/framework-or-law-change-realignment`, stage 2, "Assessment of the materials and screening steps affected"
- `bss:journey/compliant-path-design`, stage 2, "Explanation of the applicable constraints and jurisdictions"
- `bss:journey/people-practice-materials-upkeep`, stage 3
- `bss:journey/screening-challenge-review`, stage 3
- `bss:journey/personal-data-breach-notification`, stage 2
- `bss:journey/privacy-request-handling`, stage 2
- `bss:journey/records-production`, stage 2
- `bss:journey/contract-request-to-signature`, stage 3
- `bss:journey/marketing-method-lifecycle`, stage 3
- `bss:journey/method-application-help`, stage 4
- `bss:journey/buying-rule-change-propagation`, stage 1
- `mgmt:journey/termination`, stage 3
- `mgmt:journey/customer-data-loss-risk-report`, stage 3
- `mgmt:journey/obligation-adoption`, stage 7
- `mgmt:journey/regulatory-inspection`, stage 3
- `mgmt:journey/government-inquiry-response`, stage 4
- `mgmt:journey/operating-rule-revision`, stage 3

## Specification

[`../specifications/legal-constraint-explanation.feature`](../specifications/legal-constraint-explanation.feature)

## Contract

[`../contracts/legal-constraint-explanation.md`](../contracts/legal-constraint-explanation.md) (draft)

## Evidence

The Business Support RAG holds one research note on selection and applicant records (`bss:rag/research-note-selection-and-applicant-records`; US federal and Canadian federal only). It is evidence for the content of an explanation about hiring, not for how this capability works, and this entry states no law from it. Nothing in the RAG covers the law on giving or passing on legal advice, or the employment law of any US state or Canadian province.

## Open questions

1. Is the third-party expert service the "External law firms" party of the context map, and is it put in place by Outside counsel engagement (`bss:capability/outside-counsel-engagement`, in-house) or by something else? `bss:journey/compliant-path-design` lists "Specialist advice from outside counsel where needed" as a separate stage after the explanation, which reads as if the explanation itself came from somewhere else.
2. The explanation crosses from Legal to People Enablement in this journey, and no context-map row carries it (the only link from Regulatory & compliance advisory to a team reads "compliant-path design", to Product Teams). Between domains only agreed messages cross.
3. *Closed by People Enablement 3 and Legal 14 (second open register, confirmation 16, 10 December 2026):* People-practice training & materials reads Compliance's register itself and names the changed obligation when it asks; Regulatory & compliance advisory watches the law itself and passes changes to Compliance, so no message carries a changed obligation to it and `bss.undecided.obligation-change-message` is retired. The context maps still carry "obligations" two-way with the Management Team's Compliance with no contract.
4. What happens when the outside service cannot deliver, and whether a time limit applies to an explanation, is not recorded.
5. What the Regulatory advisor's approval covers (that the explanation answers the question asked and is in Durion's terms, or also its legal correctness) is not recorded. The decision says only "approves or works with the result".
6. Which US states (and whether Canada) an explanation must cover is open, because the states where people and customers are located are not listed.
7. In journeys about one person (for example `mgmt:journey/termination`, `bss:journey/privacy-request-handling`) the question may hold personal data. Which subdomain holds it, and what may go to the outside service, is not recorded. In `bss:journey/framework-or-law-change-realignment` no personal data is needed.
8. "Enable, don't gate" and the constraints a team must accept as they are have no catalog entry; whether one policy should state them for every Business Support service is for the steward.
9. Whether an explanation is kept, where, and for how long (the retention schedule sets no period for it).
