# Round 6 follow-up: steward's record

Sections carried out: Error codes, Glossary, Graph edges, Tool designs. Source parts are named in the FOLLOW-UP.md headings. Rule used for retiring a code: no live contract line and no tool design `errors` list still cites it (mgmt-099 rule).

## Done

Error codes
- business-support errors.md: `bss.undecided.ip-registration-before-assignment` retired (bss-legal-b, bss-legal-a). Its replacement code is still open.
- management errors.md: `mgmt.undecided.billing-configuration-split-with-team-plan-setup` retired (mgmt-finance-investor-relations-a).
- management errors.md: `mgmt.undecided.pricing-limit-check-at-configuration` retired (mgmt-finance-investor-relations-a).
- business-support errors.md: `bss.undecided.classification-scheme-not-defined` meaning reworded to "no criteria for the classes are recorded" (bss-data-management-security-a).
- business-support errors.md: `bss.not-ready.privacy-legal-requirements-not-received` meaning reworded to "the obligation is not in Compliance's obligations register" (bss-data-management-security-a, bss-legal-b). Name unchanged.
- management errors.md: `mgmt.undecided.risk-taxonomy-not-defined` meaning narrowed to what the taxonomy holds beyond its six categories (mgmt-risk-compliance-a).
- management errors.md: `mgmt.not-ready.finance-system-change-not-tested` and `mgmt.not-permitted.configurer-posting-entries`: "Raised by" now names `finance-system-configuration` (mgmt-finance-investor-relations-b).
- product-team errors.md: `pt.undecided.data-loss-report-content` narrowed; "when it is sent" removed (pt-product-development-b).
- product-team errors.md: `pt.undecided.bonus-portion-remainder` narrowed; loss case and held portion removed (pt-finance-a).
- technical errors.md: `tech.undecided.catalog-refresh-step-route-to-teams` narrowed to the "MCP generators" row question (tech-ai-agent-engineering-b).
- technical errors.md: `tech.withdrawn.escalated-issue-resolved-in-team` next step now "Nothing; Governance has the withdrawal" (tech-team-management-a).
- Already retired, nothing to do: `bss.undecided.service-level-without-service-agreement`, `mgmt.undecided.continuity-input-link-not-agreed`, `mgmt.undecided.ip-record-holder`, `mgmt.undecided.receipt-confirmation-before-payment`, `pt.undecided.incident-referral-handover-not-agreed`, `tech.undecided.generator-fault-security-referral`, `tech.undecided.sandbox-data-rules-not-stated`, `tech.undecided.catalog-refresh-stale-input-handling-not-defined`.

Glossary
- business-support: "Financial effect (of a service credit or refund)": "revenue" changed to "costs" (bss-financial-advisory).
- business-support: "Help has ended" now names both `disagreement-mediation/help-ended` and `consensus-facilitation/help-ended` (bss-coaching-advice-a).
- technical: "Long-unselected ready member": a long time is 12 months (P-80) (tech-talent-development).
- technical: "Learning experiment": open note replaced by Talent Development 8 and tech-061 (tech-experimentation-innovation-a).
- product-team: "New account": a customer is won when its signed contract is recorded in the register (Q-134) (pt-go-to-market-b).
- management: "Leaver signal": out-of-date "no context-map row" note replaced by the row now drawn (mgmt-shared-operations-b).
- management: new term "Corporate adoption" (text from the note, mgmt-shared-operations-b).
- management: new term "Forming or rebuilding a team" (text from the note, C-29, tech-talent-development).

Graph edges
- product-team: removed `strategic-domain-modeling parallel_with proposed-ontology-drafting` (R2-11; pt-product-evolution-b).
- business-support: removed `service-catalog-publication governed_by people-practice-materials-follow-management-frameworks` (bss-service-management).
- business-support: removed `service-request-intake governed_by screening-is-advisory` (bss-service-management).
- business-support: removed the two `credit-and-refund-advice parallel_with` edges (to `pt:capability/service-credit-and-refund-decisions` and `mgmt:capability/refund-and-credit-issuance`) (bss-financial-advisory).
- business-support: removed `budget-and-limit-guidance precedes pt:capability/operating-budget-planning`; the reverse edge is in the Product Team graph (Finance 5; bss-procurement-advisory).
- management: replaced `investment-case-management precedes new-venture-authorization` with `new-venture-authorization requires investment-case-management` (Strategy & Governance 12; mgmt-strategy-governance-c).
- management: added `payment-run-planning precedes treasury-controls-administration` (Finance & Investor Relations 4; mgmt-finance-investor-relations-b).
- Kept: `pt:capability/outside-service-contracting precedes bss:capability/purchase-requirements-definition` (B3).
- validate_graphs.py: 0 errors.

