---
id: mgmt:domain-model/review/open-register-2/confirm-apply/mgmt-shared-operations
status: draft
owner: Management Team (Shared Operations)
---

# Confirm-apply, Step 2: notes of mgmt-shared-operations

I followed `BRIEF.md` Step 2 for the Shared Operations domain only: Standards, Shared services management, Workplace technology & support and Procurement. I read `../CONFIRMATIONS.md`, `../LEFT-OPEN.md`, the four `lists-*.md` files and my earlier notes (`../apply/mgmt-shared-operations.md`).

- **Confirmations 1, 2, 3, 5, 9, 10, 13, 14, 19 and 20:** none of them touches a file this domain owns.
- **Point 15:** no code it names is cited in a Shared Operations file (checked by search).
- **Point 16:** my codes are below. **Point 23:** my events are below.
- **Points 8 and 21:** my proposals are under "Proposals for The Board".
- **Housekeeping fixes:** I made three small fixes in my own files where a context-map row now exists that the files said was missing, and I corrected the stale stage number in `workplace-asset-register` (LEFT-OPEN 21, last sentence).

Every changed file keeps `status: draft`. Where a source list exists, it gains `ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (<point>)`. I had no shell, so I ran no checks. `validate_tools.py`, `validate_catalog.py` and `generate_tools.py` must be run by the main session. Paths are under `ontologies/management/` unless they say otherwise.

## Changed

