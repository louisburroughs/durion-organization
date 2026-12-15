---
id: tech:catalog/policy/engineering-principles-delivery
status: accepted
steward: tech:domain/delivery-practices-tooling
version: 1.0.0
supersedes:
graph_nodes:
- tech:policy/ep-ops-01
- tech:subdomain/api-documentation-contract-tooling
- tech:capability/api-documentation-standards
- tech:capability/standards-check-definition
- tech:capability/contract-compatibility-checking
- pt:capability/contract-definition
- tech:policy/ep-ops-02
- tech:capability/documentation-and-permissions-checks
- tech:policy/ep-ops-03
- tech:capability/reliability-practice-guidance
- tech:policy/ep-ops-04
- tech:subdomain/ci-cd-practices-pipeline-tooling
- tech:capability/pipeline-tooling-provision
- pt:capability/delivery-pipeline-operation
- tech:policy/ep-ops-05
- tech:subdomain/reliability-observability-practices
- tech:capability/observability-pattern-design
- tech:capability/monitoring-tooling-provision
- pt:capability/reliability-monitoring
- pt:capability/incident-response
- tech:policy/ep-ops-06
- tech:capability/openapi-specification-generation
- tech:capability/mcp-tool-catalog-generation
- tech:capability/mcp-catalog-refresh
- pt:capability/mcp-catalog-generation
- pt:capability/permissions-catalog-maintenance
- tech:policy/ep-ops-07
- pt:capability/automated-testing
- tech:policy/ep-ops-08
- tech:policy/ep-ops-09
- tech:capability/observability-pattern-adoption
- tech:policy/ep-ops-10
- tech:capability/incident-practice-guidance
- pt:capability/post-incident-review
- tech:policy/ep-ops-11
- tech:capability/release-and-roll-back-practice
- tech:capability/backup-and-recovery-practice
- tech:capability/agent-action-trail-tooling
- tech:capability/agent-action-observability
- pt:capability/release-deployment
- tech:policy/ep-ops-12
- tech:capability/capacity-planning-practice
- tech:policy/ep-ops-13
- tech:capability/dependency-watch-tooling
- tech:policy/ep-ops-14
- tech:policy/ep-ops-15
- tech:subdomain/automation-agent-tooling
rule_kind: application-policy
sources:
- ontologies/management/domain-models/domain-map.md
- ontologies/technical/domain-models/domain-map.md
- ontologies/technical/domain-models/reviews/engineering-principles/principles-delivery.md
- ontologies/technical/domain-models/reviews/engineering-principles/standards-review/OUTCOME.md
---

# Engineering principles: delivery, quality and operations

Approved standard, version 1 (The Board, 15 December 2026). Each rule below is one engineering principle, with its graph node `tech:policy/ep-ops-<nn>`.

These principles say how a product answers its callers when something fails, how its contracts and tests are kept honest, and how it is run, logged and patched once it is live. They are **approved standards** (The Board, 15 December 2026; Management domain map, Decisions from review), drafted by the Delivery Practices & Tooling domain, and bind under the conditions recorded with that decision.

Three terms used throughout. A **caller** is any person, screen, service or AI agent that sends a request to a product. A **contract** is the published description of what a product accepts and answers. A **pipeline** is the automated set of checks a change must pass before it is merged or released.

## Statement

**General clause.** Legal obligations, legal holds, Business Support's security and privacy policies, and Durion's own accounting policies for its books and financial statements prevail over these rules. No rule allows a risk above the risk appetite the board of directors has approved, and each exception that leaves a risk is reported to Enterprise risk.

**Start date and transition.**
- The outcome a rule states binds from the start date, 15 December 2026, and a team meets it its own way.
- Where a rule asks a team to use a Technical Team deliverable that is not yet published, that use binds from the deliverable's publication.
- The transition never excuses a gap in a legal duty or a Business Support policy duty.
- Parts already built when the rules were approved are brought into line by a dated plan in the team's own backlog. A gap the plan lists is not a breach before the plan's date. Standards is told of the plan and does not approve it.

