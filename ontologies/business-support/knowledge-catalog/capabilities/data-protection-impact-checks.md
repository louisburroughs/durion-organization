---
id: bss:catalog/capability/data-protection-impact-checks
status: accepted
steward: bss:role/privacy-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/data-protection-impact-checks]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, bss:catalog/policy/privacy-requirements-published-once-for-every-team, bss:catalog/policy/procurement-advice-is-advisory, bss:catalog/capability/privacy-requirements-publication, "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 12)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 18)", "ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 10)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-061)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-014)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-038)"]
---

# Data protection impact checks

Checks a planned product feature, process or vendor for privacy impact and helps the team design a compliant path.

This entry is written for the journey *Finding and engaging a recruiting partner for a team* (`bss:journey/recruiting-partner-engagement`, stage 3). What the capability does in the other journeys that use it is covered only as far as the graph's description and the journey map reach.

## Where it sits

Privacy & data protection, in the Data Management & Security domain of the Business Support Team: "Privacy requirements, data protection impact checks and breach notification" (Business Support domain map). (A subdomain says where the responsibility lives; it does not act.)

Inside the domain it draws on the data inventory from Data governance & stewardship (context map, section 1, "data inventory", "Privacy starts from knowing what data exists"; one shared model). Towards Product Teams the only row for this subdomain's requirements is "privacy requirements", "Out to the team"; no row carries a request for a check or its result to or from a Product Team, Recruiting partner sourcing or Vendor management advice (open question 1).

## Roles

- Accountable: Privacy officer (`bss:role/privacy-officer`). This is the role the journey names at stage 3.
- Contributing: Data steward (`bss:role/data-steward`), "data inventory and catalog facts behind each check".
- Contributing: Security risk architect (`bss:role/security-risk-architect`), "security risk view of the planned feature, process or vendor".
- Beside it at stage 3: the Vendor security liaison (`bss:role/vendor-security-liaison`), accountable for the vendor security side of the same stage. The Recruiting partner liaison (`bss:role/recruiting-partner-liaison`) carries the search and the engagement in the stages around it.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-led and human-approved**, with an AI-assisted secondary mode; **in-house**. "AI can run the check and draft a compliant path; a role approves each result and joins the design for hard cases."

## Starts when

- "A team plans a feature, process, agent use or vendor that collects or uses personal data in a new way" (`bss:journey/data-protection-impact-check`, trigger). When a check is required rather than optional is not decided (gap in that journey, stage 1; open question 2).
- In `bss:journey/recruiting-partner-engagement`, stage 3 ("Vendor security and privacy check of candidate-data handling"): suitable recruiting partners have been found (stage 2) and how a partner would handle candidates' personal data is to be checked before the team chooses (stage 4).

## Ends when

- The Privacy officer has approved the result of the check: the privacy impact found, measured against the published privacy requirements, and, where the plan does not meet them, a compliant path for the team (`bss:journey/data-protection-impact-check`, outcome: "The privacy impact is known and the team has a compliant design it can build").
- In the recruiting-partner journey: the team that asked has the approved result for the partners considered before it chooses one. The team chooses.

## Exceptions

Settled by a recorded source:

- **No result of a check is passed on until a role has approved it** (graph, mode reason; candidate).
- **A check sets no privacy requirement.** The requirements are published once, in Privacy & data protection, by another capability ([policy](../policies/privacy-requirements-published-once-for-every-team.md); [Privacy requirements publication](privacy-requirements-publication.md)). A check measures a plan against what is published.
- **A blocked path is answered with a way through, not only a refusal**: the capability "helps the team design a compliant path" (graph description; domain map, Purpose, "If a path is blocked, help find a viable path forward. Do not simply say no").
- **A check of a recruiting partner chooses no partner and approves no purchase.** The team chooses and buys ([policy](../policies/procurement-advice-is-advisory.md); domain map, People Enablement, "Finding and helping to engage outside recruiting partners").
- **For a vendor, the privacy check comes before the team's choice, and its results reach contract drafting as recommended terms the team adopts** (decided 7 December 2026, Business Support decisions from the steward survey, Data Management & Security 12; needs agreement from `bss-procurement-advisory`, `bss-legal` and `bss-people-enablement`).
- **For a recruiting partner who handles personal data, the privacy impact check is a condition of engaging the partner** (decided 7 December 2026, Business Support steward survey, People Enablement 10, as amended in review), with the vendor security check, which sits in Security policy & risk ([Vendor security requirements](vendor-security-requirements.md)). A partner who fails is not engaged unless the owning team accepts the risk in writing, for a limited time and within appetite, where the policy allows it, or an exception is recorded in Security policy & risk; nobody accepts a risk above appetite; otherwise another partner is sought. A changed requirement starts a re-check.
- **A privacy referral runs alongside the work and does not stop it** (Data Management & Security 18). When a team's research or assessment gathers personal data, the team records consent and keeps the data in its own restricted store under the retention schedule, with sensitivity following the data classification; the referral to Privacy & data protection does not hold the work up.
- **Where each team's restricted store sits and who sends the referral** (open register bss-061, decided 9 December 2026). Technical Team: assessments in Onboarding & capability assessment, development plans in Mentoring & skill growth, readiness findings in Advancement & transfer pathways, with one referral row from Onboarding & capability assessment. Management Team: Human Resources, the HR/payroll system under Payroll & benefits, with Employment & separation recording employment facts. Product Team: Knowledge acquisition & practitioner research. Condition for all: every restricted store has a named holder under the retention schedule.
- **A personal-data flag on test or sandbox data** may be set false only after Privacy & data protection has reviewed that data set and recorded it as synthetic or fully de-identified, repeated when the source changes; without a recorded review the flag stays true (open register pt-014, decided 9 December 2026). Masked data stays flagged true unless the recorded review says it is de-identified; what de-identification legally requires is not recorded (evidence needed, `bss-legal`; US federal and state law differ and the states involved are not listed), so until it is recorded only synthetic data may be set false. The research repository's flag stays true.
- **The key-person flag of the Product Team's team risk report** (`pt:capability/team-risk-reporting`) is reviewed here for personal data before any product is chosen; the input stays aggregates only (open register pt-038, decided 9 December 2026).

