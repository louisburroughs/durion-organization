---
id: tech:catalog/capability/adopter-fault-notification
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/adopter-fault-notification]
sources:
  - ontologies/technical/domain-models/domain-map.md (Experimentation & Innovation, Packaging & dissemination; purpose rules "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decisions "Security, identity & compliance" and "Production operations"; Decisions from review, "How many registers does the Technical Team keep of what it has recommended and who adopted it?")
  - ontologies/technical/domain-models/context-map.md (rows "Generalization & validation | Packaging & dissemination | validated innovations", "Packaging & dissemination | Reusable frameworks & components | reusable components"; Product Teams, "Packaging & dissemination | packaged reusable assets | Out to the team")
  - ontologies/technical/domain-models/journey-map.md (Warning adopters of a faulty packaged innovation)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability and roles, basis "proposal"; none agreed)
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - bss:catalog/policy/security-policies-published-once-for-every-team
  - tech:catalog/contract/recommendation-and-adoption-register
  - tech:catalog/contract/cross-context-validation
  - tech:catalog/contract/component-advisory-and-withdrawal
  - tech:catalog/contract/packaging-dissemination-to-product-engineering-packaged-reusable-assets
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 3)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 5)
---

# Adopter fault notification

Warns the teams that adopted a packaged innovation when it is found faulty after adoption, and tells them what to do about it (graph description). It warns and advises; it corrects, withdraws, deploys and runs nothing, and the warning by itself requires nothing of a team.

The graph marks this capability `basis: proposal`: it was proposed by the domain agent and is named in no domain map.

## Where it sits

Subdomain **Packaging & dissemination**, in the Technical Team's **Experimentation & Innovation** domain ("Packaging validated innovations, documenting them and helping other teams adopt them", domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- **Generalization & validation** (same domain): "re-testing of the innovation and confirmation of the fault". Subdomains inside one domain may share a model.
- **Reusable frameworks & components** (Architecture & Standards): "the one register that shows which teams adopted the innovation; release of the corrected component". No context-map row runs from that subdomain to Packaging & dissemination; the only row runs the other way, "reusable components" (Open questions 5).
- The Product Team's **Product engineering**: "destination of the warning; action on it in the product". The Technical context map carries "Packaging & dissemination | packaged reusable assets | Out to the team"; whether that row carries a fault warning is not recorded (Open questions 5).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Innovation disseminator (`tech:role/innovation-disseminator`).
- **Contributing:** Innovation generalizer (`tech:role/innovation-generalizer`): "Re-testing of the innovation and confirmation of the fault" (graph).
- In the journey's neighbouring stages: Sandbox steward (stage 2), Component maintainer (stages 3 and 5), and the Product Team's Product engineer, Incident coordinator and Delivery engineer (stages 1 and 6).

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**, with a deterministic secondary mode; provider **in-house**. Reason given there: "Adopters come from the register by rule and AI drafts the warning; a role holder approves the advice given." Which role holder approves is not named there; this draft takes the accountable role, the Innovation disseminator (*Proposed*; Open questions 8).

## Starts when

A fault in a packaged innovation, reported by an adopter or found by the Technical Team (`tech:journey/adopter-fault-notification`, trigger), has been re-tested and confirmed (stage 2) and the register has given the adopting teams (stage 3).

## Ends when

Every team the register shows as having adopted the packaged innovation has been sent an approved warning with guidance on what to do; or the drafted warning has been declined and nothing has been sent. A security-relevant part of the fault has gone once to Business Support's Vulnerability tracking instead (steward survey decision, Experimentation & Innovation 5). Correcting or withdrawing the packaged innovation follows (journey outcome: "a corrected or withdrawn component is released"); it also sits in Packaging & dissemination while the item is only a packaged innovation (Experimentation & Innovation 3), but no capability of the subdomain is yet named for it (Open questions 1).

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Packaged innovations only, one owner per item.** It covers a packaged innovation that has not been taken into the maintained reusable set (graph description; Technical glossary, "Packaged innovation"). While an item is only a packaged innovation, Packaging & dissemination both warns its adopters and corrects or withdraws it; once it has been taken into the maintained reusable set, Reusable frameworks & components does both, and nothing is warned about here (steward survey decision, Experimentation & Innovation 3). A shared semantic model is governed by the team that built it and kept outside the register ([one register](../policies/one-register-of-recommendations-and-adoptions.md), point 2).
- **Other Technical Team tooling goes to the subdomain that supplied it.** A fault in Technical Team tooling that is not a packaged innovation (delivery tooling, ontology validation tooling, mandatory-change tooling, recommended agent tooling) goes to the subdomain that supplied the tooling, which warns its adopters using the one register; a team's failed change caused by the tooling is reported there as a tooling fault, with help through Technology transfer support (steward survey decision, Experimentation & Innovation 4).
- **A security-relevant finding goes once, to Vulnerability tracking.** The Technical side sends a security-relevant finding once to Business Support's Vulnerability tracking, which tells the owning team; this capability warns adopters of everything else (steward survey decision, Experimentation & Innovation 5).
- **The register gives the recipients.** Adopting teams come from the one register in Reusable frameworks & components, which names teams, never a person ([policy](../policies/one-register-of-recommendations-and-adoptions.md), point 1; [register contract](../contracts/recommendation-and-adoption-register.md), guarantees 3 and 8).
- **Provided, not run.** The Technical Team fixes, deploys and runs nothing in a product; each adopting team acts in its own product (Technical domain map, purpose and scope decision "Production operations"; [sandbox policy](../policies/tools-development-sandboxes-are-non-production.md), point 1).
- **A warning by itself binds no team.** Only standards approved in Standards bind, together with Business Support's security and privacy policies, which a team accepts as they are (Technical domain map, "Demonstrate, don't police"; [security policies](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md), point 4).
- **Security handling sits in Business Support.** Tracking a vulnerability, rating it and responding to an incident sit in Data Management & Security (Technical domain map, scope decision "Security, identity & compliance").
- **A drafted warning is not a warning.** A role holder approves the advice given (graph mode reason; candidate).