| Point | File | What changed |
| --- | --- | --- |
| 16 | `knowledge-catalog/contracts/certification-and-external-audits.md` | Source added. The output "The findings, for follow-up" now names the context-map row Standards to Compliance ("Certification findings, refusal or loss, as shortfalls"). The error rows for `mgmt.undecided.audit-and-control-testing-split-not-defined` and `mgmt.undecided.audit-shortfall-link-not-agreed` were removed. The Related-capabilities reason no longer cites the code (edge kept `precedes`). The Links line was updated. Open questions 3 and 4 now state Risk & Compliance 9 and Shared Operations 3 as decided, and what stays open |
| 16 | `tools/operations/certification-and-external-audits.yaml` | `audit-and-control-testing-split-not-defined` was removed from `propose-audit-evidence` and `audit-shortfall-link-not-agreed` from `record-audit-outcome`. The `when_not_to_use` and `open_note` of `record-audit-outcome` were reworded. Two stale open questions were corrected (who decides to seek a certification is Risk & Compliance 9; the body is bought in Procurement, Shared Operations 7), and one was added (findings to Compliance stay inside the team, so there is no event) |
| 16 | `knowledge-catalog/contracts/sourcing-strategy-and-spend-overview.md` | Source added. The first two inputs now name the context-map row Payables to Procurement ("Payment records, including teams' own purchases, for the spend overview"; Shared Operations 8). The error row for `mgmt.undecided.spend-overview-sources-not-agreed` was removed. The Links line and open questions 1 and 2 were updated; both codes of this capability are now unused here |
| 16 | `tools/operations/sourcing-strategy-and-spend-overview.yaml` | `spend-overview-sources-not-agreed` was removed from `read-spend-overview`. The two input notes and the `open_note` now name the row |
| 16 | `knowledge-catalog/contracts/vendor-sourcing-and-selection.md` | Sources added (Human Resources 18; CONFIRMATIONS 16). New guarantee 9: where a decision gives the choice of a provider to the domain with the need, that domain chooses and Procurement sources, contracts and holds the contract. Examples: Organizational well-being for benefits, well-being and outplacement providers (Human Resources 18), and Governance for the outside auditor (Strategy & Governance 8). The error row for `mgmt.undecided.outside-provider-choice-owner` was removed. Open question 3 is now marked decided, with what remains open |
| 16 | `tools/operations/vendor-sourcing-and-selection.yaml` | `outside-provider-choice-owner` was removed from `request-supplier-offers`. Guarantee 9 was added to that operation, and its `open_note` was reworded |
| 16 (`bss` list 1 row 27) | `knowledge-catalog/contracts/equipment-disposal.md` | Source added. The legal-hold input now names the context-map row Business Support Team to Workplace technology & support ("Notice to suspend disposal and a hold check at disposal"; Data Management & Security 14, bss-059). The error row for `bss.undecided.legal-hold-notice-handover-message` was removed. The Links line and open question 2 were updated |
| 16 (`bss` list 1 row 27) | `tools/operations/equipment-disposal.yaml` | `bss.undecided.legal-hold-notice-handover-message` was removed from `check-legal-hold`. That operation is now `open: false`, with a note naming the row. The file's open question was reworded |
| 23 | `tools/operations/technical-standards-approval.yaml` | Two `consumes` events were added on `propose-decision`: `tech:event/standards-proposal-drafting/standard-proposed` and `tech:event/standards-proposal-drafting/retirement-proposed`, with the Technical cross-domain contracts and counterpart `tech:subdomain/technical-standards`. The open question "consumed events are not written" was replaced |
| 23 | `tools/operations/ai-agent-standards-approval.yaml` | New `events:` block that consumes `tech:event/ai-agent-standards-proposal/ai-agent-requirements-proposed` on `propose-review`. Open questions reworded |
| 23 | `tools/operations/backup-and-recovery-requirements-approval.yaml` | New `events:` block that consumes `tech:event/backup-and-recovery-requirements-proposal/backup-and-recovery-requirements-proposed` on `propose-assessment`. Open questions reworded |
| 23 | `tools/operations/standards-exception-and-non-conformance-handling.yaml` | Consumes `tech:event/standards-exception-advice/exception-advice-given` on `propose-assessment`. Open question reworded |
| 23 | `tools/operations/shared-vendor-contract-ownership.yaml` | Consumes `tech:event/shared-vendor-selection/shared-vendor-selected` on `record-shared-vendor-contract` (that operation's input already names `tech:subdomain/component-sourcing-build-or-buy`) |
| 23 | `tools/operations/mandatory-cross-team-change-coordination.yaml` | Consumes three events: `pt:event/mandatory-change-planning/progress-reported` on `record-team-progress`, and `tech:event/cross-team-migration-method/method-for-mandatory-change-supplied` and `tech:event/mandatory-change-tooling/change-tooling-published` on a **new command `record-method-and-tooling`**. The new command records the method and tooling against a declared change, guarantees 6 and 9, precondition 4, `ai_agent: with_person`, caller `mgmt:role/shared-services-agreement-owner`, existing codes only, and is a draft name (confirmation 17). Two `open_note`s and the open questions were updated, because the context-map rows "A declared mandatory change out, which starts the method" and "Notice that a method or tooling ... cannot be ready" now exist |
| 23 | `knowledge-catalog/contracts/mandatory-cross-team-change-coordination.md` | Source added. The output "The start of the Technical Team's method" and the input "The Technical Team cannot be ready in time" now name their context-map rows. Open questions 4 and 7 and the Links line were updated (the Technical cross-domain contracts exist now) |
| LEFT-OPEN 21 (last sentence) | `knowledge-catalog/capabilities/workplace-asset-register.md` | Stage references to `mgmt:journey/voluntary-separation` changed from stage 5 "Recovery of devices and removal of access" to stage 6 "Removal of access, then recovery of devices" (lines on sources, roles, starts when, used by, open question 3). The "device not returned" gap of `workplace-leaver-recovery` now cites stage 6, where the graph has it. Open question 3 no longer says the leaver side of Joiner and leaver setup has no specification or contract (both now cover it) |
| same | `knowledge-catalog/contracts/workplace-asset-register.md`, `knowledge-catalog/specifications/workplace-asset-register.feature`, `tools/operations/workplace-asset-register.yaml` | Same stage renumbering (stage 5 to 6 for `voluntary-separation`) |
| housekeeping | `tools/operations/joiner-and-leaver-setup.yaml` | In `record-leaver-account-closure`, the two input notes now name the existing rows (the leaver signal from Employment & separation, Human Resources 2; the hold check cleared for a leaver, from the Business Support Team) instead of saying no row carries them |

New operation, to be regenerated: `mgmt:operation/mandatory-cross-team-change-coordination/record-method-and-tooling` needs `generate_tools.py`, which writes its permission and access capability.

## Graph changes needed

| Point | Team graph | Change |
| --- | --- | --- |
| 16 | Management | The edge whose `props.basis` (graph.yaml line about 34812) reads "ontologies/management/domain-models/journey-map.md; mgmt.undecided.audit-shortfall-link-not-agreed" should cite the decision instead: "Risk & Compliance 9; Shared Operations 3; context-map row Standards to Compliance". Edge type unchanged; ids unchanged |
| 8 | Product Team, Technical | Only what The Board confirms from the proposals below. Nothing until then |

## Error codes needed

Point 16 (`lists-management.md` list 1, rows whose owning agent includes `mgmt-shared-operations`):

| Code | My verdict | Action |
| --- | --- | --- |
| `mgmt.undecided.supplier-risk-before-contract` (row 82) | Confirmed: Shared Operations 6, Conflict 22 and leftover L4 make the checks conditions of signature, and nothing is contracted meanwhile | **retire** (no contract or tool design cites it) |
| `mgmt.undecided.team-purchases-in-spend-overview` (row 97) | Confirmed: Shared Operations 8 (from Payables' records, no new duty on teams), and the Payables to Procurement row exists | **retire** (no contract or tool design cites it; the contract's open question now says so) |
| `mgmt.undecided.spend-overview-sources-not-agreed` (row 96) | Confirmed: Shared Operations 8 and the context-map row Payables to Procurement | **retire** (citations removed) |
| `mgmt.undecided.outside-provider-choice-owner` (row 76) | Confirmed: Human Resources 18, plus Strategy & Governance 8 for the outside auditor; the general case falls under `corporate-buying-sits-in-procurement` | **retire** (my citations removed; `outside-auditor-arrangement.md` already says it is no longer used). The `errors.md` row also names an open question of `mgmt:catalog/policy/corporate-buying-sits-in-procurement`; the steward should close it there |
| `mgmt.undecided.audit-shortfall-link-not-agreed` (row 93) | Confirmed for Standards: Risk & Compliance 9 and the row Standards to Compliance | **retire once `mgmt-risk-compliance` confirms** for `control-remediation-follow-up` (table and errors list). That file also uses the code for outside-audit findings (Strategy & Governance 8: Governance passes them) and for government-inquiry findings, which no decision I found settles |
| `mgmt.undecided.audit-and-control-testing-split-not-defined` (row 92) | Confirmed for Standards: Risk & Compliance 9 (certification in its own journey in Standards) | **retire once `mgmt-risk-compliance` confirms** for `control-testing` (table and two errors lists). Its own wording still names "outside financial audit or control testing", which is that domain's call |
| `mgmt.undecided.receipt-confirmation-before-payment` (row 35) | Confirmed: Shared Operations 9 and mgmt-074 (the requester confirms receipt; Payables pays only after) | **retire once `mgmt-finance-investor-relations` removes** its citations (`supplier-invoice-processing`, `team-purchase-payment`). In the cross-domain contract `procurement-to-payables-purchases-for-payment` the row already says "no longer raised here", so I changed nothing on my side |
| `bss.undecided.reporting-standard-agreement-route` (`lists-business-support.md` row 71) | Confirmed: Marketing & Analytics Enablement 10 | No change in my file: `standards-publication-and-versioning.md` already says it is no longer used. Retirement belongs to the Business Support steward |
| `bss.undecided.legal-hold-notice-handover-message` (`lists-business-support.md` row 27, my share) | Confirmed for `equipment-disposal`: Data Management & Security 14, bss-059, and the context-map row into Workplace technology & support | Citation removed in my two files. Retiring the code is for `bss-data-management-security` and needs `bss-legal` and `pt-product-development` too (they still cite it) |

Doubtful codes owned by me (list 1, "Doubtful" rows 4, 5, 23, 25, 26, 27, 28, 41, 42, 43, 60, 63, 64, 65, 69, 87, 88). I **keep all open**; the steward's reasons stand. One note: for row 27 (`purchase-need-handover-not-agreed`), rows now exist from Organizational well-being, Disputes & claims and the three Finance & Investor Relations subdomains to Procurement. The code is still needed for a need from any other domain.

Possible additional match, not in the steward's lists (for the steward to check; **I did not change files for it**): `mgmt.undecided.exception-risk-link-not-agreed`. Its meaning is "no context-map row carries [the risk of an accepted exception or an open shortfall] from Standards". The Management context map has the row Standards to Enterprise risk, "Risk of an accepted exception or an open shortfall" (decided 7 December 2026, Shared Operations 3). If the steward agrees, I retire it from `approve-exception` and `record-exception-lapse-review` and the contract in a later pass. This also corrects my earlier apply note (mgmt2-054), which said no Standards to Enterprise risk row exists.

## Context-map links implied

None new. Several of my files said rows were missing that the Management context map now has. I updated the text only: Payables to Procurement; Standards to Compliance; Business Support Team to Workplace technology & support (hold notice and check); Employment & separation to Workplace technology & support (leaver signal); Technical Team to Shared services management (declared change out, and the cannot-be-ready notice).

## Domain map

None.

## Other domains' files

Point 23: for each event I emit with no consumer, the other side is someone else's tool design. All the counterparts are named in my files.

| Event (emitted by my tool design) | Agent of the other side | Where the consumer belongs |
| --- | --- | --- |
| `mgmt:event/corporate-purchasing/purchase-passed-for-payment` | `mgmt-finance-investor-relations` | Payables: the tool design that takes a purchase for payment (`supplier-invoice-processing` or the capability that receives purchases), on `mgmt:catalog/contract/procurement-to-payables-purchases-for-payment` |
| `mgmt:event/mandatory-cross-team-change-coordination/mandatory-change-published` | `pt-management` | `pt:capability/mandatory-change-planning` (it already emits `progress-reported` on the same contract) |
| `mgmt:event/service-agreement-management/service-agreement-changed` | `bss-service-management` | Service catalog & service levels, on `shared-services-management-to-service-catalog-service-levels-service-agreements` |
| `mgmt:event/shared-vendor-contract-ownership/shared-vendor-contract-held` | `pt-finance` | Purchasing & outside services (for example `team-vendor-management` or `product-purchasing`), on `procurement-to-purchasing-outside-services-contracts-with-shared-vendors` |
| `mgmt:event/standards-exception-and-non-conformance-handling/exception-granted`, `.../exception-refused` | `pt-product-development` | Product engineering's tool design that asks for an exception, on `standards-to-product-engineering-exception-requests-and-decisions` |
| `mgmt:event/standards-publication-and-versioning/approved-standard-published`, `.../standard-retired` | `pt-product-development` | Product engineering, on `standards-to-product-engineering-approved-standards` |
| `mgmt:event/technical-standards-approval/proposal-approved`, `.../proposal-returned` | `tech-architecture-standards` | `tech:capability/standards-proposal-drafting`, on `technical-standards-to-standards-proposed-and-approved-standards` |

The Technical and Product Team events whose other side was mine are now consumed (see Changed). Their owners need do nothing more for them: `tech-architecture-standards` (5 events), `tech-delivery-practices-tooling` (1), `tech-experimentation-innovation` (1) and `pt-management` (1).

Other rows:

| Point | Agent | File | What it needs |
| --- | --- | --- | --- |
| 16 | `mgmt-risk-compliance` | `knowledge-catalog/contracts/control-testing.md`, `control-remediation-follow-up.md` and their tool designs | Confirm or reject `audit-and-control-testing-split-not-defined` and `audit-shortfall-link-not-agreed` for their side. Standards no longer uses either |
| 16 | `mgmt-finance-investor-relations` | `supplier-invoice-processing` and `team-purchase-payment` (contracts and tool designs) | Remove `receipt-confirmation-before-payment` (Shared Operations 9) |
| 15(c) | `tech-architecture-standards`, `tech-knowledge-engineering` | Technical files citing `tech.undecided.standards-consultation-before-submission` | From Standards' side, Shared Operations 2 settles the consultation: Product Teams are heard through the Technical Team's proposal, which records their comments, with no separate Standards consultation. My `technical-standards-approval` already states it. Whether that code becomes a `not-ready` for "comments not recorded" or simply goes is the Technical Team's choice |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| Point 16 | Three codes I confirmed (`audit-and-control-testing-split-not-defined`, `audit-shortfall-link-not-agreed`, `receipt-confirmation-before-payment`) are also cited by other domains. They retire only when those agents confirm |
| Point 16 | `mgmt.undecided.exception-risk-link-not-agreed` looks settled (see Error codes needed). It is not in the steward's lists, so I left it |
| Point 23 | The consumer I chose for `shared-vendor-selected` is `record-shared-vendor-contract`. Under Shared Operations 6 the selection is first assessed (supplier risk and exit plan in `supplier-risk-and-exit-planning`) before any contract. If the steward prefers the assessment as the consumer, the event moves to that tool design. A draft choice (confirmation 17) |
| Point 23 | `record-method-and-tooling` is a new operation name I chose (confirmation 17, draft). How the method and tooling reach the Product Teams is still undecided (`mgmt.undecided.mandatory-change-method-and-tooling-route` stays) |
| Point 23 | The declared change now crosses to the Technical Team on a row, but no cross-domain contract exists for that direction, so no event is emitted. A contract is the Technical or Management steward's to write |
| Point 22 | Untouched: the Standards proposals stay open until Standards approves them |
| Checks | No shell: nothing was validated. Regenerate tools and run the eight checks |

## Proposals for The Board

Everything below is **Proposal**: invented inside Shared Operations to answer points 8 and 21, and decided nowhere. Each one names what it builds on and what must be decided to adopt it. Roles named are candidates from the graph, and none is agreed.

### Point 8: edges no decision names

**Proposal 8.1 (`mgmt2-052`, mine): keep `tech:capability/shared-vendor-selection` `precedes` `mgmt:capability/vendor-sourcing-and-selection` undrawn.**
- **Basis:** Conflict 22 and open point 4 (9 December 2026). For a vendor every product depends on, the Technical Team recommends the vendor and Procurement confirms the vendor checks and contracts. Under guarantee 5 of `vendor-sourcing-and-selection`, "selects" stays the verb for the corporation's own purchases. The Technical selection therefore does not flow into Procurement's own sourcing.
- **Where it does flow:** the checks and the contract. The Technical graph already relates `shared-vendor-selection` to `mgmt:subdomain/procurement` with the role "the contract and relationship, including supplier risk and exit planning". The event is now consumed by `shared-vendor-contract-ownership`.
- **If The Board wants a typed edge:** the option with a basis is `tech:capability/shared-vendor-selection` `precedes` `mgmt:capability/supplier-risk-and-exit-planning` (Shared Operations 6: the checks come before signature). I do not recommend adding it without the Technical Team's agreement; needs agreement from `tech-architecture-standards`.
- **To adopt:** The Board confirms "keep undrawn" (recommended).

**Proposal 8.2 (`pt2-005`; the edge ends at my capability): remove `pt:capability/customer-environment-and-data-migration` `precedes` `mgmt:capability/supplier-risk-and-exit-planning`.**
- **Basis:** stage 5 of `pt:journey/team-vendor-exit` no longer uses `supplier-risk-and-exit-planning` (pt2-005). Under open point 2, a Product Team's own vendor contract needs no Procurement supplier-risk result. Shared Operations 8 sends a team vendor's risk to Enterprise risk through the team's risk report.
- **Result:** the stage order the edge rested on is gone. Procurement takes no part in a team's own vendor exit, so I see no remaining basis for it.
- **To adopt:** needs agreement from `pt-product-development`, who owns the edge's source capability; then The Board confirms.

**Proposal 8.3 (`pt2-005`; the edge touches my subdomain): `pt:capability/team-vendor-exit-planning` `relates_to` `mgmt:subdomain/procurement`.**
Two options; I recommend (a).
- (a) **Remove it.** By open point 2 and Shared Operations 8, a team's own vendor exit involves no Procurement result.
- (b) **Keep it with the role narrowed** to "where the vendor is a shared vendor: orders under the shared contract end through Procurement". This rests on the Product Teams to Procurement row: "a team orders under a shared vendor's contract through Procurement". It applies only if `team-vendor-exit-planning` covers leaving a shared vendor's service, which is for `pt-finance` to say.
- **Not mine:** the `relates_to` `mgmt:subdomain/enterprise-risk` edge belongs to `mgmt-risk-compliance` to keep or not; Shared Operations 8 supports keeping it.
- **To adopt:** `pt-finance` agrees on (a) or (b), then The Board confirms.

**Proposal 8.4 (`pt2-051`): no view from Shared Operations.** `outside-service-contracting` `precedes` `customer-environment-and-data-migration` joins two Product Team capabilities; no Procurement capability is involved. It is for `pt-product-development` and `pt-finance`.

### Point 21: operations left undesigned (`mgmt2-051`)

All of these are to be written into tool designs (and, where a guarantee is missing, the contract) only after The Board confirms. Operation names are draft names.

**21(a) The Technical Team's notice that it cannot be ready for a mandatory change.**
- **Basis:** the row now exists: Technical Team to Shared services management, "Notice that a method or tooling for a mandatory change cannot be ready by the fixed date". Guarantee 10 of `mandatory-cross-team-change-coordination` (Team Management 14, Technical; tech-078).
- **Proposal:** two commands in `mandatory-cross-team-change-coordination.yaml`.
  1. `record-readiness-notice`: input "The Technical Team cannot be ready in time" from `tech:subdomain/technology-portability-migration-methods` or `tech:subdomain/ci-cd-practices-pipeline-tooling`; `ai_agent: with_person`; caller `mgmt:role/shared-services-agreement-owner`; guarantee 10.
  2. `record-what-gives-way`: `ai_agent: none`; caller the same role; the outcome goes to the Product Teams on the existing two-way row, and to the Technical Team.
- **Options for what "gives way":**
  - (A) moving the fixed date, unless the date comes from a legal obligation (Risk & Compliance other 19);
  - (B) narrowing the change's scope;
  - (C) teams proceed with their own method or proof (Delivery Practices & Tooling 6 already accepts a team's own proof).
  - I recommend allowing A, B or C, chosen by Management Team consensus as the declaration was (Shared Operations 4), and never A for a legal-obligation date.
- **Codes:** until the meaning is decided, `record-what-gives-way` raises a new `mgmt.undecided.what-gives-way-not-defined` (to be defined if adopted).
- **Events:** none until a cross-domain contract is written for the row.
- **To decide:** which of A, B or C are allowed, and that it is a Management Team consensus decision.

**21(b) Who may ask for, and who authorises, a use of break-glass access.**
- **Basis:** `break-glass-access-custody` (mode human-only); Shared Operations 14 (custody in Workplace technology & support).
- **Proposal:** a two-person rule.
  - **Who may ask:** the team that depends on the account, through its holder of the membership or responsibilities role. For a corporate system, the owning function (Shared Operations 12).
  - **Who authorises:** a holder of a different role from the requester. For a team's account, by the team's consensus or a role it names. For a corporate system, the owning function's role holder. The Workplace technology administrator carries out the use but never authorises their own request.
  - **Operations:** `request-emergency-access-use` (command, `ai_agent: none`) and `approve-emergency-access-use` (command, `ai_agent: none`, approval before effect, approver not the requester). `record-emergency-access-use` then requires the approval, and `mgmt.undecided.emergency-access-request-and-authorisation` is retired.
- **To decide:** the two-person rule, and the role question (park in Management open question 13 until roles are agreed). Needs agreement from `bss-data-management-security` (Identity & access management, privileged access).

**21(c) Exiting or escalating with a corporate vendor.**
- **Basis:** Shared Operations 5 covers vendors every product depends on (Management Team consensus after Enterprise risk checks the continuity plan); Shared Operations 7 covers what the corporation or several teams use. Nothing covers a vendor only one Management subdomain uses.
- **Proposal:** in `corporate-vendor-management.yaml`:
  - `record-vendor-escalation` (command, `with_person`, Corporate buyer): records a performance or contract issue raised with the vendor and its outcome.
  - `propose-vendor-exit` (command, `with_person`): prepares the exit and the data return.
  - `record-vendor-exit` (command, `ai_agent: none`).
- **Options for who decides an exit:** (A) the subdomain that has the need, with the Corporate buyer, for a vendor only it uses; (B) Management Team consensus, as in Shared Operations 5, for any vendor the corporation or more than one team uses. I recommend A for single-subdomain vendors and B otherwise; no new gate on Product Teams. The data return keeps `mgmt.undecided.vendor-exit-data-return` until decided.
- **To decide:** A/B and the threshold between them (follows Shared Operations 7's "corporation or more than one team").

**21(d) Handing contract facts to Disputes & claims.**
- **Basis:** `shared-vendor-contract-ownership` and `corporate-vendor-management` hold the contracts; the code `mgmt.undecided.vendor-issue-to-claim-handover`; Risk & Compliance 13 and 14 place disputes in Disputes & claims.
- **Proposal:** a command `hand-over-contract-facts` (`with_person`, Corporate buyer) in both tool designs. It hands the contract, its terms and the record of the issue to `mgmt:subdomain/disputes-claims` when a vendor issue becomes a claim. Procurement decides nothing about the claim.
- **What it needs:** a new Management context-map row, Procurement to Disputes & claims, "Contract facts for a vendor claim". Then the code retires.
- **To decide:** the row; needs agreement from `mgmt-risk-compliance`.

**21(e) Recovering a leaver's device, and a device not returned.**
- **Basis:** Shared Operations 14 (no device wiped until the legal hold check clears); Shared Operations other 18 (a return stands on the role holder's confirmation); the stage 6 gap of `mgmt:journey/workplace-leaver-recovery`.
- **Proposal:** in `device-provisioning-and-lifecycle.yaml`:
  - `record-device-recovery` (command, `with_person`, Workplace technology administrator or Workplace support agent). It confirms receipt and updates the workplace asset register, and wipes nothing until the hold check clears.
  - `record-device-not-returned` (command, `ai_agent: none`). It records the device as not returned and tells Employment & separation, who decides any step with the person. A remote lock may follow at once, as access is revoked at once (Shared Operations 14). A remote wipe only after the hold check clears.
- **What I do not propose:** a number of reminders or days; that is policy content.
- **To decide:** who decides what follows a device that is not returned (Employment & separation is my recommendation), and whether a remote wipe is allowed after the hold clears. Needs agreement from `mgmt-human-resources` and `bss-data-management-security`.

**21(f) First service agreements, renewals, and re-alignment when a service standard changes.**
- **Basis:** Shared Operations 10 (Technical Team services under agreements as Business Support's are; the providing team drafts service levels and is a party); Shared Operations 11; the rows Business Support Team and Technical Team to Shared services management ("Service agreements", two-way); Standards to Shared services management ("Service standards").
- **Proposal:** in `service-agreement-management.yaml`:
  - `propose-service-agreement` (command, `with_person`, Shared services agreement owner): takes the providing team's drafted service levels.
  - `record-service-agreement` (command, `ai_agent: none`): records an agreement both parties have agreed. The providing team agrees by its own consensus; no approval gate on a Product Team.
  - `record-agreement-renewal` (same shape).
  - `propose-agreement-realignment`: triggered when a service standard changes in Standards. It proposes the change to the providing team, which adopts or declines it by consensus as for review improvements (Shared Operations 11).
- **Events:** emit to Business Support on the existing contract. For the Technical Team, only once a cross-domain contract exists for its row; Packaging & dissemination is the single contact point.
- **To decide:** renewal on a fixed term or on review only (no figure proposed), and whether a changed service standard binds an agreement at once or at renewal. Needs agreement from `bss-service-management` and `tech-experimentation-innovation`.

**21(g) The secondary-mode confirmation in `record-leaver-account-closure`.**
- **Basis:** Shared Operations 15 (a person confirms each irreversible or outward effect).
- **Proposal:** an `approval` block on `record-leaver-account-closure`: approver `mgmt:role/workplace-technology-administrator`, moment `before_effect`, what is approved "that the leaver's accounts are closed, after revocation, preservation and the cleared hold check". Closing an account cannot be undone.
- **To decide:** that account closure counts as irreversible under Shared Operations 15.
