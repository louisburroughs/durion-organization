---
id: tech:domain-model/review/tool-implementation-spec-round-1-bss-data-management-security
status: draft
owner: Business Support Team (Data Management & Security)
version: 0.1.0
---

# Round 1: Data Management & Security on the backend and frontend specifications

Cross-team input from `bss-data-management-security`. Everything below that is not a quotation of an accepted policy is a **Proposal**. Every guideline item is tagged *Proposed*.

## Position

The specifications' security and audit sections mostly agree with Business Support's accepted policies and the engineering principles. Where they leave a choice open ("by ADR", "an approved policy", "a reviewed policy"), that choice is already made, or must be made, in a Business Support policy, not in each product's ADRs. The guides should **point to those policies by id** and add the fields that let a generator carry them out. Two points disagree with an approved standard (tenant from the request, and who grants a gate exception) and one needs The Board (SilverGraph's tenant scope).

**Interest it protects.** One security and privacy rule set for every team, published once and accepted as it is (Security policies published once, points 3 and 4), with no second copy of a policy hidden in a generator template or a product ADR.

**Hard constraints** (each binds as it is):

| # | Constraint | Source |
| --- | --- | --- |
| H1 | A runtime reads only a published revision, read-only; authorization is checked at retrieval and again at the tool, with the caller's identity; graph relations never stand in for the check | `bss:catalog/policy/runtime-access-to-a-published-ontology`, rules 1, 2, 6 |
| H2 | Every query for a customer carries its tenant scope; only a view with no customer or personal data may be shared across tenants | same, rule 5 |
| H3 | An AI agent gets no more than the person it acts for; an unattended operation acts for a named accountable person, or is a listed exception | same, rules 7 to 9 |
| H4 | Tenant, actor and "acting for" come only from verified identity, never from the request | EP-SEC-04 |
| H5 | Data is classified Public, Internal, Confidential or Restricted; card data is outside the scale and never held | `bss:catalog/policy/data-classified-in-four-classes`; security policy point 6; EP-SEC-11 |
| H6 | No sensitive value in a log, metric label, error message, failed-message queue, replay or audit row; a suspected real leak is an incident | EP-SEC-14; AI agent log retention, rules 1 to 3 |
| H7 | A reveal of a full sensitive value is its own audited operation, never offered to an AI agent, never cached in the browser | EP-SEC-13 |
| H8 | Retention periods and legal holds are set in Records management & retention; the holder carries them out | `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything` |
| H9 | One exception route: Security policy & risk decides any exception to a security or privacy policy, on one exception record | `bss:catalog/policy/one-exception-route-for-security-and-privacy-policies`; EP-SEC-15 |
| H10 | Personal data is masked inside the Product Team's environment before product material is used for reverse engineering; ontology tooling reads a product's artifacts only there | Privacy requirements, points 14 and 15; P-69 (Technical) |
| H11 | Catalog content or customer data goes to a hosted AI provider only under an approved data-handling entry | `bss:catalog/policy/data-sent-to-a-hosted-ai-provider` |

**What would change my mind.** A recorded Board decision that SilverGraph or Positivity takes a different route for one of these (then it is an exception record under H9), or a later version of one of the policies above.

## 1. Gaps

