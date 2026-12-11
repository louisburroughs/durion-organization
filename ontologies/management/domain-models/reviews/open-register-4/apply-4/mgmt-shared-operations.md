# Apply 4, Step 1: mgmt-shared-operations

Domain: Shared Operations (Standards, Shared services management, Workplace technology & support, Procurement). Everything changed is `status: draft`. Nothing committed. No checks run (the main session runs them after Step 2).

## Changed

Catalog paths are under `ontologies/management/knowledge-catalog/`, tool designs under `ontologies/management/tools/operations/`.

**Corporate purchasing (mgmt4-037, mgmt4-038, mgmt4-044, P-05)**
- `contracts/corporate-purchasing.md`: the "limit for outside buying" input now says the team limits (P-31) never bind a purchase for the corporation and P-39 governs. A note under precondition 4 defines a purchase for the corporation: one charged to the corporate lines of the annual budget the board approved (P-39). A purchase the Management Team makes as a team, for its own working needs and from its own team budget, is bound by P-31 like any team's. Added the mgmt4-044 sentence: the budget is operating-budget-planning's annual budget, including corporate capital spending, and the 5% is of its total. Error row `mgmt.undecided.outside-buying-limit-not-defined` removed. Open question 2 settled (mgmt4-038): this approval sits beside the recorded capital decision. The capital decision allows the spending; this approval accepts the order and the supplier. Source added.
- `corporate-purchasing.yaml`: the limit input and its code are removed from `propose-purchase-order` and `approve-purchase-order`. `approve-purchase-order` is now `open: false`, with the mgmt4-038 note.
- `capabilities/corporate-purchasing.md`: two settled exceptions added (mgmt4-037 and 038). The unsettled limit bullet is removed. Open questions 1 and 5 are marked decided. The rules line and sources are updated.
- `specifications/corporate-purchasing.feature`: 3 scenarios added. The team limit does not apply to a corporate purchase. The Management Team's own team purchase is bound by the team limit. The buyer's approval stays beside the capital decision.

**Service agreements (mgmt4-036 A, P-06, mgmt4-053)**
- `contracts/service-agreement-management.md`:
  - Guarantee 9 reworded to mgmt4-036 A. The E-2 route does not apply. A Coaching & Advice member helps (K-01), then E-1 applies (the CEO or the CTO, whose answer is direction), then The Board. Roles are not settled.
  - Guarantee 14 names the event `mgmt:event/service-agreement-management/agreement-realigned`.
  - New guarantee 15 (P-06): if the review is missed, the agreement carries on unchanged for up to 3 months while the review is held. It then renews for 12 months from the end of the original term, and the missed review is recorded.
  - The disagreement error row is reworded. A new error row uses `mgmt.not-ready.service-performance-review-not-held`.
  - Open questions 2, 4 and 6 are updated. Source added.
- `service-agreement-management.yaml`:
  - `record-agreement-renewal` gets the P-06 note, a new output, guarantee 15 and the new code.
  - `record-agreed-change` and `record-agreement-realignment` get updated open notes.
  - New `emits` of `agreement-realigned`, with `cross_domain_contract` = the capability contract and `counterpart` = `mgmt:subdomain/shared-services-management`.
- `capabilities/service-agreement-management.md`: exceptions and open questions 2 and 7 updated; source added.
- `specifications/service-agreement-management.feature`: the disagreement scenario is rewritten. Two scenarios added: a realignment passed on as an event, and a missed review gives a short extension, not a lapse.
- `service-standards-alignment.yaml`: `check-realigned-agreement` is now `open: false` and consumes `agreement-realigned`. In `contracts/service-standards-alignment.md`, open question 6 is decided (mgmt4-053, keeping `precedes`) and a source is added.

**Workplace asset register (P-05 overdue devices)**
- `contracts/workplace-asset-register.md`:
  - Guarantee 9: a device still pending after at most 30 calendar days is flagged overdue. Employment & separation is asked again for its decision, and the request carries only the device id and the overdue flag. The device stays locked remotely. The 30 days is an internal figure, not checked against law.
  - New output row to Employment & separation.
  - Open question 1 updated: deducting a device's cost from pay depends on the state's wage law; evidence item mgmt4-077 is still open (E-03).
  - Source added.
