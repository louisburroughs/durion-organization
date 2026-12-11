---
id: tech:catalog/capability/product-team-innovation-intake
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/product-team-innovation-intake]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/technical/domain-models/domain-map.md (Experimentation & Innovation; Technology research & experiments; the rules "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decision "Production operations")
  - ontologies/technical/domain-models/context-map.md (design principles 1 to 3; subdomain links "promising results" and "sandboxes for experiments"; domain coupling "Product Teams to Experimentation & Innovation, ACL in Experimentation & Innovation"; Product Teams, "Technology research & experiments, innovations discovered locally, Into the Technical Team")
  - ontologies/technical/domain-models/journey-map.md (Investigating an innovation a Product Team discovered; Setting the research agenda)
  - ontologies/technical/domain-models/role-map.md
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
  - ontologies/product-team/domain-models/domain-map.md (Product Evolution, Local innovation)
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "Local innovation, innovations discovered locally, Out to the Technical Team")
  - ontologies/product-team/domain-models/journey-map.md (Retiring a product, stages 6 to 9; Sharing a local innovation with the Technical Team)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 14)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-079)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-075)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-044)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-054)
---

# Product Team innovation intake

Receiving innovations that Product Teams discover locally and investigating them through experiments, and sending the origin team the outcome of generalization and validation with the credit back to Local innovation (open register, tech-079 and pt-075). It also sends the origin team an experiment's findings and carries the Innovation generalizer's meaning query to it (open register 2, tech2-044, Board choice C). It receives, investigates and reports back; it approves nothing in a Product Team, offers nothing to other teams for reuse and runs nothing in production.

## Where it sits

Subdomain **Technology research & experiments**, in the Technical Team's **Experimentation & Innovation** domain. The subdomain says where the responsibility sits; it does not act.

One row carries what arrives, shown in both teams' context maps:

- Technical context map, Product Teams: "Technology research & experiments | innovations discovered locally | Into the Technical Team".
- Product Team context map, Technical Team: "Local innovation | innovations discovered locally | Out to the Technical Team".

The coupling is recorded as "Product Teams to Experimentation & Innovation: ACL in Experimentation & Innovation. Innovations arrive in a team's own terms and are generalized before anyone else reuses them" (Technical context map, section 2). The reply to the origin team is carried by a row from Technical generalization & validation to Local innovation, drawn by the decision of open register tech-079 and pt-075; this capability is the one sender (Open questions 2). The row names three messages: the outcome and the credit, the experiment's findings, and the meaning query (open register 2, tech2-044 and pt2-054; the wording of the row is the cartographer's).

Inside the team, promising results pass from this subdomain to Generalization & validation (subdomain link "promising results"), and the sandboxes for experiments come from Tools-development sandboxes (subdomain link "sandboxes for experiments").

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Technology researcher (`tech:role/technology-researcher`).
- **Contributing:** Innovation generalizer (`tech:role/innovation-generalizer`): "Early view of how far a local innovation could be generalized".
- **On the Product Team's side:** Innovation liaison (`pt:role/innovation-liaison`), accountable for Innovation sharing (`pt:capability/innovation-sharing`).
- **In `pt:journey/product-retirement`,** stage 8, and in `pt:journey/local-innovation-sharing`, stage 5, the Product Team journey map names the Innovation liaison and the Innovation generalizer, and not the Technology researcher who is accountable for this capability (Open questions 9).

## How it is done

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Understanding a Product Team's innovation depends on conversation and trust with that team; AI helps record and investigate it."

## Starts when

- A Product Team shares an innovation it discovered and trialled locally (`tech:journey/innovation-intake-and-experiment`, trigger; a candidate journey).
- In `pt:journey/product-retirement`, stage 8, "Harvest of reusable knowledge and innovations": the team retiring its product hands over what is worth reusing, through Innovation sharing, after the product is switched off in stage 7 (a candidate journey).

A local trial is not needed before an innovation is received (steward survey decision, Experimentation & Innovation 14): the Technical journey's trigger "discovered and trialled" describes the usual case, not a condition, and a retiring team's harvest is received whether or not it was trialled.

