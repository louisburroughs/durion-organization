---
id: bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record
status: accepted
steward: bss:role/tmlu-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [bss:subdomain/tmlu-facilitation, bss:capability/tmlu-commitment-negotiation-support]
rule_kind: application-policy
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, mgmt:rag/organizational-operating-model, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 2)]
---

# TMLU facilitation supports the process and holds no TMLU record

Business Support supports a team through its Team Member Letter of Understanding (TMLU) work: identifying needs, negotiating commitments and the quarterly reviews. It supports the process only. The team keeps its own TMLU records; Business Support does not hold them.

Three things follow from the recorded sources:

1. **The record is the team's.** A TMLU, and the commitments in it, are kept in the team's own TMLU records. TMLU facilitation holds no TMLU record.
2. **Process only.** Business Support supports the process of the negotiation or the review. *Proposed:* in a contract this shows as "the commitments are those the member and the team agree"; no source states it in that sentence.
3. **Behind the confidentiality wall.** What is said stays behind the Coaching & Advice confidentiality wall. Only anonymised patterns, and on escalation to the Management Team the list of steps already taken, cross it (steward survey, Coaching & Advice 2). No outcome crosses; the people may tell their team themselves.

## Where the rule is recorded

- Domain map, Coaching & Advice, TMLU facilitation: "Supporting teams through identifying needs, negotiating commitments and the quarterly reviews of the Team Member Letter of Understanding. Teams keep their own TMLU records; Business Support does not hold them." (`ontologies/business-support/domain-models/domain-map.md`)
- Domain map, Decisions from review, "Who keeps TMLU records?": "Each team keeps its own. The Management Team holds the original copy for cases that lead to termination."
- Context map, design principle 3: "Coaching content stays behind a confidentiality wall. Only anonymised patterns, agreed outcomes, and on escalation the list of steps already taken, cross it. Teams keep their own TMLU records." (`ontologies/business-support/domain-models/context-map.md`) Steward survey, Coaching & Advice 2, replaces "agreed outcomes" in design principle 3: no outcome crosses.
- Context map, section 2, between domains, "Coaching & Advice → Product Teams and Management Team", pattern "ACL: confidentiality wall": "Business Support supports the process only. Teams keep their own TMLU records, and on escalation the Management Team learns which steps have been taken, never what was said."
- Context map, section 2, inside each domain, Coaching & Advice: "Engagement and case notes stay inside each subdomain; only anonymised patterns are shared".
- Operating model (evidence, a working draft), "Accountability through the TMLU": "Each team keeps its own TMLU records; the Management Team holds the originals for cases that lead to termination."

## Why it is a policy, not an invariant

It is a choice about how Durion divides TMLU work between a team and Business Support, recorded in a domain map that is itself `status: draft`. A recorded decision could change it. It is classified `application-policy`.

## Related rules

- The team keeps its own TMLU records: [`../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md`](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md)
- The TMLU procedures sit in Governance (Management Team; Management domain map, Decisions from review, "Who owns the TMLU procedures?"). No catalog entry exists for them yet.

## Open questions

1. The context map says engagement and case notes stay inside each subdomain, and the domain map says Business Support holds no TMLU record. What an engagement note of a facilitated negotiation may hold, so that it is not a TMLU record in another form, is not stated.
2. Whether the wall and this rule read the same for the Technical, Management and Business Support Teams' own TMLU work: the context-map rows name Product Teams and the Management Team only.
3. Which law applies to a TMLU, or to notes of its negotiation, as an employment record (US federal and the states involved, which are not listed; Canada by province) is not in the RAG.
