---
id: mgmt:domain-model/review/survey-knock-on/conflicts/open-points/round-1/mgmt-shared-operations
status: draft
owner: Management Team (Governance)
---

# Open points, round 1: mgmt-shared-operations (P2, P3, P4, P5)

Speaks for Shared Operations only (Standards, Shared services management, Workplace technology & support, Procurement). Nothing here is decided; each answer is a proposal until The Board confirms it.

## P2 (conflict 12): does supplier risk cover a Product Team's own vendors, and where is it produced?

**Answer.** Procurement's supplier risk result covers the corporation's own purchases and the shared vendors every product depends on (such as the billing provider). A Product Team's own vendors, bought within its limits, are not assessed by Procurement; Signature routing's "results on record" for such a vendor contract means the results the team's own purchasing route records (Finance 12's result returns to Outside service contracting), not a Procurement result. The supplier risk result is produced in Procurement (`mgmt:capability/supplier-risk-and-exit-planning`), accepted by a role holder; Enterprise risk does not assess individual vendors (OUTCOME, conflict 12).

**Basis.**
- `ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md` (row 12: Enterprise risk does not assess individual vendors; open points are scope and producer).
- `.../conflicts/round-1-collated.md`, conflict 12 (Legal: scope and producer belong to R&C and Procurement Advisory; could live with own purchases only) and conflict 10 (one limit check in Signature routing, which routes and does not approve).
- `ontologies/management/domain-models/domain-map.md`, Procurement row (Product Teams buy for themselves within their limits, with Business Support's advice).
- `ontologies/management/knowledge-graph/graph.yaml`: `supplier-risk-and-exit-planning` ("a vendor the corporation or every product depends on"), `shared-vendor-contract-ownership`, `vendor-sourcing-and-selection` ("for the corporation's needs").
- Round 1 and 2 of my own earlier answers (SO 5, 6), same folder.

**Proposal.** Scope follows the Procurement row: corporation's own and shared vendors get the Procurement supplier risk result; a team's vendor contract needs whatever result the team's own limits and Business Support advice call for, and Signature routing checks only that the applicable results are on record, without judging them. Procurement Advisory may advise a team on supplier risk on request; the team is not gated. Builds on the domain-map Procurement row and conflict 10's decision. Adopting it needs `mgmt-risk-compliance`, `bss-procurement-advisory`, `bss-legal` and `pt-finance` to agree.

**What I could not accept.** Signing a corporate or shared-vendor contract before an accepted supplier risk result; Procurement becoming a routine approval gate over Product Teams' own vendors (CLAUDE.md context-map rule: Product Teams are customers).

**Changes in my domain if adopted.** The Procurement vendor-checks entry and contract state the scope (corporate and shared vendors) and the producer; `signature-routing` open question 10 is closed on that reading; no new context-map row.

## P3 (conflict 15): is there a cap on an unattended first fee?

**Answer.** Shared Operations does not need a cap and does not own one. The approved offering already bounds what a customer can start; if a cap is wanted, it is a parameter of billing's own configuration, set as policy content by the billing owner, not by Shared Operations.

**Basis.**
- `.../conflicts/OUTCOME.md` row 15 (cap optional, no figure) and `round-1-collated.md` conflict 15 (F&IR could accept a cap; GTM could accept a person confirming exceptions or high-value charges; SO stands aside on billing).
- My round 2 answer, `.../conflicts/round-2/mgmt-shared-operations.md`, conflict 15.
- Graph: `mgmt:capability/billing-service-configuration`, `mgmt:capability/billing-operations` (Revenue collection & billing operations, Finance & Investor Relations).

**Proposal.** The rule: no cap is required for a first fee within the approved offering; the approved offering and plan define what is "within". If the owner of billing sets a cap, it is one optional value in `billing-service-configuration`, with a person confirming any charge above it; the figure is left for that owner and invented by no one. Builds on conflict 15's decision. Needs agreement from `mgmt-finance-investor-relations` and `pt-go-to-market`.

**What I could not accept.** Unattended AI paying out or disposing with no person confirming (SO 15); a cap figure set by guess.

**Changes in my domain if adopted.** None. Workplace user support keeps SO 15 as worded.

## P4 (conflict 22): the verb for Procurement's step

**Answer.** "Confirms" ("confirms the vendor against the vendor checks and contracts with it"). I withdraw my earlier preference for "selects" for a vendor every product depends on, because the Technical Team's choice binds on technical fit and Procurement acts only among vendors the Technical Team has evaluated.

**Basis.**
- `.../conflicts/facilitation.md`, conflict 22 (combined wording; the verb left open and in Procurement's domain); `OUTCOME.md` row 22.
- `.../conflicts/round-2/mgmt-shared-operations.md`, "After facilitation", conflict 22 (my conditions: supplier risk assessment and exit plan stay conditions of signing, a failing vendor returns to the Technical Team, no selection skips the vendor checks).
- `ontologies/management/domain-models/domain-map.md`, Procurement row; graph `shared-vendor-contract-ownership`, `vendor-sourcing-and-selection`.

**Proposal.** Domain-map and `shared-vendor-selection` wording: "The Technical Team recommends the vendor, and its choice binds on technical fit. Procurement confirms it against the supplier risk assessment and exit plan, holds the contract and signs; Legal drafts. A vendor that fails the checks returns to the Technical Team." "Selects" stays the verb for the corporation's own purchases in `vendor-sourcing-and-selection`, where Procurement does choose. "Contracts with" alone is too weak: it omits the checks. Needs agreement from `tech-architecture-standards` and `bss-procurement-advisory`, and a Board record.

**What I could not accept.** Any verb that lets the step skip the vendor checks; "recommends" for Procurement, which would give it no authority over signing.

**Changes in my domain if adopted.** The domain-map row, the `shared-vendor-selection` and vendor-sourcing entries, and the Procurement/Technical context-map row (tables and diagram, both teams' maps).

## P5 (conflict 26): which Finance & Investor Relations subdomain instructs financing counsel

**Answer.** By the matter, with one instructing subdomain named per engagement: New investor relations for a raise from new investors, Existing investor relations for a financing with existing investors, Capital planning where the financing is planned capital without a specific investor audience. Which applies is Finance & Investor Relations' call; Procurement needs only that one is named.

**Basis.**
- `.../conflicts/OUTCOME.md` row 26 and `round-1-collated.md` conflict 26 (F&IR: New investor relations or Capital planning; R&C: F&IR instructs, a shared counsel-engagement capability all three call is acceptable).
- My round 2 conditions, conflict 26 (F&IR decides what counsel is needed; Procurement neither chooses legal strategy nor sees privileged content; vendor checks in proportion, urgent engagements not gated; `bss-legal` supports terms; RC 14 stays for disputes and inquiries).
- `ontologies/management/domain-models/domain-map.md` line 71 (Procurement row, subdomain open) and the subdomains `mgmt:subdomain/capital-planning`, `new-investor-relations`, `existing-investor-relations`.

**Proposal.** Name the instructing subdomain by the matter and record it on the engagement. Procurement's part is the buying route only. Builds on the decisions above; the split by matter is invented here and is for `mgmt-finance-investor-relations` to confirm or replace (I defer to it on its own subdomains). No role id is named.

**What I could not accept.** Procurement choosing the counsel's strategy or reading privileged content; routing financing counsel through Disputes & claims (R&C cannot accept it either); an engagement with no named instructing subdomain.

**Changes in my domain if adopted.** The domain-map Procurement row loses "which subdomain instructs is open"; a Procurement note on outside professional services and a context-map row (Finance & Investor Relations to Procurement); the capital-raise `contract-counsel` use stays until agreed.

## Cross-team conflicts

None found in what I checked. Dependencies: P2 and P5 rest on `mgmt-risk-compliance` and `bss-legal`; P3 on billing in `mgmt-finance-investor-relations`; P4 on `tech-architecture-standards`. Each would change a specification's outcome or a context-map row, not a journey's stages or a capability's owner.