## Ends when

*Proposed* boundary, drawn from the candidate journeys and not from a decision: the innovation is recorded as received, with its origin team and in that team's own terms, and is available as a candidate topic for the research agenda (`tech:journey/research-agenda-cycle`, stage 1; `tech:journey/innovation-intake-and-experiment`, stages 2 and 3).

The graph description also gives this capability "investigating them through experiments". In the candidate journey the experiment itself is run in Practical experimentation (stage 5) and its findings recorded there (stage 6), ending with the innovation "either put forward for generalization or closed with what was learned". At stage 6 this capability sends the experiment's findings to the origin team on the existing row to Local innovation (open register 2, tech2-044). Where intake ends and Practical experimentation begins is not recorded (Open questions 1).

Two further hand-overs end with this capability, both on the same row to Local innovation: the outcome of generalization and validation and the credit, at stage 5 of `tech:journey/innovation-generalization-and-validation` (open register tech-079, pt-075; open register 2, pt2-054); and the Innovation generalizer's query to the origin team about the meaning of its innovation, sent before a draft is approved, whose answer comes back as advice (open register 2, tech2-044).

## Exceptions

Settled by a domain map, a context map or a catalog rule:

- **Intake is not a gate.** Product Teams are customers; an interface to them is a service or a published constraint, never a routine approval gate (context-map design rules). The Technical Team demonstrates and does not police (Technical domain map, purpose). Receiving an innovation asks no approval of the Product Team and changes nothing about the team's use of its innovation in its own product.
- **Nothing is run in production.** The Technical Team runs nothing in production; it runs only its own tools-development sandboxes (Technical domain map, purpose and scope decision "Production operations"; [Tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md), draft).
- **Nothing is reused as received.** An innovation arrives in its origin team's terms and is generalized before anyone else reuses it (Technical context map, design principle 3 and section 2). Intake offers nothing to other teams; generalizing sits in Generalization & validation and packaging in Packaging & dissemination.
- **The origin team's answer to a meaning query is advice.** The Innovation generalizer's approval of a draft does not wait for it, and "The origin team's advice does not bind it to adopt the generalized result (FINAL-SET pt-076: an offer, not an obligation)" (open register 2, tech2-044, condition of `pt-product-evolution`). Who answers for the origin team is a role question (`pt:role/innovation-liaison` is a candidate only).
- **Intake assigns no intellectual property.** Assigning Durion's intellectual property is reserved to the Management Team ([policy](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md), draft).
- **A local trial is optional and is the Product Team's.** A trial of a local innovation is optional; when one is run, it runs in the Product Team's own sandbox, using customer data only as Business Support's privacy rules allow, and the shared write-up carries its result when there is one (steward survey decision, Experimentation & Innovation 14, read with P-66: decision 14 covers only the Technical Team's experiments; the Product Team's own trial is governed by P-66, K-16; needs agreement from `pt-product-evolution`). Intake receives an untrialled innovation the same way, and runs no local trial itself.

Not settled; each is an open question:

- **A retirement's harvest comes before records are disposed of and the product is switched off, and covers innovations and reusable knowledge (the ontology, lessons); the Technical Team receives it through innovation intake or the Shared semantic model registry** (steward survey decision, Product Evolution 10). Which of the two takes which kind, and what else a harvest may hold, is not decided (Open questions 3).
- The origin team no longer exists when the investigation needs the conversation with it (Open questions 5).
- What is shared holds customer data or personal data, or the records it rests on were disposed of in stage 6 of the retirement (Open questions 6).
- The origin team withdraws what it shared (Open questions 7).
- Something like an innovation arrives from a team that is not a Product Team (Open questions 8).

Settled: **a post-incident finding does not come through intake.** A lesson from an incident goes directly into Incident practice guidance as an input, and Product Team innovation intake leaves the incident-learning journeys (steward survey decision, Delivery Practices & Tooling 3).

## Rules it depends on

