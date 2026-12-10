---
id: mgmt:domain-model/review/open-register-2/round-2/tech-knowledge-engineering
status: draft
owner: Technical Team
---

# Round 2: tech-knowledge-engineering

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| tech2-001 | Can live with | candidate (Option B) | Same as my round 1 answer: the criteria are a domain-agent reading aid, not a product of the domain-modelling method, so the `requires` edge overstates the dependency. |
| tech2-002 | Can live with | candidate (Option A) | Same as my round 1 answer: two codes keep "not written" and "written, not approved" apart, which is what each raising capability can actually tell. |
| tech2-021 | Can live with | candidate (Option A) | The fault warnings sit on the Delivery side's operations for the published checks; my validation tooling (`publish-consistency-checks`, `publish-coverage-tooling`, `publish-freshness-tooling`) is unchanged and no second register is created. |
| tech2-022 | Can live with | candidate | My round 1 answer: KE 3 is carried by the three existing publish operations (each outputs to `pt:subdomain/catalog-stewardship-change-control`), and KE 6 by the new `record-shared-non-adoption` command, never counted as an adoption (contract guarantee 6). |
| tech2-041 | Can live with | candidate | Where a catalog exists, the check uses Ontology quality & validation tooling (`ontology-consistency-checking`, `ontology-coverage-measurement`), as at stage 4 of `tech:journey/migration-method-development`; a Technical Team trial is lab work, not production, so this fits "owns practices and tooling, runs nothing in production". Which role runs it stays a role question (R, parked). |
| tech2-047 | Can live with | candidate (Option B) | Same as my round 1 answer: the route to Standards goes through `standards-proposal-drafting` (Architecture & Standards); a direct `relates_to` would bypass it. |
| tech2-064 | Can live with | candidate (Option A) | My round 1 answer: no recorded journey needs a branch with its own stages or a loop; option D is revisited only when a domain agent records one. |
| mgmt2-053 | Stand aside | n/a | Approving the template, error scheme and graph types is Standards' decision (Management Team consensus with the CTO's agreement, FINAL-SET mgmt-098). I note, without objecting, that the candidate keeps the `props` conventions (mode, abstract journeys and deviations, branches) as Technical Team proposals, which matches mgmt2-098. |
| mgmt2-098 | Can live with | candidate (Option A) | Matches my round 1 answer, with `omits` named: the branch names stay a Technical Team proposal in `ontologies/_schemas/README.md` (Branches), adopted for this repository by CONFIRMATIONS; no guide 9 rule now. |
| tech2-048 | Can live with | candidate (A) | Same as `pt-management`'s and my round 1 answer; `pt-management`'s side governs where the Product Team's capabilities are concerned. |
| tech2-049 | Can live with | candidate | Practitioner research methods recruits nobody and handles no withdrawal; "pilot incomplete" is a finding against the pilot's success criteria, not a result about the method. What happens to records already made is left to `bss-data-management-security` (Business Support's privacy policy), and incentive rules stay open (P). |
| tech2-052 | Can live with | A or B; merged wording preferred | Both close the Data steward's scope on FINAL-SET bss-078 and set no storage format. Merged wording I can live with: the data catalog exposes A's fields (asset id, label, meaning, location, owning subdomain, classification, personal-data marking, status), the registry exposes B's (identifier, label, meaning, owning side, data asset reference, status); the comparison uses the fields both share (identifier, label, meaning, owner, status); precondition 3 of `registry-and-data-catalog-alignment` reads "both sides expose those fields"; `bss.undecided.data-catalog-format` is no longer cited. |
| tech2-059 | Can live with | candidate (Option A) | Same as my round 1 answer: one note on one stage does not justify a new schema field; the `description` and the matching `gap` (FINAL-SET mgmt-062) carry it. |
| tech2-063 | Can live with | candidate (Option A) | Same as my round 1 answer: work that starts another journey with its own trigger and outcome is a `hands_to`, not a branch (consistent with tech2-064: a branch has no stages of its own). The discrimination case is for its owning agents. |
| tech2-066 | Can live with | candidate (Option A) | Matches my round 1 answer and the deviation rule; the added FINAL-SET or CONFIRMATIONS id and "names each by journey and key" make the trace checkable. |
| pt2-006 | Can live with | candidate | Matches my round 1 answer, including replacing the two stale edges in the Technical graph so both graphs and the Technical contract's Related capabilities table agree (FINAL-SET pt-007). |
| pt2-055 | Can live with | candidate (Option A) | Same as my round 1 answer: `props.note` and `props.basis` (FINAL-SET pt-076) on the `triggers` edge carry "an offer, not an obligation"; no schema change is needed for one edge. |

## Cross-team conflicts

None. Watch point only: mgmt2-053 and mgmt2-098 must stay consistent (the `props` conventions, including the branch names, are excluded from the graph-types approval and remain Technical Team proposals); as worded in round 2 they are.
