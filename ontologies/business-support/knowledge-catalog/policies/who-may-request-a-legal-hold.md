---
id: bss:catalog/policy/who-may-request-a-legal-hold
status: accepted
steward: bss:role/records-manager
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [bss:subdomain/records-management-retention, bss:capability/legal-hold-handling]
rule_kind: application-policy
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 13)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-097)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-048)"]
---

# Who may request a legal hold

A legal hold is requested directly from Records management & retention by Business Support's Legal domain, by the Management Team's Disputes & claims, or by the Management Team's Compliance. Tax & statutory filings requests a hold through Compliance.

Two things follow from the recorded sources:

1. **Three direct requesters.** Legal, Disputes & claims and Compliance may each request a hold directly; none needs another's agreement to ask.
2. **Tax goes through Compliance.** A need for a hold that arises in Tax & statutory filings reaches Records management & retention as a request from Compliance.

This entry states who may ask. It does not state what a request must hold or what the law requires to be preserved (see Open questions).

## Where the rule is recorded

- Business Support domain map, Decisions from review: "Who may request a legal hold?" "Business Support's **Legal** domain, **Disputes & claims** and **Compliance** may each request one directly from Records management & retention. **Tax & statutory filings** goes through Compliance." (`ontologies/business-support/domain-models/domain-map.md`).
- The same row in the Management domain map, Decisions from review (`ontologies/management/domain-models/domain-map.md`).
- Business Support domain map, Records management & retention: "Legal, Disputes & claims and Compliance may each request a hold."
- Business Support context map: Regulatory & compliance advisory to Records management & retention, "Legal hold requests", "Legal may request a hold directly"; Management Team, Records management & retention, "Legal hold requests" and "Legal hold requests, also on behalf of Tax & statutory filings", Into Business Support.
- Management context map: Tax & statutory filings to Compliance, "The need for a legal hold", "Tax requests a legal hold through Compliance"; Business Support Team rows for Disputes & claims and Compliance, "Legal hold requests".

## Why it is a policy, not an invariant

It is a recorded decision about which subdomains may make a request. A later decision could add or remove a requester. It is classified `application-policy`.

## Related rules

- [The retention schedule and legal holds reach everything Durion holds](retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team): how far a hold reaches and where it is carried out.

## Open questions

1. **Closed** (Data Management & Security 13, decided 7 December 2026; carried through by open register bss-097 and bss-048 on 9 December 2026): only the requester that placed a hold may ask for it to be lifted. The Legal domain asks, through Legal hold requests, only for the lifting of its own holds; Disputes & claims and Compliance ask through their own Management capabilities, which go straight to Legal hold handling with no Business Support edge. The one existing edge Legal hold requests `triggers` Legal hold handling covers placing and lifting.
2. The decision names the Legal domain; the context-map row names Regulatory & compliance advisory. Whether Contract support or Intellectual property support may also ask directly is not recorded.
3. What a hold request must hold (the matter, the kinds of record, the people or teams concerned) is not recorded.
4. What happens to a need for a hold that arises anywhere else (a Product Team, the Technical Team, another Management subdomain) is not recorded.
