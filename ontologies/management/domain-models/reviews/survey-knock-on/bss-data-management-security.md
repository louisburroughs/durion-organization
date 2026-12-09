---
id: mgmt:domain-model/review/survey-knock-on/bss-data-management-security
status: draft
owner: Management Team (Governance)
---

# Survey knock-on, pass 1: Data Management & Security (Business Support Team)

Decisions carried: `ontologies/business-support/domain-models/decisions-steward-survey.md`, rows Data Management & Security 1 to 18. Row 4 is a "Same as" row (Procurement Advisory 4) and was skipped. Every entry changed carries the decision in its sources and stays `status: draft`. Paths below are relative to `ontologies/business-support/` unless they start with `ontologies/`. No graph, errors.md, glossary, log, index, domain map, context map, diagram, generated map or assembled tools file was edited, and no other domain's file.

## Changed

| Decision | File | What changed |
| --- | --- | --- |
| DMS 1, 5 | knowledge-catalog/capabilities/security-monitoring.md | Exceptions: what is watched (products, corporate systems, AI agent activity), holders forward agreed events through their observability, trail tooling records the trail; an alert starts triage. Open question 1 rewritten |
| DMS 1, 5 | knowledge-catalog/specifications/security-monitoring.feature | 2 scenarios added |
| DMS 1, 5 | knowledge-catalog/contracts/security-monitoring.md | Input source updated; guarantees 5 and 6; links and open questions updated |
| DMS 1, 5 | tools/operations/security-monitoring.yaml | record-security-alert and notify operations take the new guarantees; notes updated |
| DMS 2, 3, 8 | knowledge-catalog/capabilities/identity-lifecycle-management.md | Rewritten: an identity is not an account; one specification for persons, agents and services; created at or before the account stage; retired only after revocation; agent identity suspended once triage confirms, restored once the Security incident responder agrees |
| DMS 2, 3, 8 | knowledge-catalog/specifications/identity-lifecycle-management.feature | Scenarios rewritten; 10 in all (order, one specification, retirement after revocation, none while access held, suspension, no suspension without confirmation, restoration) |
| DMS 2, 3, 8 | knowledge-catalog/contracts/identity-lifecycle-management.md | Inputs and outputs; preconditions 1 to 5; guarantees 8 to 12; two undecided codes removed, three new codes; related-capability edges changed |
| DMS 2, 3, 8 | tools/operations/identity-lifecycle-management.yaml | issue-identity and withdraw-identity updated; new operation record-agent-identity-suspension (closed) |
| DMS 3, 5 | knowledge-catalog/capabilities/security-incident-response.md | Triage first; the customer report route; agent incident handling |
| DMS 3, 5 | knowledge-catalog/specifications/security-incident-response.feature | 4 scenarios added |
| DMS 3, 5 | knowledge-catalog/contracts/security-incident-response.md | Outputs (triage confirmation to Identity & access management; restore agreement); precondition 6; guarantees 7 and 8; trigger edge to identity lifecycle |
| DMS 3, 5 | tools/operations/security-incident-response.yaml | record-security-incident and record-containment-and-recovery take the new precondition, guarantees and output |
| DMS 5 | knowledge-catalog/capabilities/out-of-hours-security-response.md | On-call rotation of roles (which roles parked); no answer goes to the Management emergency route; customer reports out of hours come straight here |
| DMS 5 | knowledge-catalog/specifications/out-of-hours-security-response.feature | 3 scenarios added |
| DMS 5 | knowledge-catalog/contracts/out-of-hours-security-response.md | Input updated; output "unanswered alert escalated"; guarantees 6 and 7 |
| DMS 5 | tools/operations/out-of-hours-security-response.yaml | notify operation gets an output to Enterprise risk; guarantees updated on both operations |
| DMS 6, 11 | knowledge-catalog/capabilities/vulnerability-tracking.md | One notice, sent at once within severity rules, rating following; adopters from each team's shipped-component inventory; risk acceptance by the owning team within appetite |
| DMS 6, 11 | knowledge-catalog/specifications/vulnerability-tracking.feature | First scenario changed; 3 added |
| DMS 6, 11 | knowledge-catalog/contracts/vulnerability-tracking.md | Inputs reworked; guarantees 7 to 10; one new code; edges: dependency watch triggers, requires shipped-component inventory, precedes security risk assessment |
| DMS 6, 11 | tools/operations/vulnerability-tracking.yaml | record-advisory, check-affected, issue-fix-notice and record-closure updated |
| DMS 7 | knowledge-catalog/capabilities/breach-notification.md | Decision and notices sit here; decided on known scope and revisited; authorities on the Data protection authorities row; later inquiries led from Compliance; Brand & corporate communications approves public messages only; customers told through the team's Customer success & accounts; vendor breach facts from the team |
| DMS 7 | knowledge-catalog/specifications/breach-notification.feature | Emergency scenario replaced; 7 added |
| DMS 7 | knowledge-catalog/contracts/breach-notification.md | Outputs reworked; precondition 5; guarantees 4 and 6 rewritten, 7 to 10 added; one undecided code removed, two new codes |
| DMS 7 | tools/operations/breach-notification.yaml | propose-breach-notices and record-notification-decision revised; new operations approve-breach-notice and notify-breach-decision-to-team |
| DMS 8, 9 | knowledge-catalog/capabilities/access-revocation.md | Triggers; handover first; identity retired after revocation; shared secrets changed; team keeps responsibilities and membership |
| DMS 8, 9 | knowledge-catalog/specifications/access-revocation.feature | Rewritten, with a Scenario Outline and new scenarios |
| DMS 8, 9 | knowledge-catalog/contracts/access-revocation.md | Inputs and outputs; preconditions 1 and 4; guarantees 7 to 10; one new code; new related-capability edges |
| DMS 8, 9 | tools/operations/access-revocation.yaml | withdraw-access reworked (inputs from Workplace technology & support and Responsibilities & TMLUs) |
| DMS 9 | knowledge-catalog/capabilities/privileged-access-register.md | Single-holder flags go to the holding team, not Enterprise risk; second holder before removal; readers are the holding team and Workplace technology & support |
| DMS 9 | knowledge-catalog/specifications/privileged-access-register.feature | 3 scenarios added |
| DMS 9 | knowledge-catalog/contracts/privileged-access-register.md | Guarantees 7 to 9; two undecided codes removed, two new codes |
| DMS 9 | tools/operations/privileged-access-register.yaml | Workplace technology administrator added as a reader; list output open |
| DMS 10, 11 | knowledge-catalog/capabilities/security-policy-and-standards.md | Security risk architect signs off; binds on publication; Standards incorporates only where needed; exceptions sit in Security policy & risk |
| DMS 10, 11 | knowledge-catalog/specifications/security-policy-and-standards.feature | First scenario renamed; 3 added |
| DMS 10, 11 | knowledge-catalog/contracts/security-policy-and-standards.md | Precondition 3; guarantees 5 and 6; sign-off code removed, outside-appetite code added |
| DMS 10, 11 | tools/operations/security-policy-and-standards.yaml | approve-security-policy closed; sign-off code removed |
| DMS 11 | knowledge-catalog/capabilities/policy-non-conformance-handling.md | Acceptance within appetite by the owning team; unfollowed path to consensus facilitation, then Governance |
| DMS 11 | knowledge-catalog/specifications/policy-non-conformance-handling.feature | 2 scenarios added |
| DMS 11 | knowledge-catalog/contracts/policy-non-conformance-handling.md | Guarantees 6 and 7; two outputs; one undecided code removed; trigger edge to consensus facilitation |
| DMS 11 | tools/operations/policy-non-conformance-handling.yaml | New operations record-risk-acceptance and hand-over-unfollowed-path |
| DMS 11, 12 | knowledge-catalog/capabilities/security-risk-assessment.md | Check before the team's choice; results to contract drafting as recommended terms; who accepts an untreated risk |
| DMS 11, 12 | knowledge-catalog/specifications/security-risk-assessment.feature | 2 scenarios added |
| DMS 11, 12 | knowledge-catalog/contracts/security-risk-assessment.md | Output "Recommended contract terms"; guarantees 6 and 7; errors updated; edge to contract drafting |
| DMS 11, 12 | tools/operations/security-risk-assessment.yaml | approve operation gets an output to Contract support and guarantee 6 |
| DMS 12 | knowledge-catalog/capabilities/vendor-security-requirements.md | Classification sets which requirements apply; checks before the choice, results to drafting as recommended terms; open questions 2 and 5 |
| DMS 12 | knowledge-catalog/specifications/vendor-security-requirements.feature | 2 scenarios added; header updated |
| DMS 12 | knowledge-catalog/contracts/vendor-security-requirements.md | Input "The data classification"; output "Recommended contract terms"; guarantees 7 and 8; `bss.undecided.vendor-assessment-required-before-signature` removed; edge from data classification |
| DMS 12 | tools/operations/vendor-security-requirements.yaml | Classification input; recommended terms output to Contract support; guarantees; removed code taken off read operation |
| DMS 12, 18 | knowledge-catalog/capabilities/data-classification.md | Classification sets the vendor requirements that apply (so it comes first); sensitivity of research and assessment data follows it |
| DMS 12, 18 | knowledge-catalog/specifications/data-classification.feature | 2 scenarios added |
| DMS 12, 18 | knowledge-catalog/contracts/data-classification.md | Guarantees 5 and 6; edge to vendor requirements now `precedes` (was `parallel_with`) |
| DMS 12, 18 | tools/operations/data-classification.yaml | Guarantees added to approve and read operations |
| DMS 12, 18 | knowledge-catalog/capabilities/data-protection-impact-checks.md | Vendor privacy check before the choice, results to drafting as recommended terms; a privacy referral runs alongside the work |
| DMS 12, 18 | knowledge-catalog/specifications/data-protection-impact-checks.feature | 2 scenarios added |
| DMS 12, 18 | knowledge-catalog/contracts/data-protection-impact-checks.md | Output "Recommended contract terms"; guarantees 6 and 7; `privacy-check-required` narrowed to plans; edge to contract drafting |
| DMS 12, 18 | tools/operations/data-protection-impact-checks.yaml | approve operation gets the output to Contract support and guarantees 6 and 7 |
| DMS 18 | knowledge-catalog/capabilities/privacy-requirements-publication.md | Exception: research and assessment data stays with the team (consent, restricted store, retention schedule, classification, referral alongside) |
| DMS 13, 14 | knowledge-catalog/capabilities/legal-hold-handling.md | Only the placing requester may ask to lift; urgent hold without the outside view, confirmed after; every holder told and each disposal re-checks |
| DMS 13, 14 | knowledge-catalog/specifications/legal-hold-handling.feature | 3 scenarios added |
| DMS 13, 14 | knowledge-catalog/contracts/legal-hold-handling.md | Lift input from the placing requester; notice to every holder; precondition 3; guarantees 9 to 11; `bss.undecided.legal-hold-release-requester` replaced by a new not-permitted code |
| DMS 13, 14 | tools/operations/legal-hold-handling.yaml | Guarantees on four operations; propose-hold-release closed with the new code |
| DMS 14 | knowledge-catalog/capabilities/records-disposal.md | Re-check of holds when disposal takes effect; equipment wiping is disposal of copies once records are preserved; product records by a named Product Team capability |
| DMS 14 | knowledge-catalog/specifications/records-disposal.feature | 2 scenarios added |
| DMS 14 | knowledge-catalog/contracts/records-disposal.md | Guarantees 8 and 9; one new code |
| DMS 14 | tools/operations/records-disposal.yaml | check-disposal-allowed and dispose-records-held take the new guarantees; new code on the check |
| DMS 14 | knowledge-catalog/capabilities/retention-schedule-management.md | Exception: how the schedule and holds reach each holder's disposal |
| DMS 15 | knowledge-catalog/capabilities/subscription-end-data-handling.md | Drafted in parallel with the process; only data steps wait; rules and privacy check reach Automation & agent tooling inside Contract support's process |
| DMS 15 | knowledge-catalog/specifications/subscription-end-data-handling.feature | 1 scenario added |
| DMS 15 | knowledge-catalog/contracts/subscription-end-data-handling.md | Output to Contract support; guarantees 8 and 9; open question 1 narrowed |
| DMS 15 | tools/operations/subscription-end-data-handling.yaml | approve-data-rules gets an output to Contract support and guarantees 8 and 9 |
| DMS 16 | knowledge-catalog/capabilities/data-quality-management.md | Expectations are advice agreed with the owner; unfixed problem stays open and reported, facilitation if the owner asks; customer data is the Product Team's; Management data fixed in its owning subdomain |
| DMS 16 | knowledge-catalog/specifications/data-quality-management.feature | 3 scenarios added |
| DMS 16 | knowledge-catalog/contracts/data-quality-management.md | Outputs (unfixed report, facilitation request); guarantees 8 to 10; two undecided codes replaced by one new declined code |
| DMS 16 | tools/operations/data-quality-management.yaml | approve-quality-expectation closed; codes and guarantees updated on three operations |
| DMS 16 | knowledge-catalog/capabilities/business-data-ownership-assignment.md | Customer data inside a product is recorded as the Product Team's |
| DMS 16 | knowledge-catalog/specifications/business-data-ownership-assignment.feature | 1 scenario added |
| DMS 16 | knowledge-catalog/contracts/business-data-ownership-assignment.md | Guarantee 6; `bss.undecided.customer-data-ownership-meaning` replaced by a new declined code |
| DMS 16 | tools/operations/business-data-ownership-assignment.yaml | Code and guarantee on propose-ownership and record-ownership |
| DMS 16 | knowledge-catalog/capabilities/data-loss-recovery-support.md | "Who owns it" settled: the Product Team |
| DMS 17 | knowledge-catalog/capabilities/data-catalog-maintenance.md | One owning record per fact; catalog owns business data assets, registry lists them by reference; owner's side changes; Data steward approves catalog changes (reach left open) |
| DMS 17 | knowledge-catalog/specifications/data-catalog-maintenance.feature | 2 scenarios added |
| DMS 17 | knowledge-catalog/contracts/data-catalog-maintenance.md | Guarantees 7 and 8; two new codes; open questions 5 and 8 |
| DMS 17 | tools/operations/data-catalog-maintenance.yaml | record-catalog-entry takes guarantee 7 and a new code; approval left after the effect (graph mode kept) |