Not settled; each is an open question:

- Which capability of Packaging & dissemination corrects or withdraws a faulty packaged innovation outside the maintained reusable set (Open questions 1).
- How teams not shown in the register are reached (Open questions 4).
- The hand-overs with no context-map row (Open questions 5).
- What the guidance says, and whether, and by when, a team must act (Open questions 6).

## Rules it depends on

- [There is one register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft): where the adopting teams come from.
- [The tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft), point 1: the Technical Team runs nothing in production; re-testing happens only in its sandboxes.
- [Security policies are published once, for every team](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md) (Business Support, draft), point 4: the constraint an adopting team accepts as it is; it states no policy content.
- No law is stated. The RAG holds no source on any duty to warn users of software of a defect (see the run notes, evidence needed).

## Used by

- `tech:journey/adopter-fault-notification`, "Warning adopters of a faulty packaged innovation", stage 4, Warning to adopters. The specification and contract are written for this journey.
- Also, in the graph: `tech:journey/delivery-tooling-fault-response` (stage 3) and `tech:journey/ontology-quality-tool-fault` (stage 3), whose faulty items are not packaged innovations. By the steward survey decision (Experimentation & Innovation 4) those warnings sit with the subdomain that supplied the tooling, so this capability is to leave both stages (a graph change, listed in the survey knock-on notes).

## Specification

[`../specifications/adopter-fault-notification.feature`](../specifications/adopter-fault-notification.feature)

## Contract

[`../contracts/adopter-fault-notification.md`](../contracts/adopter-fault-notification.md) (draft). No cross-domain contract: no context-map row is shown to carry a fault warning (Open questions 5).

## Personal data

None is held here. The warning and the register name teams, never a person. Whether a fault report from a product carries customer or incident data is not recorded; none is taken in on this draft.

## Open questions

1. **Overlap with Component advisory and withdrawal: settled; correction still unplaced.** One owner per item (steward survey decision, Experimentation & Innovation 3): this capability warns only about an item that is still only a packaged innovation; once taken into the maintained reusable set, Reusable frameworks & components warns and corrects or withdraws. Open: the decision puts correcting or withdrawing a packaged innovation outside the set in Packaging & dissemination, but no capability of the subdomain is described as doing it; stage 5 of the journey uses only Reusable frameworks & components' capabilities. Needs agreement from `tech-architecture-standards`.
2. **Scope: settled.** Faulty Technical Team tooling that is not a packaged innovation goes to the subdomain that supplied it, which warns its adopters using the one register (steward survey decision, Experimentation & Innovation 4). This capability is to leave stage 3 of `tech:journey/delivery-tooling-fault-response` and of `tech:journey/ontology-quality-tool-fault`.
3. **Security-relevant faults: settled.** A security-relevant finding goes once, from the Technical side, to Business Support's Vulnerability tracking, which tells the owning team; this capability warns adopters of everything else (steward survey decision, Experimentation & Innovation 5). Open: no context-map row yet carries the finding from Packaging & dissemination to Security operations & incident response, and which part of a fault counts as security-relevant is for Business Support's security policies.
4. **Teams not in the register.** The register shows only adoptions recorded against a recommendation, and what makes an adoption count is open (register contract, open question 2). A team that uses the innovation without a recorded adoption would not be warned.
5. **Hand-overs without a row.** No row carries a fault report from a Product Team to Packaging & dissemination (journey stage 1, gap; Incident intake and reporting, open question 10), the adopting teams from Reusable frameworks & components to here, or the warning to Product engineering (the row "packaged reusable assets" is not recorded as carrying it).
6. **Guidance and action.** What the guidance says (stop using, keep using with a work-around, wait for a correction) and whether, or by when, an adopting team must act are not recorded. Whether a second notice follows once stage 5 releases a corrected or withdrawn component is not recorded either.
7. **Period, and a warning found wrong.** No time within which a warning is sent is recorded, nor what follows a warning later found wrong.
8. **Who approves.** The graph mode reason says "a role holder approves the advice given" without naming the role; this draft takes the accountable role. Role question, parked: who holds the Innovation disseminator role is for the Management domain map's open questions.