- [Tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft). Its point 1 restates the team-wide rule that the Technical Team runs nothing in production. It lists as not settled which data may enter a sandbox, and whether joint experiments with a Product Team run in the Technical Team's sandboxes on the same terms as the team's own work.
- [Assigning intellectual property is reserved to the Management Team](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md) (Management Team, draft).
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): the record of a received innovation is a record the team keeps itself.
- "Product Teams are customers. Interfaces to them are services or published constraints with help to meet them, never routine approval gates" (context-map design rules). Recorded; no catalog entry.
- "Generalize at the boundary" (Technical context map, design principle 3). Recorded; no catalog entry.
- "Demonstrate, don't police" and "Practices and tooling, not execution" (Technical domain map, purpose). Recorded; no catalog entry.

No rule was written for this capability. The operating model gives the lifecycle "discover, share, experiment, generalize, validate, package and disseminate" as *proposed* (Figure 2) and says "Innovation begins anywhere; the Technical Team helps make it reusable"; the Technical context map lists recording the innovation lifecycle as a catalog entry among its next steps "when this map is agreed". It is not agreed, so no lifecycle entry or state model was written (Open questions 10).

## Used by

- `pt:journey/product-retirement`, "Retiring a product", stage 8, Harvest of reusable knowledge and innovations (this run).
- `pt:journey/local-innovation-sharing`, "Sharing a local innovation with the Technical Team", stage 5, Handoff to the Technical Team.
- `tech:journey/innovation-intake-and-experiment`, "Investigating an innovation a Product Team discovered", stage 2, Intake of the innovation, and stage 6, where it sends the experiment's findings to the origin team (open register 2, tech2-044; graph change listed in the run notes).
- `tech:journey/innovation-generalization-and-validation`, stage 5, "Report to the origin team": the reply and credit back (open register, tech-079 and pt-075). This is the Technical side of the outcome of `pt:journey/local-innovation-sharing`: "The innovation is recorded, tried and handed to the Technical Team, which reports the outcome and the credit back through its own journey" (open register 2, pt2-054).
- `tech:journey/research-agenda-cycle`, "Setting the research agenda", stage 1, Collection of candidate topics.
- `tech:journey/ontology-method-development`, stage 1, Identification of the method gap.
- `tech:journey/generator-language-validation`, stage 1, Intake of the generator and its origin.
- `tech:journey/agent-framework-recommendation`, stage 1, Scouting and intake of the candidate.
- `tech:journey/agent-incident-learning`, stage 2, and `tech:journey/incident-practice-learning`, stage 3, until the graph is changed: intake leaves both (steward survey decision, Delivery Practices & Tooling 3; the graph change is listed in the survey knock-on notes). The specification and contract promise nothing for those stages.

Only the first journey is taken through phases 5 to 8 in this run.

## Specification

[`../specifications/product-team-innovation-intake.feature`](../specifications/product-team-innovation-intake.feature)

## Contract

[`../contracts/product-team-innovation-intake.md`](../contracts/product-team-innovation-intake.md) (draft). No cross-domain contract exists for the row "innovations discovered locally". Local innovation (Product Team) owns what is exposed, so that contract is not this capability's to write.

## Personal data

An innovation is recorded with its origin team, not with a member. Whether the member who discovered it is named in what a team shares is not recorded; if so, that is a fact about an identifiable person, held where the work sits, in Technology research & experiments, and never in this repository. What a team shares may also rest on customer data from its product; which data may enter a sandbox is not stated (Open questions 6).

No law is stated here. Which rules bear on moving customer data or personal data from a product into an experiment (US federal law first, then the states involved, which are not listed; Canada differs federally and by province; going beyond the US and Canada would change the answer again) has no source in the RAG.

## Open questions