## Graph changes needed

| Decision | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| DMS 2, 8 | Business Support | Replace the existing `precedes` edge between `bss:capability/identity-lifecycle-management` and `bss:capability/access-revocation` with `bss:capability/identity-lifecycle-management` `requires` `bss:capability/access-revocation` (applied) |
| DMS 3 | Business Support | Add `bss:capability/security-incident-response` `triggers` `bss:capability/identity-lifecycle-management` (applied) |
| DMS 8 | Management, Business Support | Add `mgmt:capability/joiner-and-leaver-setup` `triggers` `bss:capability/access-revocation` (applied: Management graph) (not applied: the edge is from a management node and sits in the management graph (already there)) |
| DMS 8 | Business Support | Add `bss:capability/member-departure-handover` `precedes` `bss:capability/access-revocation` (applied) |
| DMS 8, 9 | Business Support | Add `bss:capability/access-review` `triggers` `bss:capability/access-revocation` (applied) |
| DMS 8 | Business Support | Change the `relates_to` text of `bss:capability/access-revocation` to Employment & separation ("source of leaver signals"): the signal now comes from `mgmt:subdomain/workplace-technology-support` (applied) |
| DMS 9 | Business Support | Remove or reword `bss:capability/privileged-access-register` `relates_to` `mgmt:subdomain/enterprise-risk` ("destination of single-holder dependencies"): flags go to the holding team (applied) |
| DMS 6 | Technical, Business Support | Add `tech:capability/dependency-watch-tooling` `triggers` `bss:capability/vulnerability-tracking` (applied: technical graph: `parallel_with` changed to `triggers`; the edge starts at a Technical node) (not applied: the edge is from a technical node and sits in the technical graph) |
| DMS 6 | Business Support | Add `bss:capability/vulnerability-tracking` `requires` `pt:capability/shipped-component-inventory` (applied) |
| DMS 11 | Business Support | Replace `bss:capability/vulnerability-tracking` `parallel_with` `bss:capability/security-risk-assessment` with `precedes` (applied) |
| DMS 11 | Business Support | Add `bss:capability/policy-non-conformance-handling` `triggers` `bss:capability/consensus-facilitation` (applied) |
| DMS 12 | Business Support | Add `bss:capability/security-risk-assessment` `precedes` `bss:capability/contract-drafting` (applied) |
| DMS 12 | Business Support | Replace `bss:capability/data-classification` `parallel_with` `bss:capability/vendor-security-requirements` with `bss:capability/data-classification` `precedes` `bss:capability/vendor-security-requirements` (applied) |
| DMS 12 | Business Support | Add `bss:capability/data-protection-impact-checks` `precedes` `bss:capability/contract-drafting` (applied) |
| DMS 7 | Business Support | Add `bss:capability/breach-notification` `relates_to` `pt:subdomain/customer-success-accounts` (breach decision for customers) (applied) |
| DMS 7 | Business Support | Reword `bss:capability/breach-notification` `relates_to` Brand & corporate communications ("approval of outside messages") to public messages only (applied) |
| DMS 16 | Business Support | Reword the mode reason of `bss:capability/data-quality-management` ("expectations that bind the data's owners"): expectations are advice (applied) |
| DMS 17 | Business Support | Only if the steward reads "the Data steward approves catalog changes" as every change: `bss:capability/data-catalog-maintenance` `props.mode` from ai-autonomous to ai-led-human-approved (see Open points) (not applied: conditional on how the steward reads the decision; no mode change recorded) |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| DMS 3 | Business Support | `bss.not-ready.incident-not-confirmed` | An agent identity is to be suspended and triage has not confirmed the incident (applied) |
| DMS 3 | Business Support | `bss.not-ready.restoration-not-agreed` | A suspended agent identity is to be restored and the Security incident responder has not agreed (applied) |
| DMS 8 | Business Support | `bss.not-ready.identity-still-holds-access` | An identity is to be retired while access is still held (applied) |
| DMS 8 | Business Support | `bss.not-ready.handover-not-done` | Access is to be revoked before the member's handover is done (applied) |
| DMS 9 | Business Support | `bss.not-ready.second-holder-not-found` | Privileged access is to be removed and no second holder is in place (applied) |
| DMS 9 | Business Support | `bss.not-permitted.privileged-access-register-read` | The register is read by someone other than the holding team or Workplace technology & support (applied) |
| DMS 7 | Business Support | `bss.not-ready.breach-notice-not-approved` | A breach notice is to go out before it is approved (applied) |
| DMS 7 | Business Support | `bss.undecided.breach-decision-to-team-handover-message` | The breach decision is to go to the team's Customer success & accounts and no context-map row carries it (applied) |
| DMS 11 | Business Support | `bss.declined.security-risk-acceptance-outside-appetite` | A risk acceptance is above appetite, not in writing or not time-limited (applied) |
| DMS 13 | Business Support | `bss.not-permitted.legal-hold-release-by-another-requester` | Lifting a hold is asked for by anyone other than the requester that placed it (applied) |
| DMS 14 | Business Support | `bss.not-ready.records-on-equipment-not-preserved` | Equipment is to be wiped before the records on it are preserved (applied) |
| DMS 16 | Business Support | `bss.declined.quality-expectation-is-advice` | A quality expectation is to be applied as binding on a team; it is advice (applied) |
| DMS 16 | Business Support | `bss.declined.customer-data-owned-by-product-team` | Customer data inside a product is to be recorded as owned by anyone but the Product Team (applied) |
| DMS 17 | Business Support | `bss.not-ready.data-catalog-change-not-approved` | A catalog change settling a disagreement is to stand without the Data steward's approval (applied) |
| DMS 17 | Business Support | `bss.declined.data-asset-owned-by-catalog` | A data asset's description is to be owned in a record other than the catalog (applied) |
| DMS 2 | Business Support | `bss.undecided.identity-and-account-boundary` | Retire: no longer used by any Business Support file (applied) |
| DMS 8 | Business Support | `bss.undecided.identity-retirement-before-access-removed` | Retire: no longer used (not applied: `bss.undecided.identity-retirement-before-access-removed`: still used in competency-questions.md) |
| DMS 9 | Business Support | `bss.undecided.shared-secret-handover-on-departure` | Retire: no longer used (not applied: `bss.undecided.shared-secret-handover-on-departure`: still used in competency-questions.md) |
| DMS 9 | Business Support | `bss.undecided.privileged-access-left-without-holder` | Retire: no longer used (not applied: `bss.undecided.privileged-access-left-without-holder`: still used in competency-questions.md, review notes) |
| DMS 10 | Business Support | `bss.undecided.security-policy-sign-off` | Retire: no longer used (applied) |
| DMS 11 | Business Support | `bss.undecided.non-conformance-path-not-followed` | Retire: no longer used (not applied: `bss.undecided.non-conformance-path-not-followed`: still used in competency-questions.md) |
| DMS 12 | Business Support | `bss.undecided.vendor-assessment-required-before-signature` | Retire: no longer used (not applied: `bss.undecided.vendor-assessment-required-before-signature`: still used in competency-questions.md) |
| DMS 13 | Business Support | `bss.undecided.legal-hold-release-requester` | Retire: no longer used (not applied: `bss.undecided.legal-hold-release-requester`: still used in competency-questions.md, review notes) |
| DMS 16 | Business Support | `bss.undecided.quality-expectation-binding-on-team` | Retire: no longer used (applied) |
| DMS 16 | Business Support | `bss.undecided.corporate-data-quality-fix-route` | Retire: no longer used (not applied: `bss.undecided.corporate-data-quality-fix-route`: still used in competency-questions.md) |
| DMS 16 | Business Support | `bss.undecided.customer-data-ownership-meaning` | Retire: no longer used (not applied: `bss.undecided.customer-data-ownership-meaning`: still used in competency-questions.md, review notes) |
| DMS 7 | Business Support | `bss.undecided.breach-notice-approval-and-delivery` | Do not retire yet: no Business Support file uses it, but the Management catalog's emergency-communications-coordination contract and tool still do (see Other domains' files) (not applied: `bss.undecided.breach-notice-approval-and-delivery`: the Management catalog emergency-communications-coordination contract and tool still use it, as the row says) |

