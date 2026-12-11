# Apply 3: pt-product-development (Product Team, Product Development)

Third open register, Step 1. Only this domain's own files were changed (Product design & UX, Product engineering, DevOps, SRE). All changes are `status: draft`. The checks were not run from this pass because the agent had no shell. The main session should run `validate_catalog.py`, `validate_tools.py` and `generate_tools.py`. No escalation wording ("to Governance", "to The Board") was found in this domain's files, so E-0 to E-3 needed no change here.

## Changed

All paths are under `/home/user/durion-organization/ontologies/product-team/`.

- **Sandbox environment provisioning** (pt3-034, tech3-034). The contract gets guarantee 7: a Technical Team validation run from Generalization & validation may use the team's sandbox if the team chooses. It is not a gate. Open question 4 is partly settled. The tool design `issue-sandbox` gets a conditional input and output with `tech:subdomain/generalization-validation`. The capability entry gets a new exception. `pt.undecided.sandbox-use-outside-the-team` is narrowed.
  - Files: `knowledge-catalog/contracts/sandbox-environment-provisioning.md`, `tools/operations/sandbox-environment-provisioning.yaml`, `knowledge-catalog/capabilities/sandbox-environment-provisioning.md`.
- **Capacity and cost planning** (pt3-047). Tracked cost is read from the providers' own figures, and reconciliation sits in Team budget & P&L (new guarantee 4). The row for `pt.undecided.capacity-cost-tracking-source-undefined` was removed from the contract and the tool design. Open question 3 is settled. The entry and the specification header were updated.
- **Production infrastructure operation** (P-54, pt3-047).
  - Guarantee 9 now says when the hand-over overlap ends: after one full on-call rotation carried alone by the receiving team, and at the latest 30 days after the hand-over is confirmed. Removal of the handing-over members' access is then requested.
  - New guarantee 10: automatic adjustment inside approved limits needs no approval. The `pt.undecided.production-change-approval-scope` row was removed.
  - The row for `pt.undecided.production-access-and-accounts-on-product-transfer` was narrowed.
  - The tool design `propose-production-change` now cites guarantees [1,6,10], with no errors and `open: false`.
  - The entry was updated.
- **On-call and operating procedures** (P-54). Guarantee 6 and open question 1 now state the end of the overlap.
- **Customer environment and data migration** (pt3-047).
  - New guarantee 8: a failed or declined migration is rolled back, nothing goes live, and the next step with the customer sits in Customer onboarding & education.
  - `pt.undecided.failed-migration-or-unaccepted-setup` is narrowed to how long an unaccepted environment is kept.
  - The tool design's propose and decline operations were updated.
- **Customer environment closure** (pt3-047). New guarantee 6: the customer's own user accounts are closed here in DevOps. Identity & access management covers Durion people's access only. `pt.undecided.customer-access-closure-scope` was removed from the contract and the tool design. The entry and the specification header were updated.
- **Customer integration building** (pt3-047). New guarantee 8: an integration that cannot be built or is not accepted changes nothing in production, and it is reported to Customer onboarding & education. `pt.undecided.integration-unbuildable-or-unaccepted` was removed from the contract and the tool design. The entry and the specification header were updated.
- **Customer data loss handling** (pt3-047). New guarantee 7: if a security cause is found, the case moves to Incident response with Security operations, and the first report already sent stands. `pt.undecided.data-loss-security-cause-handling` was removed. The tool design `record-data-loss` is `open: false`.
- **Incident response** (pt3-047 A5 option (a), P-23, pt3-037).
  - New output: "A containment step taken at once".
  - Guarantee 8 is extended: binding decisions stop prevailing once the emergency is closed.
  - New guarantee 9 holds the A5 containment wording.
  - Guarantee 3 cites the row SRE to Consensus decisions & escalation.
  - The rows for `pt.undecided.containment-decision-side` and `pt.undecided.incident-referral-handover-not-agreed` were removed.
  - Three scenarios were added to `incident-response.feature`.
  - The tool designs `record-incident-handling`, `request-security-incident-handling` and `hand-over-incident-for-referral` were updated.
  - The entry was updated.
- **Release planning and rollback** (P-32, R-26, R-34). Guarantee 10 now covers the quarterly delivery-risk report:
  - it is sent within 15 working days of the quarter's end, by the Work coordinator;
  - it lists delivery risk;
  - it is never a gate.

  `pt.undecided.delivery-risk-content` was removed from the contract and from the tool design `issue-periodic-delivery-risk-input`. Open question 2 in `release-deployment.md` was updated.
