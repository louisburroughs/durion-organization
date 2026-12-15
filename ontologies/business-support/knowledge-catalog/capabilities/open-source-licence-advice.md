---
id: bss:catalog/capability/open-source-licence-advice
status: accepted
steward: bss:role/ip-recorder
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/open-source-licence-advice]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/product-team/domain-models/journey-map.md, ontologies/product-team/domain-models/domain-map.md, ontologies/technical/domain-models/journey-map.md, ontologies/technical/domain-models/domain-map.md, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 6)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 6)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-084)"]
---

# Open-source licence advice

Advises teams on the licence terms of third-party and open-source components they want to use.

## Where it sits

Intellectual property support, in the Legal domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.) The capability is a graph proposal (`basis: proposal`): the domain map describes the subdomain as "Recording IP and preparing assignments and registrations for Management Team approval" and does not name licence advice. See Open questions 1.

## Roles

- Accountable: IP recorder (`bss:role/ip-recorder`). Its description ("recording Durion's intellectual property and its origin, and preparing IP assignments and registrations for Management Team approval") does not mention licence advice. See Open questions 1.
- Contributing: Contract counsel (`bss:role/contract-counsel`), "Reading of the licence terms as contract terms".
- Roles that ask, in `pt:journey/product-purchase-to-payment`, stage 2: Sourcing analyst (`tech:role/sourcing-analyst`, Technical Team) and Product engineer (`pt:role/product-engineer`, Product Team).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-autonomous** (also AI-led and human-approved), **third-party**. "Licence advice is legal advice from the outside service; routine clearances flow through within set limits, unusual ones need a role holder's approval." The provider follows the decision that legal advice is given by a third-party expert service ([policy](../policies/legal-advice-from-third-party-expert-service.md)).

No source records the "set limits", what makes a clearance routine or unusual, or what the review of a routine clearance covers. See Open questions 2.

## Starts when

A team asks for advice on the licence terms of a third-party or open-source component it wants to use.

- `pt:journey/product-purchase-to-payment`, stage 2, "Build-or-buy position for technical components": the good or outside service the product needs is, or contains, a technical component, and the Sourcing analyst or the Product engineer asks.
- `bss:journey/open-source-licence-clearance`: "A team or the Technical Team wants to use or ship a third-party or open-source component".

Asking is the team's choice. No source obliges a team to ask before it uses or buys a component. See Open questions 3.

## Ends when

The team that asked has been told what the licence terms of the component allow and require for the use it stated, in advice given by the third-party expert service. In `bss:journey/open-source-licence-clearance` the matching outcome is "The component has licence advice on record and the team's decision is evidenced"; the record is kept by another capability ([Licence clearance recording](licence-clearance-recording.md)).

## Exceptions

Settled by a recorded source:

- **The advice is an optional input before shipping, never a gate** (third open register, pt3-047 `licence-advice-before-shipping`, 10 December 2026). A Product Team may ship a component with no licence advice; its shipped-component inventory then marks "no licence advice on record", and the licence stays a legal obligation either way. The guarantee sits in the Product Team's file.
- **The advice is not an approval and not a refusal.** The Business Support Team enables rather than gates (context map, design principles; `CLAUDE.md`, context-map design rules). Whether to build or buy a technical component sits in the Technical Team's Component sourcing (build or buy) (`tech:capability/build-or-buy-evaluation`); whether to buy for the product sits with the Product Team (`pt:capability/product-purchasing`).
- **The judgement is the outside service's.** Business Support does not give the legal judgement itself ([policy](../policies/legal-advice-from-third-party-expert-service.md)). Where the service has given no advice, none is given in its place.
- **This capability keeps no record of what a product ships.** Each Product Team records the third-party and open-source components its product ships, using tooling from the Technical Team; the Technical Team keeps a register of what it has recommended and who adopted it (Product Team, Technical and Management domain maps, Decisions from review).
- **Technical fit is assessed elsewhere.** `tech:capability/vendor-and-licence-assessment` assesses vendors, open-source components and their licences "for technical fit" and "refers legal doubts on" (Technical graph). This capability gives the legal reading only.
- **A jurisdiction that is not known is left open, not chosen** (repository jurisdiction convention in `CLAUDE.md`). The US states where Durion's people and customers are located are not listed.

Not settled; each is an open question:

- The outside service cannot deliver, or delivers late.
- A clearance that is not routine: who decides that, and what the role holder's approval then covers.
- The review of a routine clearance finds the advice wrong after the team has acted on it.
- The team disagrees with the advice, or uses the component against it.
- The licence terms of a component change after advice was given (`tech:journey/recommended-component-watch`, stage 2, uses this capability; how the earlier askers are told is not recorded).
- Licence advice on material that is not software (`pt:journey/rag-source-lifecycle`, stage 2, records the gap).

## Rules it depends on