| # | Verdict | Note |
| --- | --- | --- |
| G7 (audit and security parts) | **Confirm, correct.** | The spec's `AuditRequirement` (actor, resource, tenant, time, correlation, rule version, before/after, classification, redaction, retention, access) fits EP-SEC-10 and H6. Correct the "current state": it is not "none". EP-SEC-10, EP-SEC-13 and EP-SEC-14 already set audit content; AI agent log retention sets the decision-log content and periods. What is missing: (a) a retention-schedule entry for business audit records (no period set; H8); (b) the "distinct, reviewed policy for denied attempts and audit failures" the spec asks for, which no Business Support policy yet holds (see G18); (c) a place in the template to name the audit requirement. Security NFR figures (token lifetime, key rotation, incident-log period above 2 years) are a steward's to set; none is set. |
| G8 | **Confirm, sharpen.** | For Positivity, tenant and location scope are required by H2 and H4, and EP-SEC-07 already defines "place" scope (the whole customer or named places, each covering what lies beneath it). For SilverGraph the gap is different: it has one customer (Durion), but it holds scopes that act like tenants: a team's own records, the coaching confidentiality wall, TMLU read rules (privacy point 12). Whether SilverGraph is single-tenant is a Board question (Q1). |
| G16 (bss-data-management-security) | **New.** Classification in the data layer. | The template has only `personal_data: true/false`. The spec's `classification` and `Attribute.sensitivity` must use the four classes (H5), set by the owning part and approved by the Data steward; an AI proposal is not an approval (EP-SEC-11). Personal data and class are two separate facts: keep both. "Criticality" in the spec's envelope has no Durion definition. |
| G17 (bss-data-management-security) | **New.** Browser storage, URLs, analytics and telemetry. | The frontend spec says "never persist sensitive data in browser storage without an approved policy" and "avoid sensitive data in URLs or analytics". No such Business Support policy exists. What exists: EP-SEC-13 (no revealed value in the browser), privacy point 8 (analytics de-identified by default), AI log rule 7 (telemetry de-identified before review). Security policy & risk needs to write the rule; until then the guides should say "nothing above Internal in browser storage, URLs or telemetry" only as a Proposal. |
| G18 (bss-data-management-security) | **New.** Denied attempts and audit failure. | When a transaction fails it cannot commit its own audit. The spec asks for a separate policy; none is written. It belongs to Security policy & risk (what is recorded) and Security operations & incident response (alerting on it). |
| G19 (bss-data-management-security) | **New.** Threat model method and who holds it. | The spec (section 14) lists threats but no owner or method. Security risk assessment sits in Security policy & risk as a service; a product's own threat model is the Product Team's work. The spec's list misses threats this repository has already met: prompt injection and model output used as input (EP-AI rules; H1, rule 6), writes to authored sources or a staged revision (H1), a compromised generator template or ontology revision (supply chain of the generator itself), and data leaking through reverse engineering or a hosted provider (H10, H11). |
| G20 (bss-data-management-security) | **New.** Identity provider and service identity for SilverGraph. | The spec says "an approved OIDC/OAuth2 identity provider". For Durion people, identities are created and retired in Identity & access management and accounts in Workplace technology & support (Management); grants follow the access policy. For Positivity, customer user accounts stay with the Product Team (security policy point 7). Neither guide says which authority a product names (EP-SEC-01). Each service and agent identity also needs to be registered (EP-SEC-09; IAM creates agent and service identities). |

## 2. Guideline wording

All *Proposed*. Sources in brackets.

**Guide 5, new item under "Treat model output as a proposal" (or a new section "Security and privacy bindings"):**

> **Point to the security and privacy policies; do not restate them.** A generated backend or frontend takes its authorization, tenant scope, classification, logging, audit and retention rules from Business Support's published policies, by id. Where the specification leaves a choice "to an ADR" or "an approved policy" and a Business Support policy covers it, the policy decides; an ADR may only record how the product meets it. A weaker choice is an exception record decided by Security policy & risk. *(Proposed; Security policies published once, points 3 and 4; One exception route; EP-SEC-15)*

> **Tenant from identity, place as a checked selector.** The tenant comes only from the verified identity. A location or other place may arrive as a selector in a route or a request, and is checked against the caller's grant scope in the service that owns the data before anything is read. *(Proposed; EP-SEC-04, EP-SEC-07; runtime access rule 5)*

**Guide 8, step 22 (tool design), and the data-layer step that G1 adds:**

> Give every attribute a class (Public, Internal, Confidential, Restricted) and say whether it can hold personal data. The owning part proposes; the Data steward approves. Card data is never an attribute. *(Proposed; H5; EP-SEC-11)*

> Name the audit requirement of every command: what is recorded, by which stable actor id, with which retention-schedule entry. Give a schedule entry id, never a period. *(Proposed; EP-SEC-10; H8)*

**Guide 8, the reverse-engineering steps (wherever tech-experimentation-innovation places them):**

> Read a product's old code, configuration and schema only inside the Product Team's environment. Mask personal data there first. Send nothing to a hosted AI provider without an approved data-handling entry. *(Proposed; H10, H11)*

**Frontend layer (guide 9 or the new UI guide):**

> A view declares, for each field it shows, the class from the data layer. Nothing above Internal goes into browser storage, a URL, an analytics event or telemetry unless a Security policy & risk rule allows it. A revealed value is never cached. Route guards are for navigation only; the server decides. *(Proposed; EP-SEC-08, EP-SEC-13; G17)*

**Template `tool-operations.yaml`:**