- **Production AI agent oversight** (R-35, P-32, R-26).
  - New precondition 7: outside a security incident, the Product engineer agrees an agent's return after a halt.
  - New guarantee 12. Guarantee 11 is extended with P-32.
  - The `pt.undecided.agent-return-to-service-approver` row was replaced by a row for `pt.not-ready.agent-control-change-not-approved`.
  - `pt.undecided.agent-risk-report-content` is narrowed to the event report.
  - In the tool design, `approve-agent-control-change` is `open: false`, and `issue-agent-risk-report` adds `pt:role/work-coordinator` as a caller.
  - The cross-domain contract `sre-to-enterprise-risk-risk-from-own-ai-agents.md` was narrowed to match.
- **Shipped component inventory** (pt3-047, R-28).
  - The Product engineer records adoptions in the Technical register.
  - New guarantee 6: licence advice is optional and never a gate. The inventory shows "no licence advice on record".
  - A new scenario was added.
  - The rows for `pt.undecided.shipped-component-inventory-handover-not-agreed` and `pt.undecided.licence-advice-before-shipping` were removed from the contract and the tool design.
  - The entry was updated.
- **Go-live readiness check** (R-35). The Delivery engineer (`pt:role/delivery-engineer`), not the role that ran the check, approves the go-live. This replaces the earlier Proposal that the Site reliability engineer approves.
  - Contract: input, output, precondition 4, the error row's next step and open question 1.
  - Capability entry: Roles, the "not settled" list and open question 1.
  - Specification: header and scenario 2.
  - Tool design: rewritten. The approver role on propose, approve and decline is now the Delivery engineer.
- **Automated testing.** No change. It already uses `pt.not-permitted.production-data-in-development-store`.

## Graph changes needed