## Context-map links implied

| Decision | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| DMS 1 | Product Team, SRE | Business Support, Security operations & incident response | Agreed security events, forwarded through the team's observability | Published language (applied: business-support) (applied: product-team) |
| DMS 1 | Management, Workplace technology & support | Business Support, Security operations & incident response | Agreed security events from corporate systems | Published language (applied: business-support) (applied: management, already present) |
| DMS 2, 8 | Management, Workplace technology & support | Business Support, Identity & access management | Joiner signal (identity created at or before the accounts); leaver, move and hire-not-going-ahead signal | Customer-supplier (applied: business-support) (applied: management, already present) |
| DMS 8 | Business Support, Responsibilities & TMLUs | Business Support, Identity & access management | Member's handover done | Published language (applied) |
| DMS 5 | Product Team, customer support | Business Support, Security operations & incident response | Customer security reports out of hours | Published language (applied: business-support) (applied: product-team) |
| DMS 5 | Business Support, Security operations & incident response | Management, Enterprise risk (emergency route) | Unanswered alert escalated | Published language (applied: business-support) (applied: management, already present) |
| DMS 6 | Product Team, Product engineering | Business Support, Security operations & incident response | Dependency-watch findings and shipped-component inventory | Published language (applied: business-support) (applied: product-team) |
| DMS 6 | Technical Team, owner of `tech:capability/dependency-watch-tooling` | Business Support, Security operations & incident response | Dependency-watch findings | Published language (applied: technical) (applied: business-support) |
| DMS 6 | Business Support, Security operations & incident response | Product Teams and Technical Team | Single vulnerability notice (new row) | Open host service (not applied: technical: no Technical Team subdomain is named) (applied: business-support) (applied: product-team) |
| DMS 7 | Business Support, Privacy & data protection | Product Team, Customer success & accounts | Breach decision for customers | Published language (applied: business-support) (applied: product-team) |
| DMS 9 | Business Support, Identity & access management | Holding team (Product Team, Technical Team or Management subdomain) | Single-holder flags | Published language (not applied: technical: no Technical Team subdomain is named) (applied: business-support) (not applied: product-team: the holding team is named but not a Product Team subdomain) (not applied: management, the Management subdomain that holds the flagged access is not named) |
| DMS 9 | Business Support, Identity & access management | Management, Workplace technology & support | Privileged access register (read) | Open host service (applied: business-support) (applied: management, already present) |
| DMS 11 | Business Support, Security policy & risk | Business Support, Consensus facilitation & escalation support | Unfollowed path | Customer-supplier (applied) |
| DMS 12 | Business Support, Security policy & risk | Business Support, Contract support | Recommended vendor security terms | Published language (applied) |
| DMS 12 | Business Support, Privacy & data protection | Business Support, Contract support | Recommended vendor privacy terms | Published language (applied) |
| DMS 13 | Management, Disputes & claims and Compliance; Business Support, Regulatory & compliance advisory | Business Support, Records management & retention | Request to lift a hold (by its placing requester), within the existing "Legal hold requests" rows | Published language (applied: business-support) (applied: management, already present) |
| DMS 14 | Business Support, Records management & retention | Every holder (Management Workplace technology & support, Product Teams, Technical Team) | Notice to suspend disposal; hold check at disposal | Open host service (not applied: technical: no Technical Team subdomain is named) (applied: business-support) (not applied: product-team: names no Product Team subdomain; the notes ask pt-product-development to name the capability that disposes of product records) (applied: management, already present) |
| DMS 15 | Business Support, Records management & retention | Business Support, Contract support | Data rules for customer off-boarding (carried on to Automation & agent tooling inside the process) | Published language (applied) |
| DMS 16 | Business Support, Data governance & stewardship | Business Support, Consensus facilitation & escalation support | Facilitation on an unfixed data problem, if the owner asks | Customer-supplier (applied) |
| DMS 16 | Business Support, Data governance & stewardship | Management, owning subdomain of corporate data | Quality assessment to fix at source | Published language (applied: business-support) (not applied: management, the owning Management subdomain of corporate data is not named in the row or in any domain map) |
| DMS 16 | Business Support, Data governance & stewardship | Product Teams | Quality expectations (advice) and problem assessments | Open host service (applied: business-support) (not applied: product-team: names no Product Team subdomain) |
| DMS 17 | Business Support, Data governance & stewardship | Technical Team, Shared semantic model registry | Existing two-way row: refine the message to "data assets by reference to the catalog" | Published language (applied: technical) (applied: business-support) |
| DMS 18 | Product Teams, Technical Team, Management Team (the team doing the work) | Business Support, Privacy & data protection | Privacy referral of research or assessment work | Published language (not applied: technical: no Technical Team subdomain is named) (applied: business-support) (applied: product-team) (not applied: management, no Management subdomain is named for the Management Team's own research or assessment work) |
| DMS 7 | Business Support, Privacy & data protection | Management, Compliance | Later inquiries led from Compliance: check the existing "privacy obligations" row covers it before adding one | Published language (applied: business-support, already present) (applied: management, already present) |

## Domain map

| Decision | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| DMS 1 to 18 | Business Support | Decisions from review, last row: "Their knock-on effects ... are not yet carried through" is now partly out of date for Data Management & Security (catalog, specifications, contracts and tool designs carried; graph, errors and context maps left for pass 2) (not applied: the row speaks for all four teams' carry-through, which pass 2 has not finished; the main session updates it at the end) |
| DMS 2 | Business Support | Decisions from review, access for a new employee: says joiner setup triggers access provisioning; DMS 2 adds that the identity is created at or before the account stage. Not contradictory, but the row is silent on identity (applied) |

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| DMS 1 | `tech-delivery-practices-tooling` | Technical catalog, observability and trail tooling entries | Holders forward agreed security events; trail tooling records the trail |
| DMS 1, 3 | `pt-product-development` | Product Team catalog, SRE and incident entries | Forward agreed events; halt and restore an agent inside the product on the incident responder's word |
| DMS 2, 8 | `mgmt-shared-operations` | Management catalog, `joiner-and-leaver-setup` | Identity before accounts; leaver, move and hire-not-going-ahead signal to Identity & access management; triggers access revocation |
| DMS 3 | `tech-ai-agent-engineering` | Technical catalog, agent and MCP tooling entries | Halt controls for a suspended agent identity |
| DMS 5 | `pt-customer-experience` | Product Team catalog, support request handling | Customer security reports out of hours go straight to Security operations & incident response |
| DMS 5 | `mgmt-risk-compliance` | Management catalog, emergency route entries | Receives unanswered out-of-hours alerts |
| DMS 6 | `pt-product-development` | Product Team catalog, `shipped-component-inventory` | Used to find adopters for the single vulnerability notice |
| DMS 6 | `tech-delivery-practices-tooling` | Technical catalog, `dependency-watch-tooling` | Its findings trigger vulnerability tracking |
| DMS 6 | `tech-architecture-standards` | Technical catalog, component register | Register versus each team's shipped-component inventory |
| DMS 7 | `mgmt-strategy-governance` | Management catalog, Brand & corporate communications entries and `emergency-communications-coordination` contract and tool | Approval narrowed to public messages; the contract and tool still use `bss.undecided.breach-notice-approval-and-delivery`, which DMS 7 settles |
| DMS 7 | `pt-customer-experience` | Product Team catalog, Customer success & accounts; `support-request-handling` entry (open question on who approves a breach notice) | Receives the breach decision for customers and tells them; the open question is settled |
| DMS 7 | `mgmt-risk-compliance` | Management catalog, Compliance entries | Later privacy inquiries led from Compliance |
| DMS 8 | `bss-team-management` | Business Support catalog, `member-departure-handover` and membership entries | Handover precedes revocation; the team keeps responsibilities and membership |
| DMS 12 | `bss-procurement-advisory` | Business Support catalog, `vendor-security-requirements-guidance` and vendor selection entries | Checks before the choice; classification sets the requirements (applied) |
| DMS 12 | `bss-legal` | Business Support catalog, `contract-drafting` | Receives recommended security and privacy terms the team adopts |
| DMS 12 | `bss-people-enablement` | Business Support catalog, recruiting partner entries | Vendor checks for recruiting partners come before the choice (applied) |
| DMS 13 | `bss-legal` | Business Support catalog, `legal-hold-requests` | Only its own holds may be lifted at its request; urgent hold without the outside view, confirmed after; `bss.undecided.lifting-hold-placed-by-another-requester` is settled |
| DMS 13 | `mgmt-risk-compliance` | Management catalog, Disputes & claims and Compliance hold capabilities | Lift only their own holds; through their own capabilities |
| DMS 14 | `pt-product-development` | Product Team catalog | Name the capability that disposes of product records |
| DMS 14 | `mgmt-shared-operations` | Management catalog, equipment retirement and leaver recovery | Wiping is disposal of copies after records are preserved; re-check holds at disposal; leaver journey stage order |
| DMS 15 | `bss-legal` | Business Support catalog, customer off-boarding process | Carries the data rules and the privacy check to Automation & agent tooling; data steps wait for approved rules |
| DMS 15 | `tech-ai-agent-engineering` | Technical catalog, off-boarding automation | Takes the rules inside Contract support's process |
| DMS 16 | `bss-coaching-advice` | Business Support catalog, consensus facilitation | Facilitation on an unfixed data problem, at the owner's request |
| DMS 17 | `tech-architecture-standards`, `tech-knowledge-engineering` | Technical catalog, Shared semantic model registry | Registry owns models and lists data assets by reference; licence and decision records need agreement (applied: tech-knowledge-engineering) |
| DMS 18 | `pt-product-ontology`, `tech-knowledge-engineering`, `tech-talent-development`, `mgmt-human-resources` | Their research and assessment entries | Record consent; keep personal data in the team's own restricted store under the retention schedule; referral alongside (mgmt-human-resources: not applied: no Human Resources entry is research or assessment work in the decision's journeys, and the row names no Human Resources file) (applied: tech-knowledge-engineering) (applied: pt-product-ontology) |

## Open points

| Decision | Why it could not be carried through |
| --- | --- |
| All | `validate_catalog.py` and `validate_tools.py` could not be run in this pass (no shell available to the agent). Expected failures in my files: the 15 new error codes above are not in `errors.md`; the 5 new operations (record-agent-identity-suspension, approve-breach-notice, notify-breach-decision-to-team, record-risk-acceptance, hand-over-unfollowed-path) have no permissions until `generate_tools.py` runs. Both are pass 2 work |
| DMS 5 | Which roles form the on-call rotation is not named; parked |
| DMS 13 | The policy `knowledge-catalog/policies/who-may-request-a-legal-hold.md` still lists who may ask to lift a hold as its open question 1; policies are outside this pass's file list |
| DMS 14 | The Product Team capability that disposes of product records is not named, so no edge or input could be written |
| DMS 14 | The leaver journey's stage order (revocation before preservation) still conflicts with "each disposal re-checks holds"; a journey stage change, not made here |
| DMS 12 | The contract-request journey's stage order (check at stage 3) is to be brought in line with "checks before the choice"; a journey change, not made here |
| DMS 16 | To whom an unfixed data problem is reported is not recorded |
| DMS 17 | "The Data steward approves catalog changes" may cover every entry, which would change the graph mode of Data catalog maintenance (ai-autonomous, review after). The mode was kept as the graph has it and the approval read as covering changes that settle a disagreement; the steward should confirm |
| DMS 18 | Where each team's restricted store sits needs agreement from four other agents; no Business Support restricted-repository file was changed |

## Pass 2: rows from other domains

Paths are relative to `ontologies/business-support/` (knowledge-catalog files, `.feature` specifications, contracts). Status: "present" means an earlier run already carried the row (checked against the file, nothing duplicated); "applied" means carried in this run; "not applied" gives the reason. No validator could be run (no shell available to the agent).

| From | Decision | File | What changed, or why not |
| --- | --- | --- | --- |
| bss-coaching-advice | CA 11 | knowledge-catalog/policies/what-a-walk-shows-or-a-pattern-shares.md | Present: the one rule exists as a draft policy, citing Coaching & Advice 11 |
| bss-legal | Legal 14 | privacy-requirements-publication (entry, contract, specification); policies/privacy-requirements-published-once-for-every-team.md; contracts/regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements.md | Present: Legal 14 is in the sources and the requirements arrive through the Compliance register |
| bss-legal | Legal 3 | vendor-security-requirements (entry, contract, specification) | Present: `bss.undecided.vendor-assessment-required-before-signature` removed in pass 1 (DMS 12); Legal 3 cited; "not met" handled by exception, compensating control or not buying |
| bss-marketing-analytics-enablement | Marketing 2, 11 | privacy-requirements-publication (entry, contract, specification); policies/privacy-requirements-published-once-for-every-team.md | Present: Marketing 2 and 11 cited; de-identified default for analytics data in the policy |
| bss-people-enablement | PE 2 | restricted-repository-management (entry, contract, specification); records-disposal; retention-schedule-management | Present: applicant records held by Candidate screening support, which carries out the rules, disposal included |
| bss-people-enablement | PE 4 | privacy-requirements-publication (entry, contract) | Present: PE 4 cited |
| bss-people-enablement | PE 10 | vendor-security-requirements (entry) | Present: the vendor security check for a recruiting partner sits here, with the amended exception route and re-check; names the capability that holds the check |
| bss-people-enablement | PE 10 | capabilities, contracts and specifications data-protection-impact-checks | Applied: the privacy impact check is a condition of engaging a recruiting partner who handles personal data, with the amended risk-acceptance and exception route and re-check; entry exception, contract guarantee 8, one scenario, PE 10 added to sources. Tool design not changed (its guarantee numbers are unaffected) |
| bss-procurement-advisory | PA 8 | capabilities, contracts, specifications data-loss-recovery-support | Present: the use at stage 4 of vendor dependency preparation removed; PA 8 cited. (The journey edge is a graph row, not edited here) |
| bss-procurement-advisory | PA 10 | contracts security-incident-response, breach-notification | Present: summary of outcome and notification decision, without the record, to vendor failure advice; PA 10 cited |
| bss-team-management | TM8 | Privacy & data protection files | Not applied: the row names no file and no exact change ("agreement that an AI agent proposing matches reads commitment facts only"); no Privacy & data protection file concerns TMLU matching. The rule stays in Team Management's own files |
| mgmt-human-resources | HR 2, 6 | access-revocation, access-provisioning (entries, contracts, specifications) | Present for HR 6 (joiner signal on signing, access follows by rule). Applied for HR 2: the leaver signal is the one Offboarding sends through Joiner and leaver setup (access-revocation entry, contract guarantee 12, sources) |
| mgmt-risk-compliance | Risk & Compliance 2 | security-incident-escalation (entry, contract, specification) | Present: referral without waiting for the Privacy officer's notification assessment; first referral opens the case |
| mgmt-risk-compliance | Risk & Compliance 4 | data-loss-recovery-support (entry, contract, specification) | Present: duty-to-notify check before customers are told; establishing what was affected may start before the cause is confirmed |
| mgmt-shared-operations | SO3 | policy-non-conformance-handling (entry, contract, specification) | Applied: a security-policy shortfall reaches Security policy & risk as an exception request, the published policy applies meanwhile, a legal obligation cannot be excepted; contract guarantee 8, one scenario, source added |
| mgmt-shared-operations | SO6 | vendor-security-requirements, data-protection-impact-checks | Present (carried by DMS 12 and applied by bss-procurement-advisory in the guidance and selection files): checks come before the choice and are conditions of signature as recommended terms |
| mgmt-shared-operations | SO13 | access-provisioning (entry, contract, specification) | Present: approval only for payroll, finance or billing access |
| mgmt-shared-operations | SO14 | legal-hold-handling (entry, contract, specification) | Present: clearance to Workplace technology & support before accounts are closed, licences released or devices wiped |
| mgmt-shared-operations | SO14 | access-revocation (entry, contract, specification) | Applied: on a departure access is revoked at once and the hold check waits only for accounts, licences and devices; sole-held account to break-glass custody first; contract guarantee 12, one scenario. How "at once" sits with "handover first" (DMS 8) is stated as not settled by either decision |
| pt-customer-experience | CE 8 | policies/privacy-requirements-published-once-for-every-team.md | Present: Customer Experience 8 cited; the policy governs off-boarding directly |
| pt-go-to-market | GTM 18 | vendor-security-requirements (entry) | Present: Go-to-Market 18 cited; security and privacy checks bind, others advise |
| pt-go-to-market | GTM 19 | Usability, mediation and people-risk files | Not applied beyond one line: the row names no file of this domain. Usability material in Product design & UX's own store is noted in retention-schedule-management (entry exceptions, source added) |
| pt-product-development | PD 2 | contracts/security-incident-response.md | Present: hardening confirmation to Product engineering while the incident is open; trigger from Incident response in SRE; PD 2 cited |
| pt-product-development | PD 5 (other 18, 5) | capabilities and contracts security-monitoring | Applied: agent activity from a Product Team's SRE is an input; Business Support decides which agent activity reaches monitoring, only agreed events do; sources added |
| pt-product-development | PD 15 | capabilities, contracts and specifications security-policy-and-standards | Applied: sandboxes receive synthetic or masked data only; customer or production personal data beyond that, and beyond usability session material in the research repository, needs an exception recorded in Security policy & risk; contract guarantee 7, one scenario. "Whether masked data is still personal data" is added as open question 9 (the decision does not say) |
| pt-product-development | PD 15 | capabilities/retention-schedule-management.md | Applied: research-repository retention for usability session material agreed as a record the team keeps and carries out itself under its own retention; the length is not recorded |
| pt-product-development | PD 12 | legal-hold-handling, records-disposal (entries, contracts, specifications) | Present: hold hand-over to DevOps before a switch-off; disposal of product-held records by a named Product Team capability (that capability is still not named: see Open points) |
| pt-product-evolution | PE 15 (Product Evolution) | access-provisioning, access-revocation (entries, contracts, specifications) | Present: grant first, revoke when the overlap ends |
| pt-product-ontology | PO 9 | capabilities, contracts and specifications security-policy-and-standards | Applied: a provisional exposure to a product's AI agent is checked against published security and privacy policies, never a draft; contract guarantee 8, one scenario. Who runs the check is not stated by the decision |
| pt-product-ontology | PO 13 | capabilities, contracts and specifications data-quality-management | Applied: the Data steward's approved assessment of a wrong entry is the input of the Product Team's catalog correction; entry exception, contract guarantee 11, one scenario, source added |
| pt-product-ontology | PO 20 | capabilities and contracts security-monitoring | Applied (with PD 5 above): Business Support decides how agent activity reaches Security monitoring |
| tech-ai-agent-engineering | AAE 6 | contracts/security-monitoring.md | Applied (with PD 5 and PO 20 above): only agreed agent events reach monitoring |
| tech-ai-agent-engineering | AAE 3 | Data Management & Security catalog (over-grant referrals) | Not applied: the row names no capability or subdomain that receives the referral, and the Technical row says the Business Support subdomain is "to be confirmed"; adding a receiver would be invention. Parked for the steward |
| tech-delivery-practices-tooling | DPT 7 | contracts/security-monitoring.md | Applied (with PD 5 above): Agent action observability can export observed agent activity; Business Support decides what reaches monitoring |
| tech-experimentation-innovation | E&I 5 | capabilities, contracts and specifications vulnerability-tracking | Applied: a security-relevant finding from Technical Team tooling or a packaged innovation is taken in once and becomes one notice; the Technical side warns adopters of everything else; entry, contract input and guarantee 11, one scenario. The context-map row is the cartographers' |
| tech-experimentation-innovation | E&I 1 | capabilities/retention-schedule-management.md; records-disposal | Present: a Technical Team record store for records kept from a retired sandbox, under the schedule |
| tech-knowledge-engineering | KE 5 | capabilities, contracts and specifications data-catalog-maintenance | Applied: neither the catalog nor the registry changes the other automatically; a data asset's retirement triggers a comparison listing the differences; the model's governing team is told; contract guarantee 9, one scenario |
| tech-talent-development | TD other 14, other 15 | access-provisioning (entry, contract, specification) | Present for lab access to an existing sandbox (Talent Development other 14 cited); identity separate from accounts is carried by DMS 2 in identity-lifecycle-management |
| tech-talent-development | TD 5 | capabilities/retention-schedule-management.md | Present: the team's own record of assessments, plans, findings and course records, held and carried out by the team |
| bss-financial-advisory | FA 15 | Identity & access management files | Nothing to change: already owned there (identity separate; the privileged access register flags the holding team) |

Counts: 38 rows read in other agents' "Other domains' files" sections; 13 applied in this run, 21 already present from the earlier run, 4 not applied (TM8, AAE 3, GTM 19 beyond one line, and the masked-data question of PD 15, left open), none conflicting with a recorded decision.
