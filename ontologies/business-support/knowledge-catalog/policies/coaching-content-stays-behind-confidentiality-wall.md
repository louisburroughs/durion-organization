---
id: bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
status: accepted
steward: bss:role/self-management-coach
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [bss:domain/coaching-mediation, bss:subdomain/team-individual-coaching, bss:capability/team-coaching, bss:capability/consensus-facilitation]
rule_kind: application-policy
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 11)]
---

# Coaching content stays behind the confidentiality wall

What is said in a Coaching & Advice engagement stays behind a confidentiality wall. Engagement and case notes stay inside the subdomain that holds them.

Coaching & Advice passes on only two things (steward survey, Coaching & Advice 2 and 11):

- **On escalation only, to the Management Team only:** which steps took place (Consensus facilitation & escalation support). Never the content of coaching, and never whether the people settled.
- **Anonymised patterns**, under the one rule in Business Support's security and privacy policies on what may be shown or shared from a team's work, and under the Management Team's aggregate-only policy (`mgmt:catalog/policy/people-risk-reported-in-aggregate-only`).

Nothing else about an engagement crosses: not what was said, not that a person asked for or was given coaching, and not how an engagement ended. The people coached may tell their own team themselves. A removal or any other step that is not an escalation passes nothing.

## Where the rule is recorded

- Context map, design principle 3: "Coaching content stays behind a confidentiality wall. Only anonymised patterns, agreed outcomes, and on escalation the list of steps already taken, cross it. Teams keep their own TMLU records." (`ontologies/business-support/domain-models/context-map.md`)
- Context map, section 2, inside each domain, Coaching & Advice: "Partnership, behind a confidentiality wall | Engagement and case notes stay inside each subdomain; only anonymised patterns are shared".
- Context map, section 2, between domains, "Coaching & Advice → Product Teams and Management Team", pattern "ACL: confidentiality wall": "Business Support supports the process only. Teams keep their own TMLU records, and on escalation the Management Team learns which steps have been taken, never what was said."
- Domain map, Decisions from review, "What is shared on escalation?": "The Management Team talks with Business Support on escalation to learn which earlier steps have been taken. Only that process history is shared, not the content of coaching." (`ontologies/business-support/domain-models/domain-map.md`)
- Steward survey, Coaching & Advice 2 (decided 7 December 2026): "On escalation only, Consensus facilitation & escalation support tells the Management Team which steps took place, never the content of coaching or whether the people settled; the people coached may tell their team themselves, and a removal that is not escalated passes nothing." This replaces "agreed outcomes" in the context map's design principle 3: no outcome crosses.
- Steward survey, Coaching & Advice 11 (decided 7 December 2026): what may be shared as an anonymised pattern is governed by one rule in Business Support's security and privacy policies for every team, and anonymised pattern sharing is also bound by the Management Team's aggregate-only policy.

## Why it is a policy, not an invariant

It is Durion's choice about what Coaching & Advice shares, recorded in a domain map and a context map that are themselves `status: draft`. A recorded decision could change it. It is classified `application-policy`. It states no law: whether any law protects, or requires disclosure of, what is said in coaching is not in the RAG (open question 2).

## Related rules

- [`tmlu-facilitation-holds-no-tmlu-record.md`](tmlu-facilitation-holds-no-tmlu-record.md): the same wall, for TMLU facilitation.
- [`people-risk-reported-in-aggregate-only.md`](../../../management/knowledge-catalog/policies/people-risk-reported-in-aggregate-only.md) (Management Team): binds anonymised pattern sharing (steward survey, Coaching & Advice 11).
- The one rule in Business Support's security and privacy policies on what may be shown or shared from a team's work (customer, personal and confidential material withheld or redacted): decided (steward survey, Coaching & Advice 11), not yet written as a catalog entry.

## Open questions

1. The wall is drawn towards Product Teams and the Management Team. Whether it reads the same towards the Technical Team is not stated. Inside the Business Support Team, team coaching, TMLU facilitation and facilitation of its own disagreements are given by a Coaching & Advice member who is not party to the matter, who steps outside the debate and carries no messages between sides (K-01) (steward survey, Coaching & Advice 6; domain map, Decisions from review, 7 December 2026); the wall holds for them as for any team.
2. Whether any law limits the wall, for example a duty to report or to disclose in a dispute (US: federal law and the states where people work, which are not listed; Canada: federal and provincial). No source is in the RAG.
3. What AI may be given of what is said in coaching. The graph's candidate modes have AI helping to prepare sessions and materials; no source says what it may read.
