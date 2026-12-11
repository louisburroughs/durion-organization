---
id: pt:catalog/capability/innovation-sharing
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/innovation-sharing]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - mgmt:rag/organizational-operating-model
  - mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 11)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 14)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-062)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-075)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-076)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-079)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-044)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-054)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-055)
---

# Innovation sharing

Hands locally discovered innovations to the Technical Team to generalize and reuse. Sharing hands an innovation over as the team knows it; it generalizes nothing itself and assigns no intellectual property.

## Where it sits

Local innovation subdomain, Product Evolution domain, Product Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

Candidates from the graph; none is agreed.

- Accountable: Innovation liaison (`pt:role/innovation-liaison`).
- Contributing: none recorded in the graph. The journey stages that use this capability also name the Technical Team's Innovation generalizer and Technology researcher, who work in the Technical Team's intake (`tech:capability/product-team-innovation-intake`), not here.

## How it is done

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can write up an innovation for the Technical Team; a role holder approves what is shared and that it is worth sharing.

## Starts when

An innovation held in Local innovation is to be handed to the Technical Team (domain map, Local innovation: "Innovations discovered in the team, shared with the Technical Team to generalize and reuse"). Two occasions are recorded:

- In the ordinary course, after the innovation has been captured (`pt:journey/local-innovation-sharing`, stage 5, "Handoff to the Technical Team").
- When a product is retired, to harvest reusable knowledge and innovations (`pt:journey/product-retirement`, stage 8, "Harvest of reusable knowledge and innovations"). The harvest comes before records are disposed of and before the product is switched off; it covers the innovations and the reusable knowledge (the product's ontology, lessons) that Innovation capture gathers, and the Technical Team receives it through its innovation intake. The harvested ontology is also offered to the Technical Team's shared semantic model registry (`tech:capability/semantic-model-registration`) by a typed edge, `innovation-sharing` triggers it, at the harvest stage of `pt:journey/product-retirement` with no new stage; the edge is read as an offer, not an obligation (decisions from the steward survey, Product Evolution 10; open register, pt-076). The graph shows this with `props.note` and `props.basis` on the edge; no new field, schema change or stage gap is added (open register 2, pt2-055).

A local trial need not come first: it is optional, and when one was run the shared write-up carries its result (decisions from the steward survey, Technical Team, Experimentation & Innovation 14). Whether the recording of intellectual property must come first is open (open question 3).

## Ends when

The Innovation liaison has approved the write-up and the innovation is with the Technical Team, in Technology research & experiments (Product Team context map, Technical Team: "Local innovation | innovations discovered locally | Out to the Technical Team"; Technical context map, Product Teams: "Technology research & experiments | innovations discovered locally | Into the Technical Team"); or the Innovation liaison has declined the write-up and nothing is handed over. Local innovation's journey ends at this hand-over to the Technical Team's journey *Generalizing and validating an innovation* (`tech:journey/innovation-generalization-and-validation`), which validates and generalizes the innovation and reports the outcome and the credit for the discovery back to Local innovation (Product Evolution 5). One sender: the reply to the origin team and the credit are sent by `tech:capability/product-team-innovation-intake`, used at stage 5 of that journey; no capability `innovation-outcome-reporting` is added. Stages 6 and 7 of `pt:journey/local-innovation-sharing` (generalization and packaging; report of adoption back) are removed, and that journey ends at the hand-over with its outcome reworded (open register, pt-075 and tech-079). The outcome is decided: "The innovation is recorded, tried and handed to the Technical Team, which reports the outcome and the credit back through its own journey" (open register 2, pt2-054). When the Technical Team runs an experiment on the innovation, the same intake also sends the experiment's findings to Local innovation on the row from Generalization & validation; and before approving a generalized draft the Innovation generalizer may ask the origin team, through that intake, what the innovation means. The team's answer is recorded as advice, the approval does not wait for it, and the origin team's advice does not bind it to adopt the generalized result (FINAL-SET pt-076: an offer, not an obligation; open register 2, tech2-044). The outcome, the credit and the adoption report received are recorded in Local innovation by the operation `record-innovation-outcome-and-adoption-report` (open register, pt-062). Innovation adoption reporting in the Technical Team also sends the origin team an adoption report, as an agreed message on the existing "innovations discovered locally" link; it is attached to the innovation's record in Local innovation (Experimentation & Innovation 2).

The Innovation liaison passes the innovation on alone; sharing does not wait for the team's consensus, which is needed only where a result commits the team (Product Evolution 1). When the product's team has lost most of its people, the remaining members speak for it in a harvest; if none remain, the role in Product portfolio management that holds the rebuild does, with the people arranged as cover (Product Evolution 11).

## Exceptions

Settled by the sources:

- The write-up is not approved: nothing is handed over (graph mode and its reason).
- Sharing is asked to assign intellectual property: it does not. Assigning IP is reserved outside the Product Team (`mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`, point 4).
- The innovation is still in the team's own terms: it is handed over as it is. Generalizing happens at the Technical Team's boundary (Technical context map, design rule 3, "Generalize at the boundary").
- No trial of the innovation has been run: it is shared all the same; a trial is optional (Experimentation & Innovation 14).
- The innovation has not been recorded as Durion IP: it is shared inside Durion all the same, and the recording runs alongside. Recording must come before any disclosure outside Durion (open source, a partner, a customer or a publication), which this capability never makes (third open register P-65, pt3-069, 10 December 2026; draft). Evidence in part: under US federal patent law, a public disclosure before a patent filing can bar the patent, which supports recording first; no rule was found that requires recording before sharing inside Durion (`mgmt:rag/research-note-valid-ip-assignments-us-federal`, finding 5, carried and not read again). Needs evidence: that finding checked against the source; US federal trade-secret law; Canadian law on disclosure.

Not settled; each is an open question:

- The write-up would hold customer information or name a person.
- The Technical Team does not take the innovation in (it reports the outcome back, Product Evolution 5, but whether it may decline at intake is not recorded).
- The innovation also points beyond the product's scope and is being referred as a new product idea.

## Rules it depends on

- [`mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md): sharing assigns no intellectual property.
- Product Team domain map, Product Evolution, Local innovation row: innovations are "shared with the Technical Team to generalize and reuse". No catalog policy states it.
- Technical context map, design rule 3: "An innovation from a Product Team arrives in that team's terms. The Technical Team translates it into a general, reusable asset (an anti-corruption layer), so no product's internal model leaks into what other teams reuse." No catalog policy states it.
- Context-map design rules (repository conventions): interfaces between a Product Team and another team are services or published constraints, never routine approval gates. The hand-over asks the Technical Team to approve nothing, and nothing in the team's product waits on it.

## Used by

- `pt:journey/local-innovation-sharing`, stage 5, "Handoff to the Technical Team".
- `pt:journey/product-retirement`, stage 8, "Harvest of reusable knowledge and innovations".
- `tech:journey/innovation-intake-and-experiment`, stage 1, "Sharing of the local innovation".
- `tech:journey/agent-incident-learning`, stage 2.

## Specification

[`../specifications/innovation-sharing.feature`](../specifications/innovation-sharing.feature)

## Contract

[`../contracts/innovation-sharing.md`](../contracts/innovation-sharing.md) (draft). The hand-over to the Technical Team is carried by the cross-domain contract [`../contracts/local-innovation-to-technology-research-experiments-innovations-discovered-locally.md`](../contracts/local-innovation-to-technology-research-experiments-innovations-discovered-locally.md) (draft).

## Open questions

1. Where in the Technical Team the innovation arrives. Both context maps and the Technical Team's intake capability name Technology research & experiments; the Product Team graph's edge from this capability names Generalization & validation ("destination of innovations to generalize"). The contract follows the context maps; the difference is reported, not resolved.
2. *Settled (Experimentation & Innovation 14):* a local trial is optional and the write-up carries its result when there is one. Earlier text: whether a local trial must come before sharing (`pt:capability/local-innovation-trials`: "before sharing or proposing it"; the Technical journey's trigger says "discovered and trialled locally"). No rule makes it a condition.
3. *Settled (third open register P-65, pt3-069, 10 December 2026):* recording as Durion IP is not a prior step for sharing inside Durion; it must come before any outside disclosure. The stage 4 gap of `pt:journey/local-innovation-sharing` ("When a local innovation needs to be recorded as Durion IP is not decided") can be removed (graph change for the steward). The evidence (US federal patent and trade-secret law; Canadian law) is not in the RAG.
4. What a write-up must contain, and whether it may hold customer information or name the member who made the discovery. *Proposed:* it describes the innovation and names no person and no customer; not reviewed by Data Management & Security.
5. *Settled (Product Evolution 1):* the Innovation liaison's approval suffices to pass an innovation on; the team's consensus is not needed for sharing.
6. Whether the Technical Team may decline to take an innovation in. *Partly settled (Product Evolution 5):* the team learns the outcome and gets the credit through the Technical Team's generalization and validation journey; *Settled (open register, pt-075, tech-079):* the capability that reports it is `tech:capability/product-team-innovation-intake`, at stage 5 of that journey; *Settled (open register 2, tech2-044):* the same intake sends the experiment's findings and the meaning query, and the origin team's answer is advice that does not bind it. Which operation here gives that answer, and who answers for the team, are open (contract open question 9).
7. *Settled (Product Evolution 10):* at a retirement, reusable knowledge means the product's ontology and lessons as well as the innovations held; Innovation capture gathers them.
8. *Settled (Product Evolution 10):* the harvest comes before records are disposed of and the product is switched off. The journey's stage order and edges still show it after them (graph change listed in the survey knock-on notes).
9. At a retirement: who holds the Innovation liaison role is a role question, parked. *Partly settled (Product Evolution 11):* the remaining members speak for a team that has lost most of its people; if none remain, the role in Product portfolio management that holds the rebuild does, with the people arranged as cover. Where an innovation's record goes once the product is retired is not decided.
10. Whether an innovation referred as a new product idea is also shared with the Technical Team, and in which order (also open in `pt:catalog/capability/new-product-idea-referral`, open question 6).
