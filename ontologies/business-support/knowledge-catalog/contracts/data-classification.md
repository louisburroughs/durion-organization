---
id: bss:catalog/contract/data-classification
status: accepted
steward: bss:role/data-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/data-classification
graph_nodes: [bss:capability/data-classification]
sources:
  - bss:catalog/capability/data-classification
  - bss:catalog/specification/data-classification
  - bss:catalog/policy/procurement-advice-is-advisory
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/policy/data-classified-in-four-classes
  - bss:catalog/contract/vendor-security-requirements
  - bss:catalog/contract/data-protection-impact-checks
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 12)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 18)
---

# Data classification: capability contract

Promises the subdomains of Data Management & Security, and through them the team checking a vendor, an approved classification of the data a vendor will touch, so that the privacy, retention and security controls that apply to it are known. A classification stands only once the Data steward has approved it, and it chooses no vendor and sets no control. Written for one journey: *Checking a vendor against security and privacy requirements* (`bss:journey/vendor-security-assessment`, stage 2).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* The description of the data the vendor will touch | Which kinds of Durion data the vendor will touch | Open: the buying team, Vendor security requirements guidance or Service request intake; no context-map row carries it into Data governance & stewardship (open question 3) | no (kinds of data, not values) | always |
| The classification scheme | The levels and the criteria a classification is proposed against | Data governance & stewardship, with the Security risk architect, the Privacy officer and the Records manager contributing (graph). The four classes are set (`bss:catalog/policy/data-classified-in-four-classes`); the criteria for each class are open (open question 1) | no | always |
| The Data steward's approval | That the Data steward approved the proposed classification, or did not | Data steward | no | before a classification stands |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The proposed classification | The level proposed for the data and the criteria it rests on | Data steward | no |
| The approved classification | The level of the data the vendor will touch | Security policy & risk (Security risk architect) and Vendor security liaison, for applying the vendor security requirements; Privacy & data protection (Privacy officer), for the privacy check; all inside the domain's shared kernel | no |

## Preconditions

1. The data the vendor will touch has been described for a vendor check (scenario "A classification stands only once the Data steward has approved it", Given; journey trigger).
2. A classification scheme exists to propose against (same scenario, Given; graph mode reason). The four classes are set (`bss:catalog/policy/data-classified-in-four-classes`); their criteria are not recorded (open question 1).
3. To rely on a classification: the Data steward has approved it (scenario "A classification stands only once the Data steward has approved it").

## Guarantees

1. *Proposed.* No proposal is relied on as a classification until the Data steward has approved it ("A classification stands only once the Data steward has approved it"; graph mode, candidate).
2. The approved classification is available to the Security risk architect and the Vendor security liaison applying the vendor security requirements, and to the Privacy officer for the privacy check ("The approved classification is available to those who apply the controls").
3. A classification chooses no vendor and approves or refuses no purchase; the decision is the buying team's ("A classification chooses no vendor and approves no purchase"; `bss:catalog/policy/procurement-advice-is-advisory`).
4. A classification sets and changes no control; the controls come from the published security and privacy policies and the retention schedule ("A classification sets no control").
5. The approved classification of the data a vendor will touch decides which vendor security requirements apply, and is available before they are applied ("The classification sets which vendor security requirements apply"; Data Management & Security 12).
6. The sensitivity of personal data a team keeps from research and assessments is that of the approved classification ("The sensitivity of research and assessment data follows the classification"; Data Management & Security 18).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A classification is to be relied on and the Data steward has not approved it | `bss.not-ready.data-classification-not-approved` | Nothing is relied on as a classification (guarantee 1) | Waits for the approval |
| *Proposed.* The Data steward does not accept the proposed classification | `bss.declined.data-classification-not-accepted` | No classification stands; the request stays open | Proposes a changed classification |
| *Proposed.* A classification is to be proposed and no criteria for the classes are recorded | `bss.undecided.classification-scheme-not-defined` | Nothing is proposed as a classification | Stops and raises the open question (open question 1) |
| *Proposed.* The data the vendor will touch has not been described | `bss.not-ready.data-to-classify-not-described` | Nothing is proposed | Has the data described, then asks again |
| The classification is asked to decide whether the team may buy from the vendor | `bss.declined.vendor-check-is-not-a-purchase-decision` (existing) | Nothing is decided about the vendor (guarantee 3) | The team decides, with the result in hand |
| *Proposed.* The description of the data is to pass into Data governance & stewardship from outside the domain and no hand-over is defined | `bss.undecided.data-classification-handover-message` | The approval, if made, is recorded; nothing is reported as received by assumption | Stops and raises the open question (open question 3) |

## Rules enforced

- `bss:catalog/policy/procurement-advice-is-advisory`: guarantee 3 and its error.
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team` and `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: guarantee 4 (the controls come from them, not from the classification).
- `bss:catalog/policy/data-classified-in-four-classes`: precondition 2.
- *Proposed.* The graph's mode (AI-led and human-approved, candidate): guarantee 1.

## Related capabilities

Edges to capabilities of this journey only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Data classification | precedes | Vendor security requirements (`bss:capability/vendor-security-requirements`) | The classification sets which requirements apply (Data Management & Security 12); replaces `parallel_with` |
| Data classification | precedes | Data protection impact checks (`bss:capability/data-protection-impact-checks`) | Stage 2 comes before stage 3. The check's contract takes "how it is classified" as an input among the data inventory facts, needed "when the plan touches data already held", not as a precondition; so mere order |

## Links

- Capability entry: [`../capabilities/data-classification.md`](../capabilities/data-classification.md)
- Specification: [`../specifications/data-classification.feature`](../specifications/data-classification.feature)
- Rules: [`../policies/procurement-advice-is-advisory.md`](../policies/procurement-advice-is-advisory.md), [`../policies/privacy-requirements-published-once-for-every-team.md`](../policies/privacy-requirements-published-once-for-every-team.md), [`../policies/retention-schedule-and-legal-holds-reach-everything.md`](../policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Business Support decisions from the steward survey, Data Management & Security 12 and 18 (7 December 2026).
- Cross-domain contracts it relies on: none. The classification passes inside the Data Management & Security shared kernel. No context-map row carries the description of the data in from Procurement Advisory, Service Management or a Product Team (open question 3).

## Open questions

1. Settled (The Board, 15 December 2026): four classes, Public, Internal, Confidential and Restricted. Still open: the criteria for each class, and which subdomain holds the data classification policy (entry, open question 1).
2. Whether classification sits in Data governance & stewardship (graph) though the domain map's row does not name it (entry, open question 2).
3. How the description of the data a vendor will touch reaches the Data steward, and from whom (entry, open question 4).
4. Decided (Data Management & Security 12): the classification comes before the vendor security requirements are applied (entry, open question 5).
5. What follows a disagreement between the Data steward and a contributing role, or a classification nobody approves (entry, open question 6).
6. Whether the vendor's own data handling changes the classification of Durion's data, or only the controls applied; not recorded.