**Publication.** This set is published as version 1 through standards publication and versioning. A change to one rule makes a new version.

## The rules

### EP-OPS-01 Classify a failure by what the caller must do next

**Principle.** Sort every refusal by the caller's next step: a problem with who the caller is or what they may do; a collision with the record being changed (its identity, version or stage in its life); or, by default, a request a documented rule refuses. One condition gets one answer, whichever way the caller reached it, and that answer is decided where the condition is defined, not at each place it is raised.

**Why.** When each part of a product picks its own answer for the same kind of failure, callers cannot tell "try again after re-reading" from "change your request", and contract tests disagree. Deciding at each place the failure is raised lets two routes give two answers.

**Technical Team.** Publish the classification as a short decision test with worked examples. Provide a pipeline check that each documented refusal has exactly one answer. Review new refusal kinds against the test.

**Product Teams.** Apply the test to every refusal the product can give, attach the answer to the condition itself, and record any deliberate exception in the product's contract with its reason.

**Applies to.** `tech:subdomain/api-documentation-contract-tooling`, `tech:capability/api-documentation-standards`, `tech:capability/standards-check-definition`, `tech:capability/contract-compatibility-checking`, `pt:capability/contract-definition`.

### EP-OPS-02 Every failure answer has one shared shape

**Principle.** Every failure answer carries the same fields: a stable machine-readable code, a human message, the status, the time and a correlation id. Itemised detail (field errors, named conflicts, the reasons a rule refused) goes in named, shared fields of that one shape, never in a body of a service's own. Callers act on codes and on identifiers they may already see, never on the message text.

**Why.** A per-service failure body breaks every client and validator that expects the common shape. Clients that read message text break when wording changes, and free text can carry data the caller should not see.

**Technical Team.** Keep the shared shape as a reference contract and change it only by amending that one contract. Provide a check that every failure answer in a generated contract uses it.

**Product Teams.** Use the shared shape for every failure. Add a new itemised field as a named field in the shared shape, never as a body of the product's own, and offer it to the Technical Team for the reference contract; the team does not wait for the amendment before shipping. Document each item code where the product's contract lives.

**Applies to.** `tech:capability/api-documentation-standards`, `tech:capability/contract-compatibility-checking`, `tech:capability/documentation-and-permissions-checks`, `pt:capability/contract-definition`.

### EP-OPS-03 "Not here yet" is not "not there"

**Principle.** When a product cannot tell whether a record is missing or simply has not reached it yet, or when an outside source it depends on gives no usable answer, it says "unavailable, retry after this long" with a code naming what is pending. It never reports absence it cannot prove. An answer the source did give, however thin, is reported as that answer.

**Why.** A copy of data that arrives later is never known to be complete. Answering "does not exist" from it tells callers to give up on records that will appear in seconds.

**Technical Team.** Include the rule and its one narrow exception pattern (a permanent "nothing linked to you" state on a read about the caller themself) in the reference patterns. Show it in contract examples.

**Product Teams.** Where the product reads data it receives later from another product or an outside source, give the "retry after" answer and a code, and keep "not found" for what the product can prove.

**Applies to.** `tech:capability/api-documentation-standards`, `tech:capability/reliability-practice-guidance`, `pt:capability/contract-definition`.

**See also.** EP-ARC-12 (the server degrades or refuses rather than inventing an answer) and EP-UX-09 (what the screen shows). This principle covers the answer code for "not here yet".

### EP-OPS-04 No failure leaves a product unhandled

**Principle.** Every service has a shared last-resort handler that turns any unexpected failure into the common failure shape, with a generic message and a correlation id, and logs the full detail under that id. Server faults are never reported as the caller's fault, and values the caller sent are never echoed back. A build check, not memory, makes sure the handler is present.

**Why.** Unhandled failures come back as bare, identical errors that take hours to trace. A copy of the handler in each service drifts. Echoing input can leak data.