1. **Where intake ends and Practical experimentation begins.** The graph description gives intake both receiving and "investigating them through experiments"; the candidate journey runs and records the experiment in Practical experimentation. Both sit in one subdomain with the same accountable role. The boundary under "Ends when" is proposed.
2. **Reply to the origin team. Settled** (open register, tech-079 and pt-075, Option A/B, Board choice): this capability is widened to send the origin team the outcome of generalization and validation, and the credit back to Local innovation. It is used at stage 5 "Report to the origin team" of `tech:journey/innovation-generalization-and-validation`, which answers contract open question 2 of `innovation-generalization`. One sender; no new capability `innovation-outcome-reporting`. The row from Technical generalization & validation to Local innovation is drawn (cartographer). **The report of an experiment's findings and the meaning check: settled** (open register 2, tech2-044, Board choice C): this capability, used at stage 6 of `tech:journey/innovation-intake-and-experiment`, also sends the experiment's findings to the origin team on the same row, and carries the Innovation generalizer's meaning query, whose answer is advice the approval does not wait for and which does not bind the origin team to adopt the result. The stage 6 gap keeps only "How long experiment records are kept is not stated" (policy content).
3. **What the harvest of a retiring product holds. Decided in part** (Product Evolution 10): the harvest covers innovations and reusable knowledge (the ontology, lessons) and is received through this intake or the Shared semantic model registry; it comes before records are disposed of and the product is switched off. Which route takes which kind is still open. Earlier text: Stage 8 of `pt:journey/product-retirement` is named "Harvest of reusable knowledge and innovations"; this capability and the row behind it carry innovations only. Whether reusable knowledge that is not an innovation (the product's ontology, a semantic model the team built, lessons) comes through this intake, through the Shared semantic model registry (where the team that built a model governs it) or nowhere is not decided. Needs agreement from `tech-knowledge-engineering` and `pt-product-evolution`.
4. **Trial before sharing. Settled** (Experimentation & Innovation 14, scoped by K-16): a local trial is optional; when run, the Product Team's own rule for trials governs it (P-66: a sandbox, or production behind a switch for consenting customers) and the shared write-up carries the result.
5. **The origin team after retirement.** "What happens to the team and its members after retirement is not decided" (gap, `pt:journey/product-retirement`, stage 9). The mode reason rests intake on "conversation and trust with that team"; with whom the conversation is held once the team no longer exists is not recorded. Needs agreement from `pt-product-evolution` and `mgmt-strategy-governance`.
6. **Data in what is shared, and timing in a retirement.** Which data may enter a sandbox "belong[s] to Business Support's security and privacy policies and [is] not yet stated" (sandbox policy, "Not settled by this rule"). In a retirement, records are kept or disposed of in stage 6 and the product is switched off in stage 7, before the harvest in stage 8; whether the harvest must be received while the product and its records still exist, and what an experiment may then use, is not recorded. Needs agreement from `bss-data-management-security`.
7. **Withdrawal.** Nothing says whether an origin team may withdraw what it shared, or what then happens to a record or an experiment in hand.
8. **Other sources. Post-incident findings settled** (Delivery Practices & Tooling 3): they do not come through intake. The row names Product Teams only. Whether the Business Support Team or the Management Team shares innovations by this route is not decided.
9. **Roles in stage 8.** The Product Team journey map names the Innovation generalizer for the Technical Team's side of the hand-over; the graph makes the Technology researcher accountable and the Innovation generalizer contributing. Role question, parked for the Management domain map's open questions.
10. **Recording as Durion intellectual property.** "When a local innovation needs to be recorded as Durion IP is not decided" (gap, `pt:journey/local-innovation-sharing`, stage 4). Whether intake waits for it, or looks for it at all, is not recorded. Needs agreement from `pt-product-evolution`; the recording sits in Business Support's Intellectual property support.
11. **The innovation lifecycle** (discover, share, experiment, generalize, validate, package, disseminate) is proposed in the operating model and not agreed; no state model exists for an innovation.
12. **How a received innovation is ranked** on the research agenda against scouting results and stated needs is not decided (gap, `tech:journey/innovation-intake-and-experiment`, stage 3). It belongs to Research agenda setting.
13. **What a record of a received innovation holds,** where it is kept and for how long (the retention schedule reaches it; its periods are not stated here).