- `workplace-asset-register.yaml`: new operation `mgmt:operation/workplace-asset-register/request-overdue-device-decision`. It is a command, run unattended, called by the workplace technology administrator. It uses preconditions [2] and guarantees [5, 8, 9] and is marked open, with no event yet. `record-device-asset-status` gets an updated open note.
- `capabilities/workplace-asset-register.md` and `specifications/workplace-asset-register.feature`: updated, with one scenario added (overdue after 30 days, decision asked for again).
- `contracts/workplace-technology-support-to-employment-separation-device-not-returned.md`: new Exposed row for the renewed request (no event id yet). Open question 2 decided. Source added.

**Break-glass custody (pt4-039, mgmt4-018, mgmt4-056 row 2, R-06)**
- `break-glass-access-custody.yaml`:
  - The request input is split into four conditional inputs: one each from `pt:`, `bss:` and `tech:subdomain/responsibilities-tmlus`, and "open" for Management and corporate systems.
  - New query `list-held-critical-accounts`, output to `mgmt:subdomain/enterprise-risk`. It lists which critical accounts are held, never the credentials. `personal_data: false` is a Proposal, and `ai_agent` is none.
  - It consumes `pt:event/responsibility-allocation/emergency-access-requested`.
- `contracts/break-glass-access-custody.md`: new output row to Enterprise risk and an updated record-of-use row. Links list the three new contracts. Open question 5 updated. Source added.
- `specifications/break-glass-access-custody.feature`: 2 scenarios added (a team's request arrives from its Responsibilities & TMLUs; Enterprise risk sees which accounts are held, never the credentials).
- **Created** 3 cross-domain contracts (draft): `contracts/workplace-technology-support-to-pt-responsibilities-tmlus-emergency-access.md`, `contracts/workplace-technology-support-to-bss-responsibilities-tmlus-emergency-access.md` and `contracts/workplace-technology-support-to-tech-responsibilities-tmlus-emergency-access.md`. They reuse the existing break-glass error codes.

**Backup and recovery requirements (mgmt4-056 row 1 A)**
- `contracts/backup-and-recovery-requirements-approval.md`: approved requirements now go to Enterprise risk for the corporate continuity plan. Error row `mgmt.undecided.continuity-input-link-not-agreed` removed. Open question 7 decided. Source added.
- `backup-and-recovery-requirements-approval.yaml`: the output is split (Enterprise risk, plus open), guarantees [3, 4], code removed.
- `capabilities/backup-and-recovery-requirements-approval.md` and `specifications/backup-and-recovery-requirements-approval.feature`: updated, with 1 scenario added.

**Shared vendors (P-16, bss4-070, C13)**
- `contracts/shared-vendor-contract-ownership.md`: new guarantee 16. A service used across teams goes on Procurement's list. It is added once a second team uses, or asks for, the same kind of service. The first team's own account stays its own, within P-07. The list output row and open question 7 are updated.
- `shared-vendor-contract-ownership.yaml`: new operation `record-shared-vendor-listing`. It is a command, with a person, called by the corporate buyer. Its output is the list, to `pt:subdomain/purchasing-outside-services`. Guarantees [9, 11, 16], no errors. The publish operation gets a note and guarantee 16.
- `capabilities/shared-vendor-contract-ownership.md` and `specifications/shared-vendor-contract-ownership.feature`: updated, with 2 scenarios added.

**Standards**
- `capabilities/technical-standards-approval.md`:
  - Open question 12 now records the inputs to mgmt4-059: Data Management & Security has no objection, with two conditions, and the Compliance check found no condition. The CTO's agreement and the Management Team's consensus are not recorded, and tech4-025 is still pending.
  - New open question 13 (tech4-065): the guide 8 lines stay Proposed until Standards approves them with the CTO.

**Mandatory cross-team change (tech4-059, tech4-060 part 2, tech4-073 link 1 A)**
- `mandatory-cross-team-change-coordination.yaml`:
  - `publish-mandatory-change` has a new output to `tech:subdomain/ci-cd-practices-pipeline-tooling`: a declared change starts the tooling work.
  - `record-readiness-notice` cites `tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-shared-services-management-late-tooling-notice` (no events yet).
  - `record-what-gives-way` gets a note.
- `contracts/mandatory-cross-team-change-coordination.md`: new output row. Open question 4 updated: the method reaches Product Teams directly (tech4-073 link 1 A), and the tooling route is still open. The late-notice contract is added to Links. Source added.

**W row mgmt4-002 (descriptions)**
- `ontologies/management/tools/permissions.yaml`: wrote descriptions for all 25 of my capabilities' TODO permissions and set `described: true`.
- `ontologies/management/tools/access-capabilities.yaml`: wrote labels and descriptions for 10 of my capabilities' TODO bundles and set `described: true`. I gave each a job-shaped id so the next generator run cannot produce a duplicate:
  - `corporate-vendor-issues-and-exit`
  - `leaver-device-recovery`
  - `joiner-licence-and-leaver-access`
  - `mandatory-change-readiness`
  - `leaver-licence-release`
  - `service-agreement-recording`
  - `realigned-agreement-checking`
  - `standards-exception-lapse-review`
  - `dependent-vendor-return`
  - `support-effect-approval`

  Nothing else cited the old ids.
- Left as TODO on purpose: the bundles for `break-glass-access-custody`, `workplace-asset-register` and `shared-vendor-contract-ownership`. Their new operations have no permission until `generate_tools.py` runs, and a described bundle would freeze their permission lists. Describe them after the run.

## Graph changes needed

- Three `Document` nodes, `status: draft`, each with `documented_by` edges from its two subdomains and from `mgmt:capability/break-glass-access-custody`, as for `mgmt:contract/enterprise-risk-to-bss-project-management-team-risk-report`:
  - `mgmt:contract/workplace-technology-support-to-pt-responsibilities-tmlus-emergency-access` (from `pt:subdomain/responsibilities-tmlus` and `mgmt:subdomain/workplace-technology-support`)
  - `mgmt:contract/workplace-technology-support-to-bss-responsibilities-tmlus-emergency-access` (from `bss:subdomain/responsibilities-tmlus` and `mgmt:subdomain/workplace-technology-support`)
  - `mgmt:contract/workplace-technology-support-to-tech-responsibilities-tmlus-emergency-access` (from `tech:subdomain/responsibilities-tmlus` and `mgmt:subdomain/workplace-technology-support`)
- No role nodes needed.
- No edge change for mgmt4-053: `service-agreement-management` keeps `precedes` `service-standards-alignment`.

## Error codes needed

- **Add** `mgmt.not-ready.service-performance-review-not-held`. Meaning: the fixed term ended without the service performance review. The agreement carries on unchanged for up to 3 months while the review is held, and the missed review is recorded (P-06). Raised by `service-agreement-management` (`record-agreement-renewal`).
- **Reword** `mgmt.undecided.service-agreement-disagreement`: the route is now decided (mgmt4-036 A: Coaching & Advice help, then the CEO or the CTO as direction, then The Board). Rename it to a `mgmt.conflict.*` code, or narrow it to "roles on the route not settled". The steward chooses which; my files still cite the current code.
- **Retire** `mgmt.undecided.continuity-input-link-not-agreed` once the three continuity rows (below) are drawn. I removed it from my files. First check `corporate-continuity-planning` (mgmt-risk-compliance) for other citers.
- **Narrow "Raised by"** of `mgmt.undecided.outside-buying-limit-not-defined`. It is no longer raised by `corporate-purchasing`. Do not retire it: `team-purchase-payment` and Product Team files still cite it.

## Context-map links implied

1. Management internal, Standards → Enterprise risk: "Approved backup and recovery requirements, for the corporate continuity plan" (mgmt4-056 row 1 A). New row.
2. Management internal, Workplace technology & support → Enterprise risk: "Which critical accounts are held for emergency access (never the credentials), for continuity planning" (row 2). New row.
3. Product Team SRE → Management Enterprise risk: recovery test results (row 3). Both maps; the Product Team's side is pt-product-development's.
4. Workplace technology & support (Management) → Reusable frameworks & components (Technical), one-way: "Corporate adoption of a recommended item, recorded in the register (R-28)". Both maps. The agent shown as taking part should be `tech-architecture-standards` (mgmt4-055, C23).
5. Shared services management (Management) ↔ CI/CD practices & pipeline tooling (Technical): widen to two-way, "Declared mandatory change starts tooling work / late-tooling notice" (tech4-059, tech4-060 part 2). Both maps.
6. Responsibilities & TMLUs (Product, Business Support and Technical Teams) → Workplace technology & support (Management): "Request to use emergency access to a critical account". Check that each team's row exists in both maps; add any that is missing (pt4-039, mgmt4-018).
7. Workplace technology & support ↔ Employment & separation: the existing two-way row carries the renewed overdue-device request. No new row.

## Other domains' files

- **mgmt-human-resources**: in `tools/operations/offboarding.yaml` (or wherever the not-returned decision sits), consume the renewed overdue-device request, and name an event id for it so I can add the `emits`.
- **pt-management** (owner of `pt:subdomain/responsibilities-tmlus`): add an operation that emits `pt:event/responsibility-allocation/emergency-access-requested`, with `cross_domain_contract` = `mgmt:catalog/contract/workplace-technology-support-to-pt-responsibilities-tmlus-emergency-access`.
- **bss-team-management** and **tech-team-management**: name your request events and emit them against the new bss and tech contracts. I will then add the `consumes`.
- **mgmt-risk-compliance**:
  - The inputs of `contracts/corporate-continuity-planning.md` should name rows 1 to 3.
  - Consume the output of `list-held-critical-accounts`.
  - Remove `mgmt.undecided.continuity-input-link-not-agreed` from your files.
- **mgmt-finance-investor-relations**: please confirm the combined mgmt4-037 wording ("for its own working needs and from its own team budget") in `contracts/corporate-purchasing.md`. The mgmt4-044 policy wording itself is in your files and Team Management's.
- **bss-service-management**: reword the disagreement exception in `service-catalog-publication` to mgmt4-036 A.
- **tech-architecture-standards**: the register input for a corporate adoption is already there (mgmt4-055). The administrator calls your `record-adoption` directly. No change in my files.
- **bss-procurement-advisory**: `sourcing-options-advice` already reads P-16. No change asked.

## W rows done and not done

- **mgmt4-018** (break-glass request inputs per team): done in my files. The bss and tech event ids are still needed.
- **mgmt4-002** (TODO descriptions): done for 25 permissions and 10 bundles. Three bundles wait for `generate_tools.py` (see Changed).
- **mgmt4-003** (Management events nobody consumes): partly done. `agreement-realigned` is now consumed; I did not review my other emitted events.
- **mgmt4-001** (retest the competency questions that cite retired codes): not done. Codes I removed from my files are still cited in `domain-models/competency-questions.md` and the older review notes.

## Open points

- Where the Management Team's own team purchase is placed (mgmt4-037): which capability or subdomain records it is not recorded.
- The contract template does not define events inside one domain. `agreement-realigned` uses the capability contract as its `cross_domain_contract`, and the steward should confirm that.
- Rows 1 and 2 to Enterprise risk have no contract: both are inside Management, so a cross-domain contract may not be needed. Confirm.
- Bss and tech request event ids are not named.
- Whether the record of an emergency-access use goes back to the requesting team as an event.
- Whether the overdue-device request repeats after the first renewal; P-05 gives no interval.
- The `personal_data: false` flag on `list-held-critical-accounts` is a Proposal, for Data Management & Security to review.
- How a second team's use of a service reaches Procurement, and whether the shared-vendor list is also published to Business Support and the Technical Team. P-16 names neither.
- The tooling route to Product Teams for a mandatory change (tech4-073 settles only the method).
- mgmt4-059 is not settled. Standards' decision still needs the CTO's agreement, the Management Team's consensus and tech4-025.
- mgmt4-058, pair 6: confirmed from my side. The cartographer draws the diagram.
- A future operation added to a capability whose bundle is described will create a second bundle under the capability's own id. That is the generator's behaviour, and it is why I renamed the bundles.