**Technical Team.** Provide the last-resort handler as a reusable component and a pipeline check that fails a service without it. Publish the mapping from storage-rule failures (duplicate, missing value, broken reference) to the classification of EP-OPS-01.

**Product Teams.** Use the shared handler, or one of the team's own that passes the same check; keep the product's own specific mappings in front of it. Do not switch the check off outside tests.

**Applies to.** `tech:subdomain/ci-cd-practices-pipeline-tooling`, `tech:capability/pipeline-tooling-provision`, `tech:capability/standards-check-definition`, `pt:capability/delivery-pipeline-operation`.

### EP-OPS-05 One correlation id follows a request everywhere

**Principle.** Every request carries a correlation id: the caller's own if it sent one, otherwise one the product makes. The id comes back in the answer and the failure body and appears on every log line and trace the request causes.

**Why.** Without one shared id, tying a user's complaint to the logs of several services is guesswork. With it, an incident that took hours takes minutes.

**Technical Team.** Make correlation part of the observability reference pattern and of the monitoring tooling it provides. Check for the id in the failure shape and the log format.

**Product Teams.** Pass the id on to every service and outside call the product makes, and quote it in incident records.

**Applies to.** `tech:subdomain/reliability-observability-practices`, `tech:capability/observability-pattern-design`, `tech:capability/monitoring-tooling-provision`, `pt:capability/reliability-monitoring`, `pt:capability/incident-response`.

### EP-OPS-06 An API description is a complete contract, generated from the code

**Principle.** Every operation a product publishes has a short title, a stable unique name, the permission it needs, every input described with its format and limits and an example, and every answer it can give. Its description is enough on its own for a person or an AI agent to call it correctly: what it does, when to use it and when not, what must already be true, what inputs it needs, what else it changes, and how to recover from each refusal. The description is generated from the code, never written by hand, and the pipeline rejects one that is incomplete.

**Why.** A thin description makes agents pick the wrong operation and leaves people reading code. A hand-written description describes a contract the code does not have and is lost at the next generation. An operation with no stated permission cannot be safely offered as an agent tool.

**Technical Team.** Maintain the documentation standard with a template and examples, the generator, and the pipeline check. Put an operation into a tool catalog only if the permission it states is defined in the published permissions catalog. Build the tool catalog only from the generated description and that permissions catalog, never from hand-written text. Score description quality where the catalog is published.

**Product Teams.** Document each operation in the code to the standard, publish the generated description with the change that alters the contract, and fix check failures before merging. Describe asynchronous messages in a versioned contract of their own.

**Applies to.** `tech:subdomain/api-documentation-contract-tooling`, `tech:capability/api-documentation-standards`, `tech:capability/openapi-specification-generation`, `tech:capability/documentation-and-permissions-checks`, `tech:capability/mcp-tool-catalog-generation`, `tech:capability/mcp-catalog-refresh`, `pt:capability/mcp-catalog-generation`, `pt:capability/permissions-catalog-maintenance`.

### EP-OPS-07 Tests are bound to the real contract

**Principle.** Test data is declared as the real type it stands for, so a field that does not exist, or a missing required field, fails before the test runs. Every public method that calls another service has at least one test that checks the full call: which operation, which address, every argument in order, and that values the user typed are safely encoded.

**Why.** Test data with made-up fields passes against things that do not exist, so the test gives false confidence and misses real changes to the contract. An unchecked argument list lets a reordered argument slip through unnoticed.

**Technical Team.** Provide test helpers and generated test-data builders from the published contracts, and a pipeline rule that flags untyped test data. Add the rule to the review checklist it publishes.

**Product Teams.** Type all test data against the generated contract types, re-check test data when the contract changes, and treat a missing call test for a new public method as a blocking review finding.

**Applies to.** `tech:subdomain/ci-cd-practices-pipeline-tooling`, `tech:capability/pipeline-tooling-provision`, `tech:capability/contract-compatibility-checking`, `pt:capability/automated-testing`.

### EP-OPS-08 A test counts only if it is shown to fail

