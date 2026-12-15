---
id: tech:review/engineering-principles/check/bss-data-management-security
status: draft
owner: bss:domain/data-management-security
---

# Check by Data Management & Security (Business Support)

**Answer.** Business Support's security and privacy policies bind as they are; these principles are Technical Team proposals. I agree with 12 of the principles as written and with 13 after a wording change, given below. I object to none outright. EP-DOM-05 ("never delete a party") needs the most important change, because as written it would override the retention schedule and a person's right to deletion. Both points the drafter raised are agreed: EP-SEC-10 follows runtime access rule 8, and EP-SEC-13 may be stricter than rule 7. On the classification scale, I recommend that Business Support adopt four classes, as a Proposal (below). This is one domain agent's check, not the Business Support Team's consensus. Nothing here is a decision.

Policies checked (all in `ontologies/business-support/knowledge-catalog/policies/`, all draft): `runtime-access-to-a-published-ontology.md` (the "runtime access policy", rules 1 to 9), `security-policies-published-once-for-every-team.md` (points 6 and 7), `privacy-requirements-published-once-for-every-team.md` (points 9 to 17), `data-sent-to-a-hosted-ai-provider.md`, `ai-agent-log-retention.md`, `retention-schedule-and-legal-holds-reach-everything.md`, and the capability entry `../capabilities/data-classification.md`.

## Verdicts: security principles