- Rule line 21: keep "No personal data"; drop "No vendor, product or provider names" only as G14 allows. *(Proposed)*
- Beside each `personal_data`, add `class: <public | internal | confidential | restricted>`. *(Proposed; H5)*
- Per operation, add `audit: { requirement: "<audit requirement id>", denied_attempt: recorded | not_recorded | open }`. *(Proposed; G7, G18)*
- Per operation, add `scope: tenant | tenant_and_place | none` with `none` allowed only where the view holds no customer or personal data. *(Proposed; runtime access rule 5)*
- Where `ai_agent: unattended`, add `acts_for: "<role id>"` or `exception: "<exception record id>"`. *(Proposed; runtime access rules 8 and 9)*
- Add `reveal: true` for a reveal operation; a generator must exclude it from MCP tools. *(Proposed; EP-SEC-13)*

**Schema README (`ontologies/_schemas/README.md`), names only for tech-knowledge-engineering:** `AuditRequirement` and `ThreatModel` node types; edges `classified_as` (attribute to class), `audited_by` (operation to audit requirement), `retained_under` (data set or audit requirement to a retention-schedule entry). *(Proposed)*

**README rules list.** No new rule 27 is needed from my side: the policies already bind. The guide 5 item above is enough.

## 3. Conflicts

| # | Point | Disagrees with | Options | Recommended |
| --- | --- | --- | --- | --- |
| C1 | Backend spec section 6 and frontend section 7 treat the "tenant/location selector" from the request or route as untrusted but accepted, then checked | EP-SEC-04 (tenant never from the request; refuse a request without one) | A. Tenant from identity only; place may be a checked selector. B. Tenant may be a checked selector too (needs an exception record under H9). | **A** |
| C2 | Spec section 15: "risk-based exception must identify scope, authority, expiration and compensating tests", authority unnamed | One exception route (H9); EP-ARC-04 for other standards | A. A security or privacy gate (BE-G7, the FE security checks) is excepted only by Security policy & risk on its one exception record; other gates by Standards. B. The product team grants its own gate exceptions. | **A** (B contradicts H9) |
| C3 | Spec section 11: "browser session/token strategy separately by ADR" | EP-SEC-03 and EP-SEC-07 already set short-lived proof and credential lifetimes | A. ADR records how the product meets EP-SEC-03 and -07; it cannot weaken them. B. ADR chooses freely. | **A** |
| C4 | Spec envelope `classification: sensitivity/criticality` | Four classes (H5); criticality undefined | A. Sensitivity uses the four classes; criticality is left out until Security policy & risk defines it. B. Each product defines its own scale. | **A** (B breaks "published once") |
| C5 | Spec's OPA option: "fail-closed behavior ... verified" | Runtime access rule 6 and EP-SEC-07 (missing scope denies) | No real conflict if fail-closed is required, not verified-if-chosen. Recommend the guide say "must fail closed". | (wording only) |

None of these changes a journey's stages or a capability's owner. C1 and C2 change a specification's outcome (what a generated check refuses). Park C3 to C5 in the Technical domain map's open questions if the round does not settle them.

## 4. Questions for The Board

**Q1. Is SilverGraph single-tenant?** It changes the scope layer's shape for the reference product.
- A. Single-tenant (Durion only); scopes are team, confidentiality wall and personal-data access, no tenant id.
- B. Multi-tenant from the start, as if it would serve other companies.
- C. Single-tenant now, but every query and record carries a fixed tenant id, so the same scope pattern serves Positivity and SilverGraph. *(Recommended: one pattern for the reference and the rewrite, at little cost, and runtime access rule 5 then needs no exception.)*

## Open questions and knock-on effects

- **Outside my domain:** the Positivity IP owner is undecided; a data-handling entry for a hosted provider needs the IP terms for catalog content (data-sent-to-a-hosted-ai-provider, rule 4(g)), so reverse engineering Positivity with a hosted model waits on `mgmt-strategy-governance` (Product portfolio management).
- **Policy work in my domain** (no Board needed): the data classification policy (what each class requires), the browser-storage and URL rule (G17), the denied-attempt and audit-failure rule (G18), and a retention-schedule entry for business audit records. The Security risk architect and the Records manager hold them.
- **US and Canada.** Nothing here states a law. Which US state privacy laws bind Positivity's customers is still parked (E-02, E-03); the audit retention entry will need them. The only legal figure used (incident logs at least 2 years) rests on Canada's federal PIPEDA breach-record rule, already in AI agent log retention.
- **Files a change would touch:** `guidelines/product-ontology/05-contracts-and-tools.md`, `08-how-to-build.md` (step 22 and the new data and UI steps), `ontologies/_templates/tool-operations.yaml`, `ontologies/_schemas/README.md`, `scripts/tool_models.py`, and Business Support's policies listed above.