**Principle.** Every guard, branch, refusal or fix a change adds has a test that has been seen to fail when that change is reverted, and the change records that this was checked. Both sides of every split are tested, including the refused side. Tests of ordering or "still waiting" behaviour use answers that arrive later, not at once. Tests of what users read use the real, shipped text.

**Why.** An audit found half of deliberate breakages passed the whole test suite, and one test asserted a bug as intended. Tests that answer instantly can never reach a "waiting" guard, and tests against a pasted copy of the text check nothing users see.

**Technical Team.** Provide a reusable revert-and-rerun ("mutation check") tool for each kind of stack it supports, and demonstrate it. Put load-bearing tests on its review checklist.

**Product Teams.** Run the revert check for every guard and every review fix, say so in the change description, and treat a missing load-bearing test as blocking.

**Applies to.** `tech:subdomain/ci-cd-practices-pipeline-tooling`, `tech:capability/pipeline-tooling-provision`, `pt:capability/automated-testing`.

### EP-OPS-09 Log meaningful events; control cost downstream, not at the source

**Principle.** Live environments log operationally meaningful events (state changes, outside calls, business events, each with its correlation id) at the normal level, in a structured, machine-readable format. Detailed debug logging is never a standing setting there, and noisy third-party components are capped at warnings. Log cost is managed in the log pipeline (shorter keeping for routine lines, sampling, a volume budget per service), never by sampling security or audit logs, and a service over budget gets its logging fixed rather than silenced. The last test environment before live logs the same way as live.

**Why.** Turning logging down at the source loses the lead-up to a failure for good. Standing debug logs cost a lot, bury the signal and can leak data. Without structure, sampling and tiered keeping cannot be done.

**Technical Team.** Publish the level baseline per kind of environment, the structured format, and log-pipeline patterns for tiers, sampling and budgets. Provide a pipeline check that fails standing debug settings or unstructured output in live configuration.

**Product Teams.** Set the baseline in every live environment, keep security, audit, start-up and designed health warnings at their levels, and review high-volume lines against the budget. How long logs are kept, and what may never be logged, follow Business Support's privacy and security policies and the records rules as they are.

**Applies to.** `tech:subdomain/reliability-observability-practices`, `tech:capability/observability-pattern-design`, `tech:capability/monitoring-tooling-provision`, `tech:capability/observability-pattern-adoption`, `pt:capability/reliability-monitoring`.

### EP-OPS-10 In an incident, act first and review after

**Principle.** During a live incident, the person on call may temporarily raise the detail of one named component's logging, in any environment, without asking first. The change cannot outlive a restart, is noted on the incident record, is undone when the investigation ends and is reviewed afterwards. A standing change finer than the baseline needs a recorded sign-off. Logging whose extra detail could only be data barred from logs cannot be raised at all. Raised logging still obeys what may never be logged and is deleted by the retention schedule. If the incident may be a security incident, Security operations & incident response is told at once, and its logs are kept as security-incident logs.

**Why.** Approval gates slow incident response. Temporary settings that become permanent are how debug logging leaks into live. Some detail is never safe to write, so the safeguard must be in the code, not in people's memory.

**Technical Team.** Include temporary elevation, its record and its review in the incident practice guidance. Provide a way to fix chosen components at a level no setting can raise.

**Product Teams.** Use elevation only for an incident or investigation, record and revert it, review it in the post-incident review, and list the components whose logging is held down. Until the sign-off role is agreed, the sign-off for a standing change is a recorded decision of the product's team.

**Applies to.** `tech:capability/incident-practice-guidance`, `tech:capability/monitoring-tooling-provision`, `pt:capability/incident-response`, `pt:capability/post-incident-review`.

### EP-OPS-11 Automated operations act inside a safety contract

