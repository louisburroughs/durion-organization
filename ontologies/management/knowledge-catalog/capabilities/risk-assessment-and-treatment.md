---
id: mgmt:catalog/capability/risk-assessment-and-treatment
status: accepted
steward: mgmt:role/enterprise-risk-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/risk-assessment-and-treatment]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 3)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 6)
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Enterprise risk)
  - ontologies/management/domain-models/context-map.md (rows into Enterprise risk; Enterprise risk and Compliance; All domains to Risk & Compliance)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (capability from a proposal, roles and mode)
  - mgmt:catalog/contract/capital-planning-to-enterprise-risk-financial-exposure
  - mgmt:catalog/contract/product-portfolio-management-to-enterprise-risk-product-and-delivery-risk
---

# Risk assessment and treatment

Assesses and ranks the risks in the enterprise risk register, agrees with the owning domain or team how each is to be treated, and follows the treatment up until it is done.

The graph marks this capability as a proposal (`basis: proposal`): the domain map names enterprise risk reporting, not assessment and treatment as such.

## Where it sits

Enterprise risk subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The risk itself stays with the domain or team that owns it; the risk appetite the assessment is measured against is set in Governance.

## Roles

- Accountable: Enterprise risk officer (`mgmt:role/enterprise-risk-officer`).
- Contributing: Compliance officer (`mgmt:role/compliance-officer`): control status for the assessment, and the obligations a treatment creates.
- In the journeys that use it: the Portfolio steward, the Treasurer and the Security risk architect (Business Support Team) agree a treatment for the risk their domain owns (`mgmt:journey/risk-treatment`, stage 3); in `mgmt:journey/delegated-limit-setting` the Enterprise risk officer and the Treasurer give risk and capital input at stage 2.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted, with an AI-autonomous secondary mode. Provider: in-house. Reason given in the graph: ranking risks and agreeing treatment with the owning team needs judgement and agreement between people; AI can score and chase follow-up.

## Starts when

A risk is entered in the enterprise risk register or rises above the risk appetite (`mgmt:journey/risk-treatment`, trigger). In `mgmt:journey/delegated-limit-setting` it is used at stage 2, "Risk and capital input", before the limits are drafted.

## Ends when

The risk is treated, transferred, accepted within appetite or closed, and the register shows its current state (`mgmt:journey/risk-treatment`, outcome).

## Exceptions

Settled by a recorded decision:

- No agreement is reached with the owning domain or team on a treatment: it goes to Governance, whose direction returns it to the team (open question 3).
- A residual risk stays above the risk appetite: nobody accepts it for the corporation (open question 2).

Not settled; each is an open question:

- No risk appetite is set to measure against: none has been approved yet (gap, `mgmt:journey/enterprise-risk-reporting-cycle`, stage 4).
- It is not clear which domain or team owns a risk.

## Rules it depends on

It is governed by the obligations policy below and rests on:

- Context map, section 2: each domain reports in its own terms; Risk & Compliance translates, "so other domains never have to adopt" its taxonomy; HR sends aggregates only.
- Context map, section 1: "Enterprise risk and Compliance (both ways): Obligations; control status".
- Context-map design rule: Product Teams are customers; an interface to them is a service or a published constraint, never a routine approval gate (`CLAUDE.md`). A treatment is agreed with a team, not imposed on it.
- [Obligations published once for every domain](../policies/obligations-published-once-for-every-domain.md) (Management Team, draft): an obligation a treatment creates is published there, in Compliance.

## Used by

- `mgmt:journey/delegated-limit-setting`, stage 2, "Risk and capital input".
- `mgmt:journey/risk-treatment`, stages 2, 3 and 6.
- Also, per the journey maps: `mgmt:journey/enterprise-risk-reporting-cycle` (stage 4), `mgmt:journey/customer-data-loss-risk-report` (stage 4), `mgmt:journey/ai-agent-risk-reporting` (stage 5), `mgmt:journey/failing-team-response` (stage 5), `pt:journey/financial-risk-reporting` (stage 4), `bss:journey/security-risk-assessment-cycle` (stage 5), `bss:journey/team-risk-reporting` (stage 3), `tech:journey/technical-risk-reporting` (stage 3), `tech:journey/team-risk-reporting` (stage 3).

## Specification

[`../specifications/risk-assessment-and-treatment.feature`](../specifications/risk-assessment-and-treatment.feature)

## Contract

[`../contracts/risk-assessment-and-treatment.md`](../contracts/risk-assessment-and-treatment.md) (draft)

## Open questions

1. What the "risk input" to delegated limits is (`mgmt:journey/delegated-limit-setting`, stage 2). *Decided in part 7 December 2026 (steward survey Risk & Compliance 6):* a candidate limit or a revenue concentration is entered in the register first and assessed before funding envelopes are set, so nothing is assessed outside the register. Still open: the form of the input, and whether a context-map row beyond "Risk appetite reporting" carries it to Governance. Needs agreement from `mgmt-strategy-governance`. Also decided (steward survey Risk & Compliance 3; second confirmation cycle, Q-031, 10 December 2026): this capability passes the conditions of employment the risk position requires to Talent acquisition itself, from `record-agreed-treatment`, when an agreed treatment is a condition of employment.
2. *Decided 7 December 2026 (Management domain map, Decisions from review; carried through 10 December 2026, The Board's confirmations, point 16):* nobody accepts a residual risk above the appetite; treatment continues with the owner, and if the risk cannot be brought within appetite, Governance drafts a change to the appetite for the board.
3. *Decided 7 December 2026 (steward survey Strategy & Governance other 18; carried through 10 December 2026):* a treatment that is not agreed goes to Governance, which gives direction, except that a treatment meeting a legal obligation binds. For a Product Team, a treatment must not become an approval gate; *Decided 10 December 2026 (second confirmation cycle, Q-030 option A):* Governance's direction returns the matter to the team, which agrees the treatment by consensus; no treatment is imposed, a treatment meeting a legal obligation still binds, and a risk above the appetite is never accepted (if the team still does not treat it, it stays open and goes at once to Governance and the board). The disagreement goes up on the row Enterprise risk to Governance (C-11 item 4).
4. How risks are scored and ranked (the scale and the method).
5. How an agreed treatment reaches the owning domain or team and how its progress comes back: risk insight goes back on the two-way team-report rows (mgmt4-041); no row carries an agreed treatment or its progress.
6. Which domain or team owns a risk that crosses several.
7. Whether "transferred" always means insurance (`mgmt:journey/risk-treatment`, stage 5), and who chooses it.
8. Whether this proposal capability is confirmed, and whether assessment and treatment are one capability or two.