| Principle | Verdict | Change, or why it stands |
| --- | --- | --- |
| EP-SEC-01 | Agree | It matches security policy point 7: a customer's own user accounts stay with the Product Team. |
| EP-SEC-02 | Agree | |
| EP-SEC-03 | Agree | |
| EP-SEC-04 | Agree | It applies runtime access rule 5 (tenant scope). |
| EP-SEC-05 | Agree with change | Identity & access management covers only Durion people's access (security policy point 7). **Applies to**: replace "it applies `bss:capability/access-provisioning`" with "for Durion people's access it applies `bss:capability/access-provisioning`; a customer's own user accounts follow the security policy, point 7". |
| EP-SEC-06 | Agree | |
| EP-SEC-07 | Agree with change | Same reason as EP-SEC-05. **Applies to**: replace the last clause with "for Durion people's access it applies `bss:capability/access-revocation`, `bss:capability/access-review` and `bss:capability/access-provisioning`; a customer's own user accounts follow the security policy, point 7". |
| EP-SEC-08 | Agree | |
| EP-SEC-09 | Agree | It is consistent with runtime access rules 8 and 9. |
| EP-SEC-10 | Agree with change | It follows rule 8 correctly (drafter's point 1). Tighten the last sentence of **Product Teams** to: "For work no person starts at the time, record the named accountable person whose grants it uses (rule 8 of the runtime access policy), or the automated process listed as an exception under rule 9, never an anonymous default." |
| EP-SEC-11 | Agree with change | No scheme or levels are published yet (`data-classification.md`, open question 1). Add to **Principle**: "Until the classes are published, treat any field that can hold personal data as personal data, and any field that can hold a secret or a government, bank or health identifier as the most sensitive class." Add to **Applies to**: "the Data steward approves a classification; an AI proposal is not one". |
| EP-SEC-12 | Agree with change | The **Applies to** wording mixes up a capability and a policy point. Replace it with "it applies `bss:capability/data-classification`; point 6 of the security policy and points 13 to 15 of the privacy requirements (no card data; masking)". In **Product Teams**, replace "such as payment card data" with "such as payment card data, of which only a provider's reference token, the last four digits and the card type may be kept, and only where a report needs them (security policy point 6)". |
| EP-SEC-13 | Agree | Drafter's point 2: it may be stricter than rule 7. Rule 7 lets an agent call only the operations its tool design marks as agent-callable. EP-SEC-13 decides that no reveal operation is ever marked that way, so it applies the rule rather than conflicting with it. It also fits the hosted-provider policy (rule 2: personal data goes to a provider only masked) and privacy point 12, where no AI agent reads a TMLU. It holds even for a model run inside the product's own environment, which I support: a revealed value would still enter the agent's context and its logs (AI agent log retention, rule 2). |
| EP-SEC-14 | Agree with change | Name the receiver. In **Product Teams**, replace "report through Business Support's incident process" with "report to Business Support's Security operations & incident response (`bss:capability/security-incident-response`)". Add: "keep what was found under the retention for security-incident logs (AI agent log retention, rule 6: at least 2 years)". |
| EP-SEC-15 | Agree with change | Only Security policy & risk grants an exception to a security policy. A general exception route is settled only for the runtime access policy (security policy, open question 1). Replace the end of the **Product Teams** sentence with: "ask Security policy & risk before relaxing a control a security policy sets; an exception it grants is time-limited and rests on a recorded security risk assessment (runtime access policy, rule 9). For other security policies, whether any exception route exists is still open." |

## Verdicts: principles from other themes

| Principle | Verdict | Change, or why it stands |
| --- | --- | --- |
| EP-UX-12 | Agree with change | Add to **Principle**: "Data kept on a device never includes a revealed value or a value in the most sensitive class (EP-SEC-13), and is unreachable after sign-out." |
| EP-UX-15 | Agree with change | The classes are not published yet. In **Product Teams**, replace "as confidential personal data" with "as personal data, in the class Business Support's data classification gives it (until then, as personal data)". |
| EP-OPS-09 | Agree | It already defers to the privacy, security and records rules. The rule against sampling security or audit logs fits AI agent log retention, rule 6. |
| EP-OPS-10 | Agree with change | Acting without asking is consistent with "enables, not gates". Add to **Principle**: "Raised logging still obeys what may never be logged and is deleted by the retention schedule. If the incident may be a security incident, Security operations & incident response is told at once, and its logs are kept as security-incident logs." |
| EP-OPS-14 | Agree with change | The structure is fine. The figures and the risk owner are security policy, and none is published yet. Replace the italic note in **Technical Team** with: "The severity limits and the expiry period for each severity are set by Business Support's Security policy & risk. Accepting a remaining risk beyond the planned upgrade is an exception that only Security policy & risk grants, time-limited and resting on a recorded security risk assessment. Each exception is reported through `bss:capability/vulnerability-tracking`." Until the figures are published, the principle carries no numbers. |
| EP-ARC-10 | Agree with change | It is consistent with P-19. In **Principle**, replace "the minimum shown to people" with "for card data, only a provider's reference token, the last four digits and the card type, and only where a report needs them (security policy point 6; privacy requirements point 13)". |
| EP-ARC-15 | Agree with change | Runtime access rule 5 lets only data that holds no customer or personal data be shared across tenants. Replace "keep shared data to an explicit list with reasons" with "keep shared data to an explicit list with reasons; shared data holds no customer or personal data (runtime access policy, rule 5), and another customer's data is never sent to a hosted AI provider (hosted-provider policy, rule 1)". |
| EP-DOM-03 | Agree | Separate permissions for look-alike questions fit least privilege and runtime access rule 3. No access-policy change is needed. |
| EP-DOM-05 | Agree with change (important) | As written, "Deactivate a party, never delete it" overrides the retention schedule. That schedule reaches everything Durion holds (`retention-schedule-and-legal-holds-reach-everything.md`, rule 1). The wording would also block a valid deletion request (see Jurisdiction). Replace that sentence with: "Deactivate a party rather than delete it while its history is needed. When the retention schedule ends its record, or a valid deletion request applies and no legal hold or longer legal period stands, remove or de-identify the personal data in it and keep a stub with the identifier, so history still resolves. Keep inactive parties in every copy until then." Business data ownership sits in Data governance & stewardship. |
| EP-AI-06 | Agree with change | "Never log the text sent" is stricter than AI agent log retention, rule 2, which allows masked request text where the decision definition says why and Privacy & data protection agrees, kept 30 days (rule 5). Either keep it as a deliberate stricter default, or, to avoid contradicting the policy, use: "Do not log the text sent, unless the product's decision definition says why and Privacy & data protection agrees; then mask it and keep it no longer than 30 days (AI agent log retention, rules 2 and 5)." I recommend the second. |

## Jurisdiction (EP-DOM-05)

- **US, California:** the CCPA regulations define a consumer's right to ask a business to delete personal information. A business may meet it by erasing, de-identifying or aggregating the data, with exceptions such as archived or backup systems (CPPA, regulations text: https://cppa.ca.gov/regulations/pdf/ccpa_updates_cyber_risk_admt_appr_text.pdf; statute: https://cppa.ca.gov/regulations/pdf/ccpa_statute_eff_20260101.pdf). Whether CCPA applies to Durion depends on its thresholds, and which other states apply is not recorded (E-02, parked).
- **Canada, federal (PIPEDA):** personal information is kept only as long as needed for its purposes, then destroyed or made anonymous (Principle 5, OPC: https://www.priv.gc.ca/en/privacy-topics/privacy-laws-in-canada/the-personal-information-protection-and-electronic-documents-act-pipeda/p_principle/principles/p_use/). This points the same way.
- **EU or UK:** the GDPR's right to erasure would make the change more pressing. Not researched.

## Proposals

**P1. A four-class data classification scale** (needs agreement from the Business Support Team; drafter's question). It builds on `bss:capability/data-classification`, whose open question 1 says no scheme is recorded, and on the drafter's source decisions. NIST FIPS 199 grades information by the impact of a loss (low, moderate, high: https://csrc.nist.gov/pubs/fips/199/final; US federal, a standard for federal systems, background only). I recommend adopting four classes:

1. **Public:** meant to be published. Holds no personal data about an identifiable person (privacy point 16).
2. **Internal:** Durion's or a team's ordinary working data. Holds no personal or customer data.
3. **Confidential:** customer data and personal data in general. It is masked before a hand-over (privacy points 14 and 15), goes to a hosted provider only under an approved entry, masked, and is tenant-scoped.
4. **Restricted:** secrets and credentials, government identifiers, bank and health data, and the kinds California calls "sensitive personal information". It stays only in its owner's store, encrypted field by field, is never sent to a hosted provider or shown to an AI agent, and is revealed only by an audited operation (EP-SEC-12, EP-SEC-13).

Payment card data sits outside the scale: Durion never holds it.

**Recommendation:** adopt this as the draft scheme. Data governance & stewardship would hold it. The Privacy officer would set the criteria for personal data, the Security risk architect would tie controls to each class, and the Records manager would tie retention to each class (as in the capability entry). The Business Support Team would need to agree it, and The Board would need to record it. How each class maps to state "sensitive" categories needs evidence per state.

## Cross-team conflicts

None between policies. EP-AI-06 and EP-DOM-05 as written would contradict Business Support's AI agent log retention policy and its retention schedule. The changes above remove both. If the Technical Team keeps the original wording, the conflict is between `principles-ai.md` / `principles-domain-modelling.md` and those two policy files. It would change no journey's stages and no capability's owner; it would change the outcome of a retention or deletion specification. Park it in the Business Support domain map's open questions.

## Open questions

1. Whether a general exception route exists for security policies other than the runtime access policy (security policy, open question 1). This affects EP-SEC-15 and EP-OPS-14.
2. The vulnerability severity limits and expiry periods (EP-OPS-14): for Security policy & risk, not yet written.
3. Which subdomain writes the classification scheme (`data-classification.md`, open question 1).
4. Which US states and Canadian provinces apply (E-02, E-03, parked). This decides which deletion rights and "sensitive" categories bind.