**Principle.** Automated operational changes (clean-up, resizing, restarts, pre-loading caches) may run without human approval only if each one is checked first, held to a health test, watched for a settling period, reverted automatically to the last known-good setting if the test fails, then barred from repeating on that target for a while; a failed revert freezes the environment. Every action leaves a machine-readable after-action record, people are told only of anomalies, and changes that are hard to undo stay recommendations for a person to carry out. Recovery data is deleted only after a restore from what remains has been shown to work. If an automated action loses or corrupts customer data without a security breach, the Product Team reports it to Enterprise risk.

**Why.** Running each environment by hand does not grow with the number of customers, and approval queues bring that toil back. Safety comes from automatic checks and reverts, and evidence comes from the records.

**Technical Team.** Publish the action contract and the after-action record format as reference patterns, demonstrate them in its sandboxes, and provide tooling that writes and summarises the records. It runs nothing in production.

**Product Teams.** Run their own automated operations inside this contract, rehearse each action in a test environment first, and keep the records with their operations evidence.

**Applies to.** `tech:capability/reliability-practice-guidance`, `tech:capability/release-and-roll-back-practice`, `tech:capability/backup-and-recovery-practice`, `tech:capability/agent-action-trail-tooling`, `tech:capability/agent-action-observability`, `pt:capability/delivery-pipeline-operation`, `pt:capability/release-deployment`.

### EP-OPS-12 Save money only inside a stated readiness target

**Principle.** A product may scale down when quiet only against a stated, measured readiness target (for example, how fast it must be back to full capacity when demand returns). When the target is missed, cost gives way to readiness automatically, never the reverse. Operating decisions read versioned, named measures rather than raw data, are written without reference to a particular hosting platform, and read operational data only, never customers' business records. Measures broken down per customer are kept to a bounded number.

**Why.** Running at peak size all day wastes money, and saving money without a limit puts the first busy minutes at risk. Decisions tied to raw data or one platform break when either changes. Operations tooling that reads business data widens who can see it.

**Technical Team.** Include readiness targets, versioned measures and platform-neutral policies in the reliability and capacity guidance, with a worked example.

**Product Teams.** State the readiness target, check it before enabling any scale-down, and report savings and target misses together.

**Applies to.** `tech:capability/capacity-planning-practice`, `tech:capability/reliability-practice-guidance`, `tech:capability/monitoring-tooling-provision`, `pt:capability/reliability-monitoring`.

### EP-OPS-13 Fix a vulnerable component once, where its version is managed

**Principle.** A known vulnerability in a third-party component is a finding about the whole product, not the part the scanner named. Fix it at the highest place that sets the version: first upgrade whatever brings the component in, then one central override, and a local change only for a component one part alone uses. All parts share one version. Every override states why it exists and when it goes, and is removed once the upstream version catches up; a pipeline check enforces both.

**Why.** Fixing each part separately creates many copies of one fix and parts on different versions. An override that outlives its reason becomes a downgrade. Often the upstream fix already exists and nobody was told.

**Technical Team.** Provide the dependency-watch tooling: automatic update requests, grouped; findings filed per component, not per part; and a check for stale overrides and local shadows of a shared version.

**Product Teams.** Turn on the tooling, take the upstream upgrade first, keep overrides in one central place in the product's own build, each annotated, and remove stale ones when they upgrade.

**Applies to.** `tech:capability/dependency-watch-tooling`, `tech:capability/pipeline-tooling-provision`, `pt:capability/delivery-pipeline-operation`; it works with `bss:capability/vulnerability-tracking`.

### EP-OPS-14 A breaking upgrade is planned work, and exceptions expire

**Principle.** When the only fix is a breaking upgrade, take the nearest safe release now, open dedicated upgrade work aimed at the current major line, and record what remains as an exception, using the exception record of EP-ARC-04 (reason, recorded decision, owner, review or expiry date). What this principle adds: a vulnerability exception names the upgrade work that removes it, is tied to the affected version, and expires sooner the more severe the finding; renewing it is a new decision. The most severe findings, and serious ones reachable from outside without logging in, get no exception: they get the upgrade first.

**Why.** Breaking upgrades done inside a quick fix get poor review. Exceptions with no date are forgotten. Landing on an already outdated line means paying for the move twice.

