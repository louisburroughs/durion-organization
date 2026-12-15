---
id: bss:catalog/capability/outside-counsel-engagement
status: accepted
steward: bss:role/regulatory-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/outside-counsel-engagement]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/domain-map.md, bss:catalog/policy/legal-advice-from-third-party-expert-service, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 17)", "ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 17)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 1)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 2)", "ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 5)"]
---

# Outside counsel engagement

Obtains specialist advice from external law firms and translates it into Durion's own terms, apart from counsel for disputes and litigation, which is instructed from the Management Team's Disputes & claims.

The capability is a proposal in the graph (`basis: proposal`). The context map names the external party it deals with: "External law firms | Regulatory & compliance advisory | specialist advice | Two-way".

## Where it sits

Regulatory & compliance advisory, in the Legal domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.) The graph relates it to Contract support ("use of the same law firms for specialist drafting") and to the Management Team's Disputes & claims ("instruction of outside counsel on disputes and litigation").

## Roles

- Accountable: Regulatory advisor (`bss:role/regulatory-advisor`).
- Contributing: Contract counsel (`bss:role/contract-counsel`), "Specialist drafting from the same law firms"; IP recorder (`bss:role/ip-recorder`), "Specialist IP advice and filings".
- In `bss:journey/capacity-shortfall-response`, stage 4, the journey map names the Business Support work coordinator beside this capability; the role is the journey's, not a role of this capability in the graph. The Regulatory advisor starts the engagement and the work coordinator only coordinates (decided 7 December 2026, Service Management 2).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-assisted**, **in-house**. "Not legal advice itself: a Durion role selects, briefs and instructs the provider and translates its advice, with AI help." The advice itself is the external law firm's; what is in-house is the engagement and the translation.

## Starts when

- In `bss:journey/capacity-shortfall-response`, stage 4, "Reallocation or outside help": demand for a service has outrun Business Support's capacity and the team's choice of remedy (stage 3) is outside help for the Legal domain's work. Outside counsel may then take more of the work, but a Business Support role still instructs it and approves its work; cover for that role is the team's own capacity planning (decided 7 December 2026, Legal 17).
- In `bss:journey/outside-counsel-engagement`: "A question or draft needs expertise Legal does not hold (excluding disputes and litigation)".

## Ends when

The one who needs it has the external law firm's specialist advice in Durion's own terms (`bss:journey/outside-counsel-engagement`, outcome: "The team has the specialist advice in Durion's own terms and the firm is paid"). Paying the firm is not part of this capability: it sits in the Management Team's Payables (same journey, stage 4). In the capacity journey the outcome is the journey's: "Capacity matches demand again, through reallocation, outside help or hiring".

## Exceptions

Settled by a recorded source:

- **Counsel for disputes and litigation is not instructed here.** The Management Team owns disputes and litigation, "instructing outside counsel" included, in Disputes & claims; Business Support's Legal domain advises and supports the case (Business Support domain map, Decisions from review, "Does the Legal domain run disputes and litigation?"; Management domain map, Decisions from review, "Who owns disputes and litigation ...?").
- **Counsel for a financing is not instructed here** (open point 5, decided 9 December 2026). Financing counsel is instructed by one named subdomain of Finance & Investor Relations, chosen by the matter (New investor relations for a raise from new investors, Capital planning for a credit facility or other planned capital with no investor audience, Existing investor relations for matters with existing shareholders) and recorded for each engagement, always through Corporate purchasing. Legal advises that subdomain on financing documents on request and does not instruct the counsel; if the financing becomes a dispute it is handed to Disputes & claims, and if it becomes a regulator inquiry Compliance leads it and Legal advises on request.
- **The firm's own terms are translated at the edge** and never become Business Support's model (context map, section 3).
- **A person holding the role instructs the firm.** Selecting, briefing, instructing and translating are a Durion role's work, with AI help (graph, mode reason; candidate).
- **Outside counsel never stands in for the Business Support roles** (Legal 17). In a capacity shortfall it may take more of the work; instruction and approval stay with a Business Support role, and cover for that role is the team's own capacity planning.
- **One counsel relationship** (People Enablement 17). Outside counsel gives the legal answer to every request; a Business Support role instructs it and approves only the fit to Durion's terms. The one relationship is Business Support's advisory one; disputes and inquiries keep their own route (Risk & Compliance 14), and a matter that becomes a claim passes to Disputes & claims (`mgmt-risk-compliance`'s reading, Q-105, second confirmation cycle).
- **In a capacity shortfall the remedy is the team's choice**, made by consensus before this capability is used (`bss:journey/capacity-shortfall-response`, stage 3, "Choice of remedy": Consensus decision-making, Team capacity planning).
- **Buying from outside is allowed within limits**, and the limits are the Management Team's (domain map, Scope decisions, "Buying services from outside"; Decisions from review, "Who sets the limits ...?"). The limits have no values.
- **Business Support buys, in or out of a capacity shortfall** (Service Management 1; Q-105, second confirmation cycle, 10 December 2026): outside counsel for its own legal work (advice, drafting and IP work) is bought from its own team budget (Team budget & profit-share allocation), against the published outside-buying limit, through a purchase stage (sourcing advice on request, contract, signature routing) before the engagement. Procurement Advisory gives sourcing options advice, quote comparison and vendor selection guidance on request; it buys nothing and confirms no spend. *Which role buys* (The Board, R-02, bss3-070, third open register, 10 December 2026): the Regulatory advisor decides that outside counsel is needed and buys it.
- **No separate limit for Business Support** (The Board, P-05, bss3-053, third open register; draft). The Management Team's outside-buying limit applies (P-31: one purchase up to 10% of the team's approved yearly budget, with a dollar cap the Management Team sets at the first operating budget); above it, the above-limit route applies, where the CEO decides and the Corporate secretary records the exception (R-31).
- **A firm that does not deliver in a shortfall** returns the matter to the choice of remedy, stage 3 of the capacity journey (Service Management 2).