Not settled; each is an open question:

- When a check of a plan (not a vendor) is required rather than optional (open question 2).
- What follows when a plan or a partner cannot be brought onto a compliant path (open question 3).
- Which jurisdictions' privacy requirements a check applies (open question 4).

## Rules it depends on

- [Privacy requirements are published once, for every team, with help to meet them](../policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): what a check measures against, and the help that goes with it.
- [Procurement advice is advisory: the team buys](../policies/procurement-advice-is-advisory.md) (Business Support Team, draft): the result of a check on a vendor chooses nobody.
- Context-map coupling "Data Management & Security → Product Teams: Conformist. Security and privacy policies are non-negotiable. Business Support explains them and helps teams meet them" (Business Support context map, section 2), stated as points 4 and 5 of the privacy requirements policy.
- No rule in any catalog says when a check must be made. None was written: no domain map, decision or operating-model text states one.

## Used by

- `bss:journey/recruiting-partner-engagement`, stage 3, "Vendor security and privacy check of candidate-data handling"
- `bss:journey/data-protection-impact-check`, stages 1, 3 and 4
- `bss:journey/vendor-security-assessment`, stage 3
- `bss:journey/vendor-security-check`, stage 3
- `bss:journey/vendor-selection-advice`, stage 4
- `bss:journey/recruiting-partner-sourcing-advice`, stage 3
- `bss:journey/policy-non-conformance`, stage 2
- `bss:journey/records-production`, stage 5
- `bss:journey/compliant-path-design`, stage 4
- `bss:journey/method-application-help`, stage 4
- `bss:journey/anonymised-pattern-sharing`, stage 4, "Check for re-identification risk before a pattern leaves Business Support" (fifth open register, bss5-034 C, 11 December 2026): this capability holds the check; it receives only the pattern as the coach has already stripped it, never a note, a theme or anything said, and the coach's own judgement stays first. Only a pattern that passed the check reaches a kaizen or gemba walk (bss5-035).
- `mgmt:journey/hiring-procedure-maintenance` and other teams' journeys, per their journey maps (not read for this entry).

## Specification

[`../specifications/data-protection-impact-checks.feature`](../specifications/data-protection-impact-checks.feature)

## Contract

[`../contracts/data-protection-impact-checks.md`](../contracts/data-protection-impact-checks.md) (draft). No cross-domain contract was written: no context-map row carries a check out of the domain.

## Evidence

The Management and Business Support RAG hold research notes on selection and applicant records at US federal and Canadian federal level; none covers a duty to assess privacy impact, or what a recruiting partner handling candidates' personal data must meet. This entry states no law. Which US federal or state law, or Canadian federal or provincial law, obliges Durion to make such a check, and when, is listed as evidence needed; the US states involved are not listed.

## Open questions

1. For a recruiting partner, decided (open register bss-041): Privacy & data protection sends the privacy check on the row "People Enablement 10", to Procurement before signature; its result is `bss:event/data-protection-impact-checks/privacy-check-result-approved` (bss4-054). Still no context-map row carries a request for a check or its result between Privacy & data protection and a Product Team or Vendor management advice.
2. **When a check is required rather than optional** (gap in `bss:journey/data-protection-impact-check`, stage 1). Decided for a vendor (Data Management & Security 12): the check comes before the choice. Decided for research and assessment data (Data Management & Security 18): a referral runs alongside and stops nothing. Still open for a planned feature or process. The journey lists the check at stage 3 for every recruiting partner without a condition. The repository's rule is that Business Support enables rather than gates, and that privacy policies are accepted as they are; nothing records which holds for a check.
3. **What follows when no compliant path is found** for a planned feature or process. For a recruiting partner it is decided (People Enablement 10; see Exceptions).
4. **Which jurisdictions' requirements a check applies** is not decided (Privacy requirements publication, open questions); the accepted privacy requirements hold no jurisdiction-specific rule.
5. **Who describes a recruiting partner's handling of candidate data**: the partner, the Recruiting partner liaison or the team. The external party "Recruiting partners & agencies" is linked to Recruiting partner sourcing and Candidate screening support, not to Privacy & data protection.
6. **How the check and the vendor security guidance at the same stage relate**: whether one request covers both, and which role gives the team the combined answer. Needs agreement from `bss-procurement-advisory`.
7. **Whether the personal data inventory is updated after a check of a vendor** (`bss:journey/data-protection-impact-check`, stage 5, does so for a plan; the recruiting-partner journey has no such stage).
8. **Whether the description of a plan or a partner holds personal data.** This entry assumes it names kinds of personal data only; to be reviewed.