**Technical Team.** Provide the shared format for vulnerability exceptions and a pipeline check that fails on an expired exception or one with a missing field. The severity limits and the expiry period for each severity are set by Business Support's Security policy & risk. Accepting a remaining risk beyond the planned upgrade is an exception that only Security policy & risk grants, time-limited and resting on a recorded security risk assessment and within the risk appetite the board of directors has approved. Each exception is reported through `bss:capability/vulnerability-tracking`. Until the figures are published, this principle carries no numbers.

**Product Teams.** Follow the order above, keep exceptions in the product's own exceptions file, in the shared format, and plan the upgrade work in their own backlog. The severity limits, expiry periods and who accepts the risk bind only once Business Support's security policy sets them.

**Applies to.** `tech:capability/dependency-watch-tooling`, `tech:capability/release-and-roll-back-practice`, `pt:capability/delivery-pipeline-operation`; it works with `bss:capability/vulnerability-tracking`.

### EP-OPS-15 Agents act unasked only on routine, rule-given steps

**Principle.** An AI agent working the delivery queue applies, without asking, the fixes a written rule gives it, and lets the pipeline prove them. It stops and asks before a breaking upgrade, before a change whose scope it cannot show, before any step outside the permissions it was granted, and before accepting any risk, and it records each stop with what it needs from a person.

**Why.** Agents stall, or each make their own choice, when no written rule answers a recurring question. Risk acceptance and breaking changes need a person's judgement.

**Technical Team.** Write each delivery rule so that it says which steps an agent may take alone and where it must stop, and record agent actions and stops in the action trail.

**Product Teams.** Give agents that work on their product only the delivery rules that state these limits, and answer agent stops promptly.

**Applies to.** `tech:subdomain/automation-agent-tooling`, `tech:capability/dependency-watch-tooling`, `tech:capability/agent-action-trail-tooling`.

## Where it comes from

The principles were drawn from architecture decision records of a product Durion's founders built, kept as general lessons without naming any technology (Technical domain map, "How do Positivity's architecture decision records (ADRs) become part of this ontology?"). The Management agents agreed them as standards in three consent rounds, with the changes listed in [`OUTCOME.md`](../../domain-models/reviews/engineering-principles/standards-review/OUTCOME.md); the CTO agent agreed; The Board approved them on 15 December 2026 (Management domain map, "Are the engineering principles approved as standards?"). The working file is [`principles-delivery.md`](../../domain-models/reviews/engineering-principles/principles-delivery.md).

## Standing of this entry

Accepted: an approved standard Durion chose for itself (an application policy, not an external constraint). It binds the Technical Team and Product Teams under the conditions above. A capability, subdomain or domain named in a rule's "Applies to" is `governed_by` that rule in the graph, except Business Support's own nodes, whose security and privacy policies prevail and which are named in the text only.

## Not settled by this rule


1. **EP-OPS-14 figures and risk owner.** Business Support's Security policy & risk has not yet published the severity limits, the expiry periods per severity or the risk-assessment route. Until it does, the principle carries no numbers.
2. **A general exception route.** Settled (The Board, 15 December 2026): every security and privacy policy has one exception route, decided by Security policy & risk with one exception record; Standards is told where an approved standard is touched. This applies to EP-OPS-14 and EP-SEC-15.
3. **Delegated risk acceptance.** Whether accepting a risk may ever be delegated to an agent (EP-OPS-15) is a security-policy question for `bss-data-management-security`.
4. **Testing practice has no Technical capability.** EP-OPS-07 and EP-OPS-08 rest on `pt:capability/automated-testing` only.
5. **Sign-off roles.** Who signs off a standing log change (EP-OPS-10) is still a role question, parked in the Management domain map's open questions. Settled for now: until the role is agreed, the product's team signs off by recorded team decision (The Board, 15 December 2026).
6. **Records rules.** Whether Records management & retention's rules should repeat the recovery-data and data-loss wording of EP-OPS-11 needs agreement from `bss-data-management-security`.
