---
id: tech:catalog/policy/engineering-principles-security
status: accepted
steward: tech:domain/architecture-standards
version: 1.0.0
supersedes:
graph_nodes:
- tech:policy/ep-sec-01
- tech:subdomain/reference-architectures-patterns
- tech:capability/reference-architecture-publication
- pt:capability/secure-coding
- pt:capability/customer-environment-and-data-migration
- tech:policy/ep-sec-02
- tech:capability/standards-check-definition
- pt:subdomain/devops
- tech:policy/ep-sec-03
- tech:subdomain/reusable-frameworks-components
- tech:capability/component-maintenance-and-release
- tech:policy/ep-sec-04
- pt:capability/automated-testing
- tech:capability/standards-proposal-drafting
- tech:policy/ep-sec-05
- tech:subdomain/technical-standards
- pt:capability/permissions-catalog-maintenance
- pt:capability/agent-tool-exposure
- tech:policy/ep-sec-06
- tech:capability/permissions-file-tooling
- tech:capability/documentation-and-permissions-checks
- pt:capability/mcp-catalog-generation
- tech:policy/ep-sec-07
- tech:policy/ep-sec-08
- tech:subdomain/design-systems-ux-practices
- tech:subdomain/api-documentation-contract-tooling
- pt:capability/user-experience-design
- tech:policy/ep-sec-09
- tech:policy/ep-sec-10
- tech:capability/observability-pattern-design
- tech:policy/ep-sec-11
- tech:capability/security-policy-incorporation
- tech:policy/ep-sec-12
- tech:policy/ep-sec-13
- tech:capability/mcp-tool-catalog-generation
- tech:policy/ep-sec-14
- tech:capability/incident-practice-guidance
- pt:capability/reliability-monitoring
- pt:capability/incident-response
- tech:policy/ep-sec-15
- tech:subdomain/architecture-decision-practice-adrs
- tech:capability/standards-exception-advice
rule_kind: application-policy
sources:
- ontologies/management/domain-models/domain-map.md
- ontologies/technical/domain-models/domain-map.md
- ontologies/technical/domain-models/reviews/engineering-principles/principles-security.md
- ontologies/technical/domain-models/reviews/engineering-principles/standards-review/OUTCOME.md
---

# Engineering principles: security, identity, access and data protection

Approved standard, version 1 (The Board, 15 December 2026). Each rule below is one engineering principle, with its graph node `tech:policy/ep-sec-<nn>`.

These principles say how a product proves who is calling, decides what the caller may do, and keeps sensitive data where it belongs. They are approved standards, drafted by the Technical Team (The Board, 15 December 2026; Management domain map, Decisions from review), and bind under the conditions recorded with that decision. They **apply** Business Support's security and privacy policies, which bind as they are; where a principle and one of those policies differ, the policy wins and the difference is listed under "Points left open" at the end. A **customer** is one organization a product serves, whose data is kept apart from every other customer's (some systems call it a tenant).

Three words are used in a narrow sense here. A **permission** is the right to call one operation. An **access bundle** is a named set of permissions that together let a person do one whole task (the tool designs in this repository call it an access capability). An **access role** is a named set of access bundles that is granted to people; it is not a role in this repository's role maps.

## Statement

**General clause.** Legal obligations, legal holds, Business Support's security and privacy policies, and Durion's own accounting policies for its books and financial statements prevail over these rules. No rule allows a risk above the risk appetite the board of directors has approved, and each exception that leaves a risk is reported to Enterprise risk.

**Start date and transition.**
- The outcome a rule states binds from the start date, 15 December 2026, and a team meets it its own way.
- Where a rule asks a team to use a Technical Team deliverable that is not yet published, that use binds from the deliverable's publication.
- The transition never excuses a gap in a legal duty or a Business Support policy duty.
- Parts already built when the rules were approved are brought into line by a dated plan in the team's own backlog. A gap the plan lists is not a breach before the plan's date. Standards is told of the plan and does not approve it.

**Publication.** This set is published as version 1 through standards publication and versioning. A change to one rule makes a new version.

## The rules

### EP-SEC-01 One authority for identities and grants

