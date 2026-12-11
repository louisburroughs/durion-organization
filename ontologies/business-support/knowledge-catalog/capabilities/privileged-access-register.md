---
id: bss:catalog/capability/privileged-access-register
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/privileged-access-register]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Data Management & Security; Decisions from review, emergency access, and key-person dependency)
  - ontologies/business-support/domain-models/context-map.md (Security policy & risk to Identity & access management, access policies)
  - ontologies/business-support/domain-models/journey-map.md (Granting, changing and removing a person's access, stages 4 and 6)
  - ontologies/management/domain-models/domain-map.md (Decisions from review, emergency access)
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/knowledge-graph/graph.yaml
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/policy/emergency-access-not-held-in-identity-access-management
  - bss:catalog/capability/access-provisioning
  - bss:catalog/capability/access-revocation
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 9)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-058)
---

# Privileged access register

Keeps a record of who holds administrative access to Durion's critical systems, accounts and shared secrets, and flags any held by a single person or team.

This entry is written for one journey only: a person who gains privileged access, and later leaves (`bss:journey/person-access-lifecycle`, stage 4, "Recording of privileged access", and stage 6, "Retirement of the identity and handover of shared secrets"). The privileged access of services and AI agents, the access review and the security risk assessment that also use the register are not covered here.

The capability is a proposal in the graph (`basis: proposal`); no domain map names it.

## Where it sits

Identity & access management subdomain, Data Management & Security domain, Business Support Team: "Granting, reviewing and revoking access across Durion" (Business Support domain map). (A subdomain says where the responsibility lives; it does not act.) The access policy for privileged accounts is set in Security policy & risk, in the same domain (graph: "source of the access policy for privileged accounts"; context map: "access policies").

The register is a record. It holds no emergency (break-glass) access: that is held in the Management Team's Workplace technology & support ([emergency access is not held in Identity & access management](../policies/emergency-access-not-held-in-identity-access-management.md)). The graph relates the register to that subdomain for "break-glass access for the accounts the register flags". A break-glass use there follows a two-person rule (The Board, 10 December 2026, C-17): the team that depends on the account asks, a holder of a different role approves, and the administrator who carries it out never approves their own request. **Which roles** (The Board, 10 December 2026, R-32, mgmt3-110): by case, the team's responsibilities role or the owning function requests; the team's consensus (recorded by its Consensus facilitator) or the owning function authorises; a Workplace technology & support role carries it out, not Business Support's Access administrator (The Board, K-13, 10 December 2026, replacing the Access administrator in R-32). The rule is applied in `mgmt:capability/break-glass-access-custody`, not in the register. Because a Workplace technology & support role carries out the use, the emergency access stays held there and no Business Support role uses it (K-13), in line with [emergency access is not held in Identity & access management](../policies/emergency-access-not-held-in-identity-access-management.md). **Who asks, by team** (The Board, R-06, fourth open register, 11 December 2026): in Business Support, `bss:role/bss-tmlu-record-keeper` asks when a member who holds a critical account is absent or has left and the cover plan needs it, and never authorises its own request; in a Product Team, `pt:role/tmlu-steward` asks, the team's consensus recorded by `pt:role/consensus-facilitator` authorises, and `pt:role/continuity-steward` says whether the account is a tracked key dependency. The register itself asks for and authorises nothing.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Access administrator (`bss:role/access-administrator`).
- Contributing: Security risk architect (`bss:role/security-risk-architect`), for "access policy for privileged accounts and risk rating of single-holder dependencies".

## How it is done

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: the register is generated from access systems, and single-holder flags follow a simple rule.

## Starts when

- **Stage 4.** A person holds administrative access to a critical system, account or shared secret: after access is granted (stage 2) or changed (stage 3). In access provisioning, privileged access is granted only once a role approves it ([Access provisioning](access-provisioning.md)).
- **Stage 6.** A person who is recorded as a holder has left, and their access has been removed (stage 5).
- Open: which fact brings the register up to date. The graph says it "is generated from access systems" and, for a Product Team, from DevOps's "declaration of the production and vendor admin accounts its team holds"; no context-map row carries a declaration (Open question 2).

## Ends when

The register shows who holds each piece of administrative access it covers, and every critical system, account or shared secret held by a single person or a single team is flagged.

## Exceptions

Settled by a recorded decision or the graph:

- The register grants and removes no access; it keeps a record (graph description). Granting is [Access provisioning](access-provisioning.md); removing is [Access revocation](access-revocation.md).
- The register runs by rule and waits for no role's approval (graph mode and reason, candidate).
- Emergency (break-glass) access for an account the register flags is not arranged here; the matter is pointed to Workplace technology & support (Decisions from review; graph relation).
- **A single-holder flag goes to the holding team, not to Enterprise risk** (decided 7 December 2026, Business Support decisions from the steward survey, Data Management & Security 9). This keeps the register in line with the decision that nobody holds the company-wide view of key-person dependency.
- **Before a holder leaves**, the team names sole-held access and shared secrets in its handover and finds a second holder before the access is removed; Identity & access management changes shared secrets at revocation ([Access revocation](access-revocation.md)) (Data Management & Security 9).
- **Who may read the register**: the holding team (for what it holds) and Workplace technology & support (for break-glass), besides Identity & access management (Data Management & Security 9).

Not settled; each is an open question:

- What counts as administrative access, a critical system or a shared secret.

## Rules it depends on

- [Access follows access policy](../policies/access-follows-access-policy.md) (Business Support Team, draft). The access policy for privileged accounts is not written.
- [Emergency access is not held in Identity & access management](../policies/emergency-access-not-held-in-identity-access-management.md) (Business Support Team, draft).
- Business Support domain map, Decisions from review: "Who holds the company-wide view of key-person dependency?" "Nobody centrally. Each team manages its own." Not a catalog entry. How it fits a register that flags single-holder access across Durion is Open question 4.

No rule in a catalog says that privileged access must be recorded, or that a single holder is not allowed; the graph description is the only source, and it is a candidate.

## Used by

- `bss:journey/person-access-lifecycle`, stage 4, "Recording of privileged access"; and stage 6, "Retirement of the identity and handover of shared secrets", beside [Identity lifecycle management](identity-lifecycle-management.md) and Member departure handover (Business Support Team and Management Team).
- Also, per the graph and not covered by this entry: `bss:journey/agent-and-service-identity-lifecycle` (stage 4), `bss:journey/access-review-cycle` (stage 1), `bss:journey/security-risk-assessment-cycle` (stage 2), and any other journey the graph lists.

## Specification

[`../specifications/privileged-access-register.feature`](../specifications/privileged-access-register.feature)

## Contract

[`../contracts/privileged-access-register.md`](../contracts/privileged-access-register.md) (draft)

## Open questions

1. **What the register covers.** "Administrative access", "critical systems" and "shared secrets" are not defined; the glossary says of Privileged access that "what counts as privileged is not defined". The access policy for privileged accounts is not written.
2. **How the register learns of access it cannot see.** The graph has a Product Team's DevOps declare "the production and vendor admin accounts its team holds"; the context maps carry only "access requests" between Identity & access management and Product Teams and the Technical Team. No row carries a declaration, and nothing is recorded for accounts held in the Management Team or in Business Support itself.
3. **Where a flag goes.** Decided (Data Management & Security 9): to the holding team, not to Enterprise risk. The graph's relation to Enterprise risk as "destination of single-holder dependencies, as a risk" now states an old position. Still open: the context-map rows that carry a flag to the holding team (Product Teams, Technical Team, Management Team) and the read access of Workplace technology & support (needs agreement from `mgmt-shared-operations`, `pt-product-development` and `bss-team-management`).
4. **The register and the decision on key-person dependency.** Settled by Data Management & Security 9: flags go only to the team that holds the access, so the register is not a company-wide view held by anyone.
5. **Shared secrets on departure.** Decided (Data Management & Security 9): the team names them in its handover, and Identity & access management changes them at revocation. The register only records holders.
6. **Access left with no holder.** Decided (Data Management & Security 9): the team finds a second holder before the access is removed. What the register shows if that fails is not recorded.
7. **Whether the register holds the secrets themselves.** The graph says it records who holds them. Where shared secrets are kept is not recorded.
8. **Who may read the register.** Decided (Data Management & Security 9): the holding team and Workplace technology & support (for break-glass). Which roles in the holding team is a role question, not recorded. **Where the flag goes** (open register bss-058, decided 9 December 2026): the single-holder flag from this capability goes to Membership & hiring in the Product Team, the Technical Team and the Management Team (the team's side of a departure and its handover); the Management Team's break-glass reader is Workplace technology & support.
9. **Order at stage 6.** No source orders the register's update against the retirement of the identity or the team's handover.
10. No outside evidence has been gathered on recording privileged access (US first, then Canada), and no security standard's requirement is cited; see the run notes, `evidence_needed`.