Tool designs
- None changed. No note states an exact event id rename.

## Left open

Error codes: new codes needed (none invented)
- bss-legal-a and bss-legal-b: not-found code for compliant path design; not-ready code for contract drafting (party's screening); declined code for dispute case support; not-ready code for IP registration waiting for assignment.
- bss-data-management-security-a: code for a privacy exception taken in Security policy & risk.
- mgmt-finance-investor-relations-a: codes for accounting policy not agreed, receipt without identifier, card spend under a fraud control, credit facility without consensus, claim held by a fraud control.
- mgmt-human-resources-a: code for a bonus item failing the check.
- mgmt-team-management-a and -b: decided codes for a member's stake and for no consensus after direction; executive outcome; Business Support cannot coach.
- mgmt-strategy-governance-c, mgmt-shared-operations-a and -b, pt-finance-b, tech-knowledge-engineering-b: replacements for `undecided` codes whose behaviour is decided.

Error codes not retired because a tool design or a contract line still cites them
- `bss.undecided.complaint-route-governance-member`, `mgmt.undecided.tax-registration-capability-missing`, `pt.undecided.training-route-to-customers`, `tech.undecided.agent-tooling-to-validation-route`, `tech.undecided.observation-evidence-attribution-not-defined`, `mgmt.undecided.corporate-emergency-review-not-assigned`, `pt.undecided.classification-review-by-compliance`, `pt.undecided.classification-handback-not-agreed`: listed in a tool design's `errors`. Tool design edits are not allowed in this task.
- `pt.undecided.product-marketing-disclosure-gate`: five tool designs and one entry cite it.
- `pt.undecided.vulnerability-notice-handover-not-agreed`: still used in `live-product-maintenance` and `secure-coding` tool design.
- `mgmt.undecided.mandatory-change-method-and-tooling-route`: still in three Product Team contracts.
- `bss.undecided.delegated-limit-values`: still used by `sourcing-options-advice`.
- `bss.undecided.requirements-definition-at-contract-drafting`: not found in errors.md.

Error codes: wording or rename with no text given
- Renames (staffing-need, capacity-balance, own-work-plan, role-description "not-approved"; obligation-view; hire-outside-procedures-budget-or-rate), narrowing of `mgmt.undecided.company-software-for-a-new-employee-not-defined`, `mgmt.not-permitted.team-own-vendor-contract`, `tech.undecided.agent-tooling-fault-notice-route`, `tech.undecided.breaking-change-versioning-not-defined`, `pt.provider-unavailable.standard-billing-service-not-reachable`, and all "whether it retires" points the notes leave to the steward.

Glossary
- Not added, no definition text in the notes: Walk invitation, TMLU commitment, Facilitation, Coaching engagement, Case support, Dispute and Claim, Due diligence, Device not returned, People-risk report, Aggregate people risk, Security risk, Data asset retired, Incident, Recorded exception, Launch review, Revenue expectations, Research agreement, Evaluation trial, Licence clearance, Build-or-buy result, Prefix, observation and interview methods, Pipeline automation, Rule proposal, Security-relevant finding, What gives way, Input, Uncompleted placement, Team-level reason, Deadlock escalation, Employment side, Break-glass access.
- Rewording left open: Profit participation (pt-finance), Direction (outcome of an escalation), Completion evidence, Mandatory cross-team change, Product's trade classification (Management draft row), Legal requirements (for privacy).

Graph edges
- Left for the steward or other agents, no decision names a new edge or note text: access-revocation and access-provisioning; the three edges based on `contract-request-to-signature` stage 4; four Vendor dependency advice edges; member-departure-handover edges; non-hire-record-disposal requires screening; team-process-improvement requires consensus-decision-making; edge note changes (analytics, Vision and mission, profit-share-allocation, adopter-fault-notification, role-and-pay-framework-alignment); `roadmap-prioritization` duplicate `parallel_with` pairs; user-guide edges; the tech-ai-agent-engineering and tech-experimentation-innovation edge questions; certification-and-external-audit stage 6 edges; technical-standards-approval `requires`.

Tool designs
- Event ids: `pt:event/tmlu-negotiation/facilitation-requested` consumer, `team-risk-report-handed-over`, `fraud-loss-reported-for-claim` consumer, and the `customer-training-delivery` and other tool-design code citations are not exact renames, so they stay open.