**Principle.** Keep one authoritative record, owned by one place, for identities, access roles, permissions and who holds them; no other part of a product keeps a second copy that it writes itself, and any copy elsewhere is a read-only projection of the authority. This is the identity case of EP-ARC-01.
**Why.** Two stores answering "who may do this" drift apart: a grant made in one cannot be revoked in the other, and audits and incident work cannot say which one is true.
**Technical Team.** Publish a reference pattern with one identity and access authority, one component that resolves "what may this caller do now", and an agreement test that every decision point returns the same answer.
**Product Teams.** Name the one place in the product that owns identities and grants (a customer's own user accounts stay with the Product Team, under Business Support's security policy); remove or derive every other copy.
**Applies to.** `tech:subdomain/reference-architectures-patterns`, `tech:capability/reference-architecture-publication`, `pt:capability/secure-coding`, `pt:capability/customer-environment-and-data-migration`; it applies `bss:capability/identity-lifecycle-management` and the policy *Access follows access policy*.

### EP-SEC-02 Nothing is reachable unless it is listed

**Principle.** Expose an operation to the outside only by an explicit entry in a reviewed list; an internal service has no public route, internal callers are themselves on an allow-list kept by the receiver, and everything not listed is refused.
**Why.** Automatic exposure lets a new internal service become public by accident, outside every control that was meant to guard it.
**Technical Team.** Make deny-by-default routing and per-receiver caller allow-lists part of the reference architecture, with a pipeline check that fails on an unlisted public route.
**Product Teams.** Keep the public route list and each internal service's caller list in reviewed configuration; let people reach an internal service only through the public operation that owns their permission. Cross-origin browser access is an explicit list of origins, never a wildcard.
**Applies to.** `tech:capability/reference-architecture-publication`, `tech:capability/standards-check-definition`, `pt:subdomain/devops`, `pt:capability/secure-coding`.

### EP-SEC-03 Identity crosses every hop as short-lived, signed proof

**Principle.** A service trusts a caller's identity or customer only from a proof it has verified: signed by the issuer's own key, valid for seconds, tied to one request, and with identity values sent any other way removed and ignored.
**Why.** A position on an internal network proves nothing; any compromised or untrusted component on it could otherwise claim to be any user in any customer's data.
**Technical Team.** Provide a shared library that alone builds and verifies the proof, a reference for key generation and rotation, and a build check that fails on identity values written by hand.
**Product Teams.** Strip identity values arriving from outside at the edge, verify the proof in every service before anything else reads the request, give each issuer only its own signing key and verifiers only public keys, and mint a fresh proof for background work instead of reusing a user's.
**Applies to.** `tech:subdomain/reusable-frameworks-components`, `tech:capability/component-maintenance-and-release`, `pt:capability/secure-coding`; it applies `bss:capability/security-policy-and-standards`.

### EP-SEC-04 Who, which customer and on whose behalf come from authentication, never from the request

