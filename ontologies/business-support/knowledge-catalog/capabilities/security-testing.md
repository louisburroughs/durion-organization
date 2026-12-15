---
id: bss:catalog/capability/security-testing
status: accepted
steward: bss:role/security-risk-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/security-testing]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/journey-map.md, ontologies/management/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, bss:catalog/capability/security-risk-assessment, bss:catalog/policy/procurement-advice-is-advisory, mgmt:catalog/policy/corporate-buying-sits-in-procurement, mgmt:catalog/capability/certification-and-external-audits, mgmt:catalog/capability/control-testing]
---

# Security testing

Arranges penetration tests and other independent security tests of Durion's systems and products and turns the findings into rated risks for the owning team to treat.

This entry is written for the journey *Gaining and keeping a certification* (`mgmt:journey/certification-and-external-audit`, stage 3, "Readiness assessment against the certification standard"). What the capability does in the other journeys that use it is covered only as far as the graph's description and the journey maps reach.

## Where it sits

Security policy & risk, in the Data Management & Security domain of the Business Support Team: "Security policies, standards and security risk assessment" (Business Support domain map). (A subdomain says where the responsibility lives; it does not act.) The graph places the capability there (`part_of`, basis "proposal") and relates it to Product engineering (Product Team, "the product tested; fixing of the findings"), to Security operations & incident response ("tracking of the findings alongside known vulnerabilities") and to the Management Team's Workplace technology & support ("the corporation's own systems tested").

Findings pass to Security operations & incident response inside the Data Management & Security domain, which shares one model (Business Support context map, section 2, "Data asset, classification, control, identity"). No context-map row carries findings, a test request or a readiness result between Security policy & risk and a Product Team, the Technical Team or any Management Team subdomain (Compliance, Standards, Workplace technology & support): see open question 1. No external-party row exists for outside security testers (gap in `bss:journey/security-testing-cycle`, stage 2).

## Roles

- Accountable: Security risk architect (`bss:role/security-risk-architect`).
- Contributing: Security incident responder (`bss:role/security-incident-responder`), "tracking of the findings alongside known vulnerabilities".
- Beside it at stage 3 of the certification journey: the Compliance officer (`mgmt:role/compliance-officer`, control testing) and the Workplace technology administrator (`mgmt:role/workplace-technology-administrator`).
- In `bss:journey/security-testing-cycle`: the Team purchasing coordinator (Product Team) at scoping and arrangement (stage 1); the Product engineer (Product Team) and the Workplace technology administrator (Management Team) fix findings (stage 4).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-led and human-approved**, **third-party**. "Independent testing needs an outside tester; a Durion role approves scope and the rated findings passed to the owning team." The outside tester does the test; Durion's part is scoping, the hand-over, rating and approval. The tester's terms are translated at the edge, as for every external party (Business Support context map, section 3).

## Starts when

- "A test falls due, or a product release, new system or risk assessment calls for one" (`bss:journey/security-testing-cycle`, trigger).
- In the certification journey, stage 3: Durion has decided to seek a certification or a surveillance or renewal audit is due (journey trigger), the certification body has been engaged (stage 2), and readiness against the certification standard is to be assessed. What the certification standard asks of security testing is not recorded (open question 3).

## Ends when

- The Security risk architect has approved the rated findings, and they have gone to the owning team to treat and to Security operations & incident response to track (graph description; `bss:journey/security-testing-cycle`, stages 3 to 5).
- In the certification journey: the rated findings are available for the readiness assessment before the external audit (stage 4). How they reach Standards or Compliance is open (open question 1).

## Exceptions

Settled by a recorded source:

- **Nothing is handed to an outside tester until a Durion role has approved the scope, and no rated finding is passed on until that role has approved it** (graph, mode reason; candidate).
- **Testing fixes nothing.** Fixing a finding sits with the owning team: the Product Team's product engineering, or the Management Team's Workplace technology & support for the corporation's own systems (`bss:journey/security-testing-cycle`, stage 4; graph `relates_to` edges).
- **Testing buys nothing.** A Product Team places its own orders ([policy](../policies/procurement-advice-is-advisory.md)); buying for the corporation sits in Procurement ([Management policy](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md)). Who buys a test is not decided (open question 2).
- **The tester's terms do not become Business Support's model**: every external interface goes through an anti-corruption layer (Business Support context map, section 3).
- A finding that is not fixed is accepted only by the owning team, within the risk appetite and where the policy allows, in writing and time-limited, recorded in Security policy & risk; nobody accepts above appetite (Data Management & Security 11).

Not settled; each is an open question:

- Who buys the test (gap in `bss:journey/security-testing-cycle`, stage 1).
- The rating scale (gap in `bss:journey/security-risk-assessment-cycle`, stage 3).

## Rules it depends on

- [Procurement advice is advisory: the team buys](../policies/procurement-advice-is-advisory.md) (Business Support Team, draft): testing chooses and buys no tester for a Product Team.
- [Buying for the corporation sits in Procurement](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md) (Management Team, draft): a test of the corporation's own systems would be bought there, if the Management Team buys it (open question 2).
- Context-map rule "External parties always connect through an anti-corruption layer" (`CLAUDE.md`; Business Support context map, section 3). Not a catalog rule.
- No rule in any catalog says how often a system or product is tested, what a test covers, how a finding is rated, or what a team must do with a rated finding. None was written: no domain map, decision or operating-model text states one.

## Used by

- `mgmt:journey/certification-and-external-audit`, stage 3, "Readiness assessment against the certification standard"
- `bss:journey/security-testing-cycle`, stages 1, 2 and 3
- `bss:journey/security-risk-assessment-cycle`, stage 2 (gathering of inputs)
- Other journeys that use it are listed in the journey maps; only these were read for this entry.

## Specification

[`../specifications/security-testing.feature`](../specifications/security-testing.feature)

## Contract

[`../contracts/security-testing.md`](../contracts/security-testing.md) (draft). No cross-domain contract was written: no context-map row carries findings or a readiness result out of Security policy & risk, and none connects outside security testers.

## Evidence

Nothing in the Business Support or Management RAG covers security testing or what a certification standard requires of it, in any jurisdiction. This entry states no law, standard or contractual duty.

## Open questions

1. **No context-map row carries a test request, the rated findings or a readiness result** between Security policy & risk and a Product Team, the Technical Team, or the Management Team's Compliance, Standards or Workplace technology & support. In the certification journey, the result reaches the readiness assessment and the external audit by no agreed message.
2. **Who buys a test**: the product's team, Business Support's own budget, or the Management Team for corporate systems and for certification readiness (gap in `bss:journey/security-testing-cycle`, stage 1). Who signs the engagement is tied to the delegated limits (P-31: relative to the team's yearly budget; the dollar cap is set by the Management Team, K-18).
3. **What a certification standard requires of security testing**, and whether the readiness scope is set by Standards, Compliance or Security policy & risk. No certification standard is in the RAG; which certifications Durion seeks is not recorded (`mgmt:catalog/capability/certification-and-external-audits`, open questions 1 and 7).
4. **No external-party row for outside security testers** (gap in `bss:journey/security-testing-cycle`, stage 2). The only security external party, "Security vendors & incident responders", connects to Security operations & incident response for monitoring and incident response.
5. **The rating scale is not defined** (shared with Security risk assessment, open question 4), so findings cannot be rated today.
6. **What follows when an owning team neither fixes nor accepts a finding.**
7. **How security testing and the Management Team's control testing divide readiness work** at stage 3: no source orders them or says whether one feeds the other.
8. **Whether findings may contain personal data** (for example data a tester reached during a test). Assumed not; to be reviewed in Privacy & data protection.
9. **What the outside tester may be given** (access to systems, data, credentials) and under which terms: access follows the access policy, which is not written (`bss:catalog/policy/access-follows-access-policy`, open question 1).