Not settled; each is an open question:

- How a fee above the outside-buying limit is carried through the above-limit route (P-05 sends it there; no operation or row is designed here).
- The firm cannot deliver, or delivers late, outside a capacity shortfall.
- The brief would carry something that identifies a person.
- The firm's advice and the third-party expert service's advice differ.

## Rules it depends on

- [Legal advice comes from a third-party expert service](../policies/legal-advice-from-third-party-expert-service.md) (Business Support Team, draft). Whether an external law firm is that service is the policy's own open question 1; this entry does not answer it.
- The decision that disputes and litigation, with the instruction of counsel for them, sit with the Management Team (domain maps, Decisions from review). A recorded decision; no catalog entry in Business Support states it as a rule (open question 5).

No external constraint is linked: the RAG holds no source on engaging lawyers.

## Used by

- Business Support: `bss:journey/capacity-shortfall-response` (stage 4), `bss:journey/outside-counsel-engagement` (1, 2 and 3), `bss:journey/contract-template-upkeep` (2), `bss:journey/compliant-path-design` (3), `bss:journey/legal-obligation-tracking` (2), `bss:journey/ip-registration` (2)

## Specification

[`../specifications/outside-counsel-engagement.feature`](../specifications/outside-counsel-engagement.feature)

## Contract

[`../contracts/outside-counsel-engagement.md`](../contracts/outside-counsel-engagement.md) (draft). No cross-domain contract was written: the link to external law firms is an external-party row, and no context-map row carries the need for outside help from Team Management to the Legal domain (open question 3).

## Evidence

The RAG holds no source on the engagement of lawyers, on who may give legal advice, or on the confidentiality of advice passed on by a role that is not a lawyer (US states, which are not listed, then Canada). This entry states no law.

## Open questions

1. *Closed by Legal 17:* outside counsel may take more of the work but never stands in for the Business Support roles that instruct it and approve its work; cover for those roles is the team's own capacity planning (`bss:capability/team-capacity-planning`).
2. *Closed by Service Management 1 and Q-105 (second confirmation cycle, 10 December 2026):* Business Support buys outside counsel for its own legal work from its own team budget, against the published outside-buying limit, in or out of a capacity shortfall; signature routing decides who signs the engagement (Legal 1). `bss.undecided.outside-counsel-buying-and-budget` is retired. *Which role buys: answered by The Board (R-02, bss3-070, third open register, 10 December 2026):* the Regulatory advisor decides the need and buys. No separate Business Support buying limit (P-05).
3. No context-map row links a Team Management subdomain to the Legal domain; the context map says four of the five Team Management subdomains have no recorded links. How the chosen remedy reaches this capability is not recorded.
4. *Partly closed by People Enablement 17:* there is one counsel relationship, which gives the legal answer to every request. Whether that makes the external law firm and the third-party expert service one party, and this capability the one that puts the service in place, is for the policy's open question 1; the single relationship needs agreement from `mgmt-risk-compliance`, whose Disputes & claims instructs dispute counsel.
5. No catalog entry in Business Support states the disputes-and-litigation decision as a rule; a rule on who instructs dispute counsel would be the Management Team's to write.
6. How a firm is selected, and whether Procurement Advisory's vendor selection guidance applies (`bss:journey/outside-counsel-engagement`, stage 2, uses it).
7. A brief may identify a person (for example in an employment or a customer question). Which subdomain holds that fact and what may go to the firm is not recorded.
8. Whether the firm's advice and its translation are kept, where and for how long.
9. What happens when the firm cannot deliver, and whether any time limit applies.
10. Who may ask: the journeys that use this capability are all Business Support's; whether a Product Team may ask for outside counsel directly, or buys it itself within its limits, is not stated.
