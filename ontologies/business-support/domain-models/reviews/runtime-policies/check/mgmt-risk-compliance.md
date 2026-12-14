---
agent: mgmt-risk-compliance
date: 2026-12-14
---

# Runtime policies: check by Risk & Compliance

## Answers

**Does 72-hour incident notice (4f) fit Durion's breach duties?** Not known yet. US: every state has a breach-notification law, but deadlines differ by state ([FTC guide](https://www.ftc.gov/business-guidance/resources/data-breach-response-guide-business); US federal guidance). The states involved are parked (E-02, E-03), so whether 72 hours leaves Durion enough time depends on them. Canada (PIPEDA, federal): report to the Privacy Commissioner and tell people "as soon as feasible" once a breach poses a real risk of significant harm. There is no fixed number of hours ([OPC](https://www.priv.gc.ca/en/privacy-topics/business-privacy/breaches-and-safeguards/privacy-breaches-at-your-business/gd_pb_201810/)). So 72 hours does not conflict with Canada. In the US it stays open, state by state.

**Should exceptions go to Enterprise risk (A2 c)?** No. Enterprise risk applies the risk appetite Governance sets. It does not approve exceptions (`ontologies/management/domain-models/context-map.md` line 164). It should, however, receive each granted exception as security risk, on the existing link (same file, line 373; Business Support side, line 358).

**Does any obligation set a minimum period for decision logs?** No register entry in the repository sets one. One related duty applies in Canada: PIPEDA requires records of every breach of security safeguards to be kept for two years (OPC, above). That bears on C3, not on C1. US state minimums are unknown until the states are listed.

## Agreement with recommendations

- **A1 (a): agree.** It is outside my domain, and I have no objection.
- **A2 (a): agree**, provided every exception granted is reported to Enterprise risk on line 373. I object to (c): it would turn Enterprise risk into an approval gate.
- **B1 (a), B2 (a): agree.** Both are outside my domain, and I have no objection.
- **B3 (a): agree.** Zero retention keeps provider copies out of legal holds that Compliance or Disputes & claims request.
- **C1 (a): agree.** The draft's rule that the longer period wins covers any state minimum found later.
- **C2 (a): agree.**
- **C3 (a): agree.** The incident record's period should be at least 24 months wherever Canadian personal information is involved (PIPEDA).

## Cross-team conflicts

1. **Who decides exceptions.** Standards decides a team's exception to an approved standard (`ontologies/management/domain-models/domain-map.md` lines 68 and 165). A2 (a) gives Security policy & risk the exceptions to these policies. There is no conflict while they stay security policies. If any rule is adopted as a standard under rule 26, two places would decide exceptions. This would change a capability's owner (exception decision). Raise it with the steward if that happens; otherwise park it in the Management domain map's open questions.
2. **4f and the obligations register.** Compliance publishes legal obligations once for every domain, but no breach-notification obligations are recorded. 4f cannot be checked against them. This changes no journey, owner or outcome. Park it with E-02 and E-03.

## Proposals

- *Proposal.* Security policy & risk sends each exception it grants (scope, expiry, residual risk) to Enterprise risk on the line 373 link. Enterprise risk checks it against the risk appetite and reports, without approving. Builds on context-map lines 164 and 373. To adopt: needs agreement from `bss-data-management-security`.
- *Proposal.* Compliance records breach-notification deadlines in the obligations register once the states are listed, and 4f is set against them. Builds on the Compliance subdomain's scope. To adopt: needs E-02 and E-03 settled first.
- Candidate for the allow-list: none. `laws-lois.justice.gc.ca` is on the list but could not be reached from this session.