- Add `pt:role/delivery-engineer` `relates_to` `pt:capability/go-live-readiness-check` (R-35, approver).
- Add `pt:role/product-engineer` `relates_to` `pt:capability/production-ai-agent-oversight` (R-35, agrees an agent's return). Name the Product engineer on stage 5 of `pt:journey/ai-agent-misbehaviour` and clear that stage's gap.
- Add `pt:role/work-coordinator` `relates_to` `pt:capability/production-ai-agent-oversight` and `pt:capability/release-planning-and-rollback` (R-26, sends the periodic risk input).
- Clear the gaps now settled:
  - stage 2 of `pt:journey/security-incident-product-side` (containment, A5);
  - stage 6 of `pt:journey/customer-onboarding` (failed or unaccepted integration and migration).

  Check that the wording of each gap matches before removing it.
- `pt:journey/price-and-plan-change` stage 6 (pt3-020): remove `pt:role/delivery-engineer` and rename the stage to "Hand-over of agreed prices and plans for configuration in central billing". The Board confirms this.
- `pt:capability/api-documentation` (pt3-043.4, a pt-product-ontology capability): set `mode_reason` to "generated from the implementation metadata and checked against the contracts".
- Possible: Access revocation on stage 4 of `pt:journey/customer-environment-closure` covers Durion people only. The customer's accounts close in Customer environment closure itself. Check this against the stage.

## Error codes needed

- **Retire** (nothing in this domain's contracts or tool designs cites them any more):
  - `pt.undecided.capacity-cost-tracking-source-undefined`
  - `pt.undecided.production-change-approval-scope`
  - `pt.undecided.customer-access-closure-scope`
  - `pt.undecided.data-loss-security-cause-handling`
  - `pt.undecided.integration-unbuildable-or-unaccepted`: competency question `pt-envsetup-03` in `domain-models/competency-questions.md` still cites it.
  - `pt.undecided.licence-advice-before-shipping`
  - `pt.undecided.shipped-component-inventory-handover-not-agreed`
  - `pt.undecided.test-data-from-customer-or-production`: replaced by `pt.not-permitted.production-data-in-development-store`.
  - `pt.undecided.containment-decision-side`
  - `pt.undecided.incident-referral-handover-not-agreed`: only once the row SRE to Consensus decisions & escalation is drawn.
  - `pt.undecided.agent-return-to-service-approver`
  - `pt.undecided.delivery-risk-content`: the retired contract `devops-to-enterprise-risk-delivery-risk.md` still cites it and is kept as history.
- **Narrow** (meaning in errors.md):
  - `pt.undecided.sandbox-use-outside-the-team`: anything beyond a Technical Team validation run the team chooses to host.
  - `pt.undecided.failed-migration-or-unaccepted-setup`: how long an unaccepted environment is kept.
  - `pt.undecided.production-access-and-accounts-on-product-transfer`: which team's Delivery engineer approves, and the provider accounts.
  - `pt.undecided.agent-risk-report-content`: the content of the event report only.
- **Add:** none. `pt.not-ready.agent-control-change-not-approved` is cited for precondition 7 of Production AI agent oversight. If errors.md does not define it, add it with this meaning: "an agent's return to service outside a security incident has not been agreed by the Product engineer".

## Context-map links implied

- Product Team map: SRE to Consensus decisions & escalation, labelled "an incident referred for a binding decision during an emergency" (pt3-047, pt3-037). Both subdomains are in the Product Team.
- Product Team and Technical Team maps (two-way): SRE and Generalization & validation, labelled "a validation run the team chooses to host in its sandbox, and its outcome" (tech3-034).
- Product Team map: Purchasing & outside services to DevOps (one-way), labelled "the decision to leave the vendor (the approved vendor exit plan)" (pt3-032).
- Product Team map, line 373: widen "Product engineering | technical standards" to a two-way intake request (tech3-032). The Technical Team map mirrors it.
- Product Team map: SRE to Customer onboarding & education, labelled "a failed or declined migration or integration, for the next step with the customer". Check whether an existing row already carries it.
- Shipped component inventory to the Technical register (Product engineering to the Technical Team's register subdomain), labelled "component adoptions recorded" (R-28). Confirm the subdomain name in the Technical map.

## Other domains' files

- **pt-product-ontology:**
  - pt3-043.4: `pt.undecided.api-documentation-differs-from-contract` and the `api-documentation` mode_reason.
  - pt3-043.7: `pt.undecided.permissions-record-route-to-product-engineering`.
  - pt3-043.8: `pt.undecided.pipeline-regeneration-handover-not-agreed`, row DevOps to Contracts & MCP tool catalog.
  - pt3-043.12: `pt.undecided.stories-and-specifications-link`, row Catalog stewardship & change control to Product engineering.
- **pt-management:** the operation `record-management-answer` and the event for the emergency referral. Also a cross-domain contract SRE to Consensus decisions & escalation, written as `customer-support-to-sre-reported-incidents` is.
- **bss-data-management-security:** open question 2 of the cross-domain contract `security-operations-incident-response-to-sre-incident-handling` should match A5 option (a): the team contains at once, and Security operations decides containment and recovery once it takes part.
- **mgmt-risk-compliance:** mgmt3-046 (SRE recovery-results row) is a Management code.
- **Product Team `domain-models/competency-questions.md`:** `pt-envsetup-03` and any other question that cites the retired codes above (owned by the steward).

## Collisions with points to confirm

- **R-26 and the event report.** R-26 says the Work coordinator sends the periodic risk input. The current design has SRE issuing the *event* report on an AI agent's misbehaviour. It is unclear whether R-26 covers the event report too. Applied to the periodic input only.
- **R-35 and the go-live approver.** R-35 names the Delivery engineer as the approver. This replaces the earlier Proposal (Site reliability engineer) recorded in open register 2, pt2-041.
- **pt3-020.** The stage removal and rename need The Board's confirmation before the graph changes.
- **A5.** Applied as option (a), as confirmed.

## Open points

- **P-53:** the disposal method, including deletion from backups, names no capability. It is probably Customer environment closure or Backup and restore operation. Not applied.
- **P-33:** the 4-hour rule for a stopped service names no capability (Incident response or Billing integration operation). Not applied.
- **Retention of an unaccepted environment:** no period is decided. The narrowed code stays.
- **Customer access at environment setup:** `pt.undecided.customer-access-on-environment-setup` is not settled by the register. It is listed in the contract for the steward.
- **pt3-033:** an optional input on Architecture and framework selection, "links to the domain decision records the choice rests on", from Domain modeling & context mapping. FINAL-SET names pt-product-ontology as the owner, but the capability sits in Product engineering. Not written; to be agreed with pt-product-ontology.
- **R-28:** recording adoptions is an operation of the Technical register (Technical Team). This domain's side only sends them.
- **Scenarios:** none yet for several new guarantees (production infrastructure 10, customer environment and data migration 8, customer environment closure 6, customer integration building 8, customer data loss handling 7, production AI agent oversight 12, sandbox environment provisioning 7).
- **bss3-032:** a register error in a Business Support item. This domain does not decide it; park it in the Business Support domain map.
- **Checks:** not run in this pass. Run `validate_catalog.py`, `validate_tools.py` and `generate_tools.py`.