**Principle.** Take the acting identity, the customer whose data is in play (the tenant) and any "acting for" person only from the verified identity; never accept them from a request body, a header the client sets or a parameter, and check that a person acting on "their own" record really is that person. This principle owns where the customer comes from; EP-ARC-15 and EP-SEC-09 refer to it.
**Why.** A client that can name the actor or customer can forge audit records, read another customer's data, or act as someone else by changing one field.
**Technical Team.** Include this rule and its negative tests (a forged actor, a forged customer, someone else's record) in the reference patterns and the proposed coding standard.
**Product Teams.** Ignore or reject client-supplied actor and customer fields; refuse any request without a customer rather than run it unscoped.
**Applies to.** `pt:capability/secure-coding`, `pt:capability/automated-testing`, `tech:capability/standards-proposal-drafting`; it applies rule 5 (tenant scope) of the policy *Access to a published ontology at run time*.

### EP-SEC-05 Authorize on permissions, granted in whole-task bundles, never on names

**Principle.** Every access decision checks a permission; permissions are granted only through access bundles that each make one whole task work, access roles are made of bundles and named for the access they give, and no access-role name or job title takes part in any decision.
**Why.** Checks on role names break when customers name roles their own way, and a job title that grants access changes access as a side effect of a personnel edit, with no reviewer; loose permissions produce screens that open half-working.
**Technical Team.** Propose the vocabulary (permission, access bundle, access role, grant, job title) as a standard and provide the closure checks: no permission outside a bundle unless marked internal, no bundle that opens nothing, no screen no single bundle can open, no role name in a decision.
**Product Teams.** Replace every role-name check with a permission check; let a job title only *suggest* an access role, which a person confirms; add a narrower permission rather than grant a broad one from another area.
**Applies to.** `tech:subdomain/technical-standards`, `tech:capability/standards-check-definition`, `pt:capability/permissions-catalog-maintenance`, `pt:capability/agent-tool-exposure`; for Durion people's access it applies `bss:capability/access-provisioning`; a customer's own user accounts follow the security policy, point 7.

### EP-SEC-06 Declare permissions once, beside the code, and check for drift

**Principle.** Each part of a product declares its permissions in one machine-readable file next to its code, and the pipeline fails when that file, the checks the code enforces and the published API description disagree.
**Why.** Permissions written in several styles drift from the checks that use them, so audits, documentation and generated tools become unreliable.
**Technical Team.** Maintain the file format, the parity check and the drift report as shared tooling.
**Product Teams.** Keep the permissions file current in the same change as the code, and review it like code for any security-sensitive change.
**Applies to.** `tech:capability/permissions-file-tooling`, `tech:capability/documentation-and-permissions-checks`, `pt:capability/permissions-catalog-maintenance`, `pt:capability/mcp-catalog-generation`.

### EP-SEC-07 A grant has a scope and dates, and no credential outlives it

**Principle.** A grant says who, which access role, where (the whole customer or named places, each covering what lies beneath it) and from when until when; a check with missing or unknown scope denies, a credential expires no later than the grants it carries, revoking a grant revokes live credentials at once (and fails closed if that cannot be done), a long-lived renewal credential carries no permissions, and a person may grant only access they hold themselves, within their own reach.
**Why.** Undated grants cannot be revoked, scope shared across all of a person's roles over-grants, and a revocation that waits for the next login is not a revocation.
**Technical Team.** Publish a reference grant model with scope, dates and revocation, and test fixtures for undated, future, expired, revoked-today and bounded grants.
**Product Teams.** Enforce place-level scope in the service that owns the data; end access automatically when the work it came from ends, but never grant it automatically; treat changes to the place hierarchy as security changes with tight permission and an audit trail.
**Applies to.** `tech:capability/reference-architecture-publication`, `pt:capability/secure-coding`; for Durion people's access it applies `bss:capability/access-revocation`, `bss:capability/access-review` and `bss:capability/access-provisioning`; a customer's own user accounts follow the security policy, point 7.

### EP-SEC-08 The screen follows the server; the server decides

**Principle.** A user interface shows a screen, section or action only when the server would allow it, using the very permission the server enforces; a read permission never enables a write, every action re-checks at the moment it runs, and the server's refusal stays the final answer.
**Why.** A screen gated on the wrong permission either hides work people may do or offers actions that fail; an "undo" armed earlier can replay an action the person may no longer take.
**Technical Team.** Provide generated permission metadata from the API description so screens never keep a hand-written map, and a test pattern (granted, denied, related split permissions, a repointed permission's old code).
**Product Teams.** Gate each write control on its own write permission, check again in the handler, and verify the gated permission against the published API before merging.
**Applies to.** `tech:subdomain/design-systems-ux-practices`, `tech:subdomain/api-documentation-contract-tooling`, `pt:capability/user-experience-design`, `pt:capability/automated-testing`.

### EP-SEC-09 Every caller that is not a person has its own narrow credential

**Principle.** A service, a shared device or an outside sender gets a credential of its own, limited to the operations it needs and refused everywhere else; nobody shares a person's login, and a message from an outside party is accepted only after its sender's signature is verified, before its content is read.
**Why.** A shared login makes every record carry the wrong actor and lets the device reach everything that person may do; an unauthenticated route invites forged messages.
**Technical Team.** Provide reference patterns for service credentials with per-receiver grants, device credentials that rotate on each use and revoke themselves when a copy is detected, and signed inbound messages with duplicate detection.
**Product Teams.** Register every service, device and outside sender as its own identity, confine its credential to its allowed routes, and take the customer for an inbound message only from its verified content.
**Applies to.** `tech:capability/reference-architecture-publication`, `pt:capability/secure-coding`; it applies `bss:capability/identity-lifecycle-management` and rule 8 (unattended operations) of the policy *Access to a published ontology at run time*.

### EP-SEC-10 Audit records name a stable actor and subject

**Principle.** Every audit record names the actor from the verified identity by a stable identifier that never changes or is reused, keeps any display name separately, names the subject (the person acted upon) where it differs, and is written as an audit record, not inferred from monitoring data.
**Why.** User names change and monitoring events are not kept as evidence, so history keyed on either becomes ambiguous or lost.
**Technical Team.** Define the audit record shape and a reconciliation check that reports any account with no link to a person, and propose it as a standard.
**Product Teams.** Link each staff account to exactly one person through one authoritative link, never pass an account id where a person id is expected, and refuse to issue a staff credential with no person behind it. For work no person starts at the time, record the named accountable person whose grants it uses (rule 8 of the runtime access policy), or the automated process listed as an exception under rule 9, never an anonymous default.
**Applies to.** `tech:capability/standards-proposal-drafting`, `tech:capability/observability-pattern-design`, `pt:capability/secure-coding`; it applies `bss:capability/identity-lifecycle-management` and rule 8 of the policy *Access to a published ontology at run time*.

### EP-SEC-11 Classify every field by what it can hold

**Principle.** The part of a product that owns a piece of data classifies each field when it adds it, using Business Support's data classification; a field takes the highest class of anything it *can* hold, whatever its label says, and when in doubt the higher class applies. The classes are Public, Internal, Confidential and Restricted; card data stays outside the scale and is held only by the payment provider (The Board, 15 December 2026)). Until Data Management & Security writes them into its data classification policy, treat any field that can hold personal data as personal data, and any field that can hold a secret or a government, bank or health identifier as the most sensitive class.
**Why.** A personal identifier entered under a business label cannot be detected, so protection that branches on a label fails open.
**Technical Team.** Build the published classification into the reference patterns and add a backstop check that fails on field names that suggest sensitive values in messages between services.
**Product Teams.** Record each new field's class in the change that adds it, and narrow a field's accepted shape where a lower class depends on it.
**Applies to.** `tech:capability/security-policy-incorporation`, `tech:capability/standards-check-definition`, `pt:capability/secure-coding`; it applies `bss:capability/data-classification` and `bss:capability/personal-data-inventory`; the Data steward approves a classification, and an AI proposal is not one.

### EP-SEC-12 Sensitive values stay with their owner

**Principle.** A value in the most sensitive class stays only in its owner's store, encrypted field by field under a key used for that one purpose and bound to its record; everywhere else (messages, copies in other services, responses, screens) only a masked form or "on file" appears, computed once by the owner.
**Why.** Every copy multiplies exposure (queues, retries, backups, logs), disk-level encryption does not stop someone reading the database, and encrypting copies would hand the key to every reader.
**Technical Team.** Provide a shared field-encryption component with key rotation and a startup that fails when a key is missing outside test, and a reference for withdrawing a sensitive field from a live message.
**Product Teams.** Hold values the product must keep (for example, for tax filing) rather than push them into spreadsheets, but never send them out; never keep values the security policy says Durion never holds, such as payment card data, of which only a provider's reference token, the last four digits and the card type may be kept, and only where a report needs them (security policy point 6).
**Applies to.** `tech:subdomain/reusable-frameworks-components`, `tech:capability/component-maintenance-and-release`, `pt:capability/secure-coding`; it applies `bss:capability/data-classification`; point 6 of the security policy and points 13 to 15 of the privacy requirements (no card data; masking).

### EP-SEC-13 Seeing a full sensitive value is a deliberate, audited act that no AI agent performs

**Principle.** A person sees a full sensitive value only through a dedicated "reveal" operation with its own narrow permission and a stated reason, whose audit record (without the value) is committed before the value is released; such an operation is never offered to an AI agent.
**Why.** Ordinary reads leak values into caches and screens, a reveal whose audit can fail silently is unaccountable, and a value given to an AI agent enters the model's context, its provider and stored conversations.
**Technical Team.** Publish the reveal pattern, and make agent tool generation exclude every reveal operation by both its permission and its path, with no setting that can re-include it.
**Product Teams.** Return masked values by default, grant the reveal permission to the fewest access roles, have reveal records reviewed by people other than the revealers, and never cache or store a revealed value in the browser.
**Applies to.** `tech:capability/mcp-tool-catalog-generation`, `pt:capability/agent-tool-exposure`, `pt:capability/mcp-catalog-generation`, `pt:capability/secure-coding`; it applies the policies *Data sent to a hosted AI provider* and *Access to a published ontology at run time* (rule 7).

### EP-SEC-14 Copies, logs, queues and test data carry no sensitive values; suspected real data is an incident

**Principle.** No sensitive value appears in a log line, metric label, error message, failed-message queue, replay or audit row; operators inspect stored messages by metadata, one record at a time, and never paste contents elsewhere; tests use obviously fake values; and any sign that a real person's or business's value leaked is handled as a security incident.
**Why.** Logs, retry queues and troubleshooting sessions keep data far longer and wider than the original store, and realistic test values hide real ones.
**Technical Team.** Provide log-capture tests, a safe inspection procedure for operators, a set of fake test values, and a counts-only check (never values) to run before any clean-up.
**Product Teams.** Apply these rules in code and runbooks, and on a possible real leak stop and report to Business Support's Security operations & incident response (`bss:capability/security-incident-response`) before deleting anything; keep what was found under the retention for security-incident logs (AI agent log retention, rule 6: at least 2 years).
**Applies to.** `tech:capability/observability-pattern-design`, `tech:capability/incident-practice-guidance`, `pt:capability/reliability-monitoring`, `pt:capability/incident-response`, `pt:capability/automated-testing`; it applies `bss:capability/security-incident-response` and `bss:capability/breach-notification`.

### EP-SEC-15 Write down what a control does not cover, and weaken one only by a recorded decision

**Principle.** Each security control states what it protects and what it does not (for example, what a signed proof does not bind), and any choice weaker than the security recommendation is an exception record (EP-ARC-04) that also states its trade-off and its compensating controls.
**Why.** Unstated gaps are mistaken for protection, and quiet relaxations of a control (a shorter code, a wider origin list) remove the reason the other controls were sized as they are.
**Technical Team.** Require a "not covered" section and a "risk accepted" section in architecture decision records on security, and advise on exceptions to approved standards.
**Product Teams.** Record accepted gaps in the product's decision records, and ask Security policy & risk before relaxing a control a security policy sets; an exception it grants is time-limited and rests on a recorded security risk assessment (runtime access policy, rule 9). The same route covers every Business Support security and privacy policy: Security policy & risk decides the exception (The Board, 15 December 2026). An exception to an approved standard that is not a security or privacy policy is decided by Management's Standards subdomain after the Technical Team's advice (EP-ARC-04). An exception stays within the risk appetite the board of directors has approved; nobody accepts a risk above it.
**Applies to.** `tech:subdomain/architecture-decision-practice-adrs`, `tech:capability/standards-exception-advice`; it applies `bss:capability/security-risk-assessment` and rule 9 (exceptions) of the policy *Access to a published ontology at run time*.

## Where it comes from

The principles were drawn from architecture decision records of a product Durion's founders built, kept as general lessons without naming any technology (Technical domain map, "How do Positivity's architecture decision records (ADRs) become part of this ontology?"). The Management agents agreed them as standards in three consent rounds, with the changes listed in [`OUTCOME.md`](../../domain-models/reviews/engineering-principles/standards-review/OUTCOME.md); the CTO agent agreed; The Board approved them on 15 December 2026 (Management domain map, "Are the engineering principles approved as standards?"). The working file is [`principles-security.md`](../../domain-models/reviews/engineering-principles/principles-security.md).

## Standing of this entry

Accepted: an approved standard Durion chose for itself (an application policy, not an external constraint). It binds the Technical Team and Product Teams under the conditions above. A capability, subdomain or domain named in a rule's "Applies to" is `governed_by` that rule in the graph, except Business Support's own nodes, whose security and privacy policies prevail and which are named in the text only.

## Not settled by this rule


Agreed by `bss-data-management-security` in its check and no longer open: EP-SEC-10 follows rule 8 of the runtime access policy, and EP-SEC-13 applies rule 7 more strictly without conflicting with it.

1. **Classification scale.** Settled (The Board, 15 December 2026): four classes, Public, Internal, Confidential and Restricted; card data stays outside the scale and is held only by the payment provider. Data Management & Security writes it into its data classification policy.
2. **Exception route.** Settled (The Board, 15 December 2026): one exception route for every security and privacy policy, decided by Security policy & risk, with Standards told where an approved standard is touched. This applies to EP-SEC-15.
