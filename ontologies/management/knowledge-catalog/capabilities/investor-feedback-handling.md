---
id: mgmt:catalog/capability/investor-feedback-handling
status: accepted
steward: mgmt:role/investor-relations-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/investor-feedback-handling]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Existing investor relations; Strategy; Governance, the disclosure policy)
  - ontologies/management/domain-models/context-map.md (section 1, Existing investor relations to Strategy; Governance to Existing investor relations; section 2, the disclosure gate; section 3, Existing investors & shareholders)
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/corporate-strategy-cycle; mgmt:journey/investor-reporting-cycle)
  - ontologies/management/knowledge-catalog/glossary.md (Disclosure policy; Disclosure gate; Investor record)
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
---

# Investor feedback handling

Gathers investor and shareholder feedback and passes it on to inform strategy.

## Where it sits

Existing investor relations subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Taking the feedback into the strategy is a capability of Strategy (`mgmt:capability/investor-feedback-intake`, Strategy & Governance); setting the themes and goals is Strategy's too. Reports and votes are capabilities of their own in this subdomain.

## Roles

- Accountable: Investor relations officer (`mgmt:role/investor-relations-officer`).
- Contributing: Chief executive officer (receipt of investor feedback for strategy).
- In `mgmt:journey/corporate-strategy-cycle`, stage 2 also names the Governance rules steward, beside the intake in Strategy.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: investors give frank feedback to a person they know; AI summarises it and passes the themes on.

## Starts when

- Investors or shareholders give feedback (Management context map, section 3: "Existing investors & shareholders: reports, votes, feedback", two-way).
- In `mgmt:journey/corporate-strategy-cycle`, stage 2 ("Intake of investor expectations and feedback"): the strategy is due for renewal, or a material change in the investors calls it into question, and Strategy needs what investors have said. The journey names this capability as where it comes from.
- In `mgmt:journey/investor-reporting-cycle`, stage 6 ("Collection of investor feedback and hand-over to Strategy"): a report has been delivered.

## Ends when

The feedback gathered has reached Strategy (context map: "Investor feedback"; "Investor expectations inform strategy"; outcome of `mgmt:journey/investor-reporting-cycle`: "their feedback has reached Strategy").

## Exceptions

Settled by a map or a catalog entry:

- Gathering feedback is an exchange with an external party, so what is said to investors in it stays within the disclosure policy: "Disclosure policy: controls what may be said to investors"; only information approved under the disclosure policy leaves the company (context map, sections 1 and 2).
- Passing feedback on decides nothing about the strategy: the feedback informs it, and the themes and goals are set in Strategy (domain map, Strategy; context map).
- The investors' board nominations are not feedback: they go to Governance on a row of their own (context map, Existing investor relations to Governance).

Not settled; each is an open question:

- Whether feedback is passed on attributed to the investor who gave it, or as themes only (Open questions 1).
- Feedback that is not about strategy: a complaint, a point about one product, a request for information (Open questions 2).
- Whether and how an investor is told what became of the feedback (Open questions 3).
- No disclosure policy is in force (the disclosure policy entry records that its content is not recorded).

## Rules it depends on

- [The disclosure gate for what leaves the company](../policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft): bears on what is said to investors while feedback is gathered.
- "Reporting to investors and shareholders under the disclosure policy: use of capital, portfolio progress, financial statements, votes and feedback" (domain map, Existing investor relations). No catalog entry of its own: the disclosure policy sits in Governance (`mgmt:capability/disclosure-policy`).
- "Corporate strategy ... informed by investors" (domain map, Strategy). No catalog entry.
- No policy was written with this entry: the rules it rests on belong to Governance and Strategy.

## Used by

- `mgmt:journey/corporate-strategy-cycle`, stage 2, "Intake of investor expectations and feedback".
- `mgmt:journey/investor-reporting-cycle`, stage 6, "Collection of investor feedback and hand-over to Strategy".

## Specification

[`../specifications/investor-feedback-handling.feature`](../specifications/investor-feedback-handling.feature)

## Contract

[`../contracts/investor-feedback-handling.md`](../contracts/investor-feedback-handling.md) (draft). Cross-domain: [`existing-investor-relations-to-strategy-investor-feedback`](../contracts/existing-investor-relations-to-strategy-investor-feedback.md) (draft).

## Personal data

Yes, flagged. An investor or shareholder may be a person, and feedback as given can be traced to who gave it. The feedback as gathered is held in Existing investor relations, with the investor record. Whether what passes to Strategy names anyone is open (Open questions 1).

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a legal rule. See the run notes, evidence needed.

## Open questions

1. Whether feedback reaches Strategy attributed to an investor or as themes only. The mode's reason says the AI "passes the themes on" and that investors are frank with "a person they know"; nothing says what the investor is told about who will see it.
2. Where feedback goes that is not about strategy: a complaint about the company or a person, a point about one product (no row carries feedback to Product portfolio management), or a request for information (reporting).
3. Whether an investor hears what became of the feedback, and through which capability (a reply is something said to investors, so the disclosure policy bears on it).
4. How this capability and Strategy's investor feedback intake divide the work. Both are named in the same stage of both journeys; intake's description adds investor "expectations" and "without letting them bypass the disclosure policy". No source says whether Strategy may hear investors directly: the context map has investors connected to Existing investor relations only.
5. How feedback is gathered: on which occasions, how often, and from which investors (every investor, or by class under their agreements).
6. Whether material non-public information may be exchanged while feedback is gathered, and what law binds it (Delaware for the entity, US federal securities law, the states involved; then Canada). No source is in the RAG.
7. The limits the AI works within when it summarises: no rule says what a summary may leave out.