- [Legal advice comes from a third-party expert service](../policies/legal-advice-from-third-party-expert-service.md) (Business Support Team, draft). Its `graph_nodes` do not yet list this capability.
- "Enable, don't gate" and the list of constraints a team must accept as they are (context map, design principles; `CLAUDE.md`, context-map design rules). Recorded, but no catalog entry states them as a rule (same point as `bss:catalog/capability/legal-constraint-explanation`, open question 8).
- Who records the components a product ships (Product Team domain map, Decisions from review: "The Product Team, using tooling from the Technical Team"). No catalog entry states it as a rule in the Business Support catalog.

No rule on licences themselves is stated here: the RAG holds no source on copyright, licence or contract law for any jurisdiction. See Evidence.

## Used by

- `pt:journey/product-purchase-to-payment`, stage 2, "Build-or-buy position for technical components"
- `bss:journey/open-source-licence-clearance`, stage 2, "Licence assessment"
- `pt:journey/rag-source-lifecycle`, stage 2, "Licence clearance"
- `tech:journey/build-or-buy-decision`, stage 2, "Assessment of vendors, open-source options and licences"
- `tech:journey/agent-framework-recommendation`, stage 2, "Vendor and licence assessment"
- `tech:journey/generator-language-validation`, stage 4, "Licence check of the contributed generator"
- `tech:journey/recommended-component-watch`, stage 2, "Advice on changed licence terms"
- `tech:journey/component-inventory-and-dependency-watch`, stage 3, "Watching for vulnerabilities, licence changes and end of support"

## Specification

[`../specifications/open-source-licence-advice.feature`](../specifications/open-source-licence-advice.feature)

## Contract

[`../contracts/open-source-licence-advice.md`](../contracts/open-source-licence-advice.md) (draft)

## Evidence

The RAG of no team holds a source on software licences, copyright or the law on accepting licence terms (US federal, any US state, Canada). This entry states no law. Nothing in the RAG covers the law on giving or passing on legal advice either (same gap as the policy's open question 2).

## Open questions

1. Does licence advice sit in Intellectual property support? The domain map's description of the subdomain and the IP recorder's description name only recording, assignments and registrations; the capability is a graph proposal. The Technical graph relates `tech:capability/vendor-and-licence-assessment` to Contract support ("support for the contracts"), not to Intellectual property support, while `tech:capability/recommended-component-watch` and `tech:capability/licence-clearance-record-keeping` name Intellectual property support.
2. What are the "set limits" within which a routine clearance flows through, who sets them, what makes a clearance unusual, and what does the IP recorder's review (afterwards) or approval (beforehand) cover? Until this is decided, no scenario says whether advice reaches a team before or after a Business Support role has seen it. The policy says a Business Support role "instructs them and approves or works with the result"; the other Legal advice capabilities written so far are AI-led and human-approved.
3. *Closed by Legal 6 (7 December 2026):* licence advice is always given on request and feeds the capability that asked; it is never a precondition of using, shipping or buying a component. The licence obligation binds whether or not advice was asked. *Confirmed for purchasing by pt-084 (9 December 2026):* licence advice is an optional input to purchasing, recorded on receipt, never a precondition.
4. No context-map row carries a request for licence advice, or the advice, between Intellectual property support and the Product Team's Product engineering or the Technical Team's Component sourcing (build or buy) or Reusable frameworks & components. The graph relates the capability to all three. Between domains only agreed messages cross.
5. Is the third-party expert service the "External law firms" party of the context map (row "specialist advice", two-way, with Intellectual property support)? Same point as the policy's open question 1.
6. In `pt:journey/product-purchase-to-payment`, stage 2 holds this capability beside `tech:capability/build-or-buy-evaluation` and `tech:capability/vendor-and-licence-assessment` with no order stated. `bss:journey/open-source-licence-clearance` puts Build-or-buy evaluation before the advice (stage 1, as the request); `tech:journey/build-or-buy-decision` puts it after (stage 3).
7. What happens when the outside service cannot deliver, and whether a time limit applies to advice, is not recorded.
8. Whether accepting the licence terms of a component is a signature within the delegated signature limits (which are not yet defined), and where that acceptance is recorded, is not stated anywhere.
9. Two capabilities record a licence clearance (`bss:capability/licence-clearance-recording` and `tech:capability/licence-clearance-record-keeping`). The steward survey decided (Procurement Advisory 6, 7 December 2026) that they are two records with different purposes, Legal's licence clearance record and the Technical Team's component licence record, each authoritative for its own and linked by component. How this capability's advice reaches either is not designed here.
10. Whether a question can hold personal data (a component's licensor or author may be one person) and what may then go to the outside service is not recorded (`bss.undecided.personal-data-to-legal-expert-service`).
11. Whether the same capability covers licence advice on material that is not software (standards, books, regulatory texts): gap in `pt:journey/rag-source-lifecycle`, stage 2.
12. Which jurisdictions advice must cover is open: the US states involved are not listed, and Canada is a possible next market.
