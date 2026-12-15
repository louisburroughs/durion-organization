---
id: mgmt:catalog/capability/workplace-user-support
status: accepted
steward: mgmt:role/workplace-support-agent
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/workplace-user-support]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations, Workplace technology & support; Decisions from review, who runs workplace technology and buys for the corporation; who declares and coordinates an emergency; where granting a new employee's access sits, 4 December 2026)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md (Equipping a new joiner, stage 6; Resolving a workplace support request)
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
  - mgmt:catalog/contract/joiner-and-leaver-setup
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 15)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-082)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 15)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 3)
---

# Workplace user support

Helping the people who use the corporation's devices, software and services when something goes wrong or they need assistance.

**Scope of this draft.** Written for the journey *Equipping a new joiner* (`mgmt:journey/workplace-joiner-equipping`, stage 6, "First-day support"): a new employee who has a problem with, or needs help with, the workplace device, the company software or the accounts on the first day. The same capability resolves every workplace support request (`mgmt:journey/workplace-support-request`); vendor escalation, lost or stolen devices and the measurement of support are not described here.

## Where it sits

Workplace technology & support subdomain, Shared Operations domain, Management Team: "support for the people who use them, within Business Support's security and access policies" (Management domain map). A subdomain says where the responsibility lives; it does not act.

What it does not hold:

- **Granting access.** Access is granted, reviewed and revoked in Business Support's Identity & access management (Decisions from review, 4 December 2026).
- **Security incidents.** Business Support handles its security incidents below the level of a declared emergency (Decisions from review, "Who declares and coordinates an emergency..."); the support journey hands a suspected one to Security incident response (`bss:capability/security-incident-response`).
- **Explaining the security policies.** In this journey's stage 6 that is Business Support's Security awareness guidance (`bss:capability/security-awareness-guidance`), listed beside this capability.
- **How support is offered and measured.** That is Workplace service management ([Workplace service management](workplace-service-management.md), same subdomain).

## Roles

- Accountable: Workplace support agent (`mgmt:role/workplace-support-agent`).
- Contributing: Workplace technology administrator (`mgmt:role/workplace-technology-administrator`; resolution of requests that need administrative access).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-autonomous, with AI-assisted and AI-led and human-approved secondary modes (confirmed 9 December 2026, mgmt-082). The rule that an AI-autonomous capability allows only review after effect is kept for reversible, inward effects; a person's confirmation before an irreversible or outward effect (disposal, payment, account closure, device wipe) is shown as the AI-led and human-approved secondary mode, with an approve operation before the effect. Provider: in-house. Reason given in the graph: AI can resolve most support requests within set limits; a person takes the cases it cannot, and outcomes are reviewed afterwards. The limits are not set anywhere in the repository.

## Starts when

A person reports a fault or asks for help or a change with workplace technology (trigger of *Resolving a workplace support request*). In this journey: the new employee does so on the first day, after the device, the accounts and the company software are set up and recorded (stages 2 to 5).

## Ends when

The problem is resolved or the request fulfilled, and the person confirms (outcome of *Resolving a workplace support request*). For the joiner journey, the outcome is a joiner able to work "from day one".

## Exceptions

None of these is settled by a recorded decision; each is an open question.

- What the limits set for AI in the capability's approved offering are is not yet stated.
- The request needs administrative access: it passes to the Workplace technology administrator (graph relation, candidate).
- The person does not confirm, or withdraws the request.
- The new employee cannot reach support at all because the device or the accounts do not work.
- The fault lies with a vendor (escalation is a later stage of the support journey, with Corporate vendor management).

Settled by a recorded decision:

- The request cannot be resolved within the limits set for AI: a person takes it (graph mode reason, candidate). The limits are those of the capability's approved offering (decisions-steward-survey.md, Shared Operations 15).
- A resolution worked by AI with no person present would have an effect that cannot be undone or that reaches outside (such as wiping a device or ordering a replacement): a person confirms it first (Shared Operations 15; needs agreement from `mgmt-finance-investor-relations` and `bss-coaching-advice`). "Outward" is read as an effect Durion starts on its own authority; a charge the paying customer starts and confirms, within the approved offering, runs unattended (conflict 15). This capability keeps Shared Operations 15 as applied here; billing itself is Finance & Investor Relations'. No separate cap is required on a first fee within the approved offering; an optional cap is one value in `mgmt:capability/billing-service-configuration`, with a person confirming any charge above it, and this capability owns none (open point 3).
- The person needs access that the accounts do not have: support grants none; access is granted in Identity & access management.
- A security incident is suspected: it is Business Support's to handle, not support's. How it is handed over has no context-map row.

## Rules it depends on

- [Workplace technology stays within Business Support's security and access policies](../policies/workplace-technology-within-security-and-access-policies.md) (Management Team, draft): support is given within those policies.
- [Access follows access policy](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md) (Business Support Team, draft).

## Used by

- `mgmt:journey/workplace-joiner-equipping`, stage 6, "First-day support".
- Also, per the graph, and not covered by this draft: `mgmt:journey/workplace-support-request` (stages 1 and 2), `mgmt:journey/lost-or-stolen-device` (stage 1), `mgmt:journey/device-lifecycle-and-disposal` (stage 3) and `mgmt:journey/vendor-performance-issue` (stage 1).

## Specification

[`../specifications/workplace-user-support.feature`](../specifications/workplace-user-support.feature)

## Contract

[`../contracts/workplace-user-support.md`](../contracts/workplace-user-support.md) (draft)

## Open questions

1. **The limits within which AI resolves a request on its own.** Decided (Shared Operations 15) that they are set in the capability's approved offering, read here as the support offering approved in Workplace service management, and that a person confirms each irreversible or outward effect. What the offering states is not yet recorded, so no rule yet says which requests a person must take.
2. **What first-day support adds to an ordinary support request.** The stage lists the capability with no gap and no description: whether support reaches out to every new employee on the first day, or only answers when asked, is not recorded.
3. **How a new employee asks for help when the device or the accounts do not work**, and whether support may talk to a person before the first day.
4. **The hand-over of a suspected security incident** to Business Support's Security incident response has no context-map row; nor does the request for access to Identity & access management from support (the rows with Business Support carry the joiner and leaver signals and accounts, agreed security events from corporate systems, the privileged access register, hold notices, the security and access policies and break-glass requests; whether the security-events row carries a suspected incident from support is open).
5. **How support and Security awareness guidance work together in stage 6** (one after the other, or support passing the guidance on) is not recorded.
6. **What is kept about a support request**, and for how long. A request names the person and may describe what they were doing; the retention schedule reaches "everything Durion holds" (Decisions from review) and no rule for support records is in the repository.
7. **When the person does not confirm**: whether a request closes without confirmation, and after what, is not recorded.
8. **Who reviews outcomes afterwards, and how often.** The graph's reason says outcomes are reviewed; this draft names the accountable role as reviewer.
