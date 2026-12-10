---
id: mgmt:domain-model/review/open-register-2/round-2/pt-customer-experience
status: draft
owner: Product Team (Customer Experience)
---

# Round 2: pt-customer-experience

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| pt2-002 | Can live with | candidate | My own round-1 wording: the agreed design is an input checked under guarantee 1 of `pt:catalog/contract/support-launch-readiness-confirmation` (an unagreed design gives `pt.not-ready.support-service-design-not-agreed`), not a precondition, so `precedes` is right. |
| pt2-023 | Can live with | candidate | `pt-go-to-market` confirmed it does not object (round 1), the row is drawn in `ontologies/product-team/domain-models/context-map.md`, and the basis is Customer Experience 6 (PT `decisions-steward-survey.md`); the undecided code and the "agreement not recorded" statements can go. |
| pt2-001 | Objection | Objection to A's first edge only. I can live with B, or with this merged wording: draw `pt:capability/customer-breach-notice-delivery` `requires` `bss:capability/breach-notification` (props.basis `open-register-2 pt2-001; pt:catalog/contract/customer-breach-notice-delivery, precondition 1`), update the contract's Related capabilities row from `precedes` to `requires`, and also draw A's `pt:capability/customer-breach-notice-delivery` `relates_to` `bss:subdomain/privacy-data-protection` with `props.role: "source of the approved breach notice"`. | The approved notice is precondition 1 of the contract (lines 41-44) and FINAL-SET pt-056 says the capability `requires` the row from Privacy & data protection; the schema's `requires` ("needs the target first", `ontologies/_schemas/README.md`) fits that and `precedes` (order only) understates it, the same distinction I applied the other way in pt2-002. A's second edge follows a pattern already in the Product Team graph (`research-privacy-safeguards`, `analytics-data-preparation`, `customer-data-loss-handling`) and I accept it in place of my "no edge". `requires` in place of `precedes` would change my mind; nothing else in A does. |
| pt2-019 | Can live with | A or B (both Proposals); merged wording acceptable | Per the Close readings, I read this as agreed in direction: both options deliver through the Customer success partner to a recorded notice contact, keep the record in Customer success & accounts, report back to Privacy & data protection, and leave who tells individuals to pt2-020 (E) and `bss-data-management-security`. If the apply merges them, I suggest adding B's failed-delivery handling to A (record "delivered or failed"; retry on the account's other recorded contact; report a failure to Privacy & data protection), but I do not need it to live with A. |

## Cross-team conflicts

None. (Knock-on, not a conflict, repeated from round 1: the Business Support graph's `bss:capability/breach-notification` `precedes` `pt:capability/support-request-handling`, basis "stage 2 before stage 3", is stale now that stage 3 of `bss:journey/personal-data-breach-notification` uses `pt:capability/customer-breach-notice-delivery`; for `bss-data-management-security` to remove or keep. It would change no journey's stages, no capability's owner and no specification's outcome.)
