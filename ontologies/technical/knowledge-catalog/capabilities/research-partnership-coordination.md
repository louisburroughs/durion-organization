---
id: tech:catalog/capability/research-partnership-coordination
status: accepted
steward: tech:role/technology-researcher
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/research-partnership-coordination]
sources:
  - ontologies/technical/domain-models/domain-map.md (Experimentation & Innovation; Technology research & experiments; the rule "Practices and tooling, not execution"; scope decision "Production operations")
  - ontologies/technical/domain-models/context-map.md (External parties, "Universities & research community"; design principles; subdomain link "promising results")
  - ontologies/technical/domain-models/journey-map.md (Running a research partnership; Bringing graduate hires into the Technical Team)
  - ontologies/technical/domain-models/role-map.md
  - ontologies/technical/knowledge-graph/graph.yaml (capability, role and journeys)
  - ontologies/business-support/domain-models/domain-map.md (Contract support; scope decision "Contract signature")
  - ontologies/management/domain-models/domain-map.md (Strategy; Decisions from review, running a strategic partner is out of scope for now)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/capability/graduate-intake
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 11)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-084)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-052; P-14; R-10; R-11; tech4-019)
---

# Research partnership coordination

Working with universities and the research community on shared research questions and experiments. It keeps the working relationship; it makes no agreement with a partner and runs nothing in production.

## Where it sits

Subdomain **Technology research & experiments**, in the Technical Team's **Experimentation & Innovation** domain. The subdomain says where the responsibility sits; it does not act.

One context-map row carries it: Technical context map, External parties, "Universities & research community | Technology research & experiments | research partnerships | Two-way". External parties always connect through an anti-corruption layer (context-map design rules; Technical context map, section 3): what a partner brings is translated into Durion's own terms at the edge.

A second external-party row, "Universities & research community | Onboarding & capability assessment | graduate hires | Into the Technical Team", belongs to [Graduate intake](graduate-intake.md), not to this capability. It runs into the Technical Team only.

## Roles

- **Accountable:** Technology researcher (`tech:role/technology-researcher`).
- **Contributing:** none recorded in the graph.
- **In `tech:journey/research-partnership`,** stages 1 and 5: the Technology researcher. Stage 2 (the Management Team's agreement): the Chief technology officer (`mgmt:role/chief-technology-officer`) puts the request to the Management Team and records its answer (The Board, R-11, 11 December 2026). Stage 3 (the research agreement): Contract counsel (`bss:role/contract-counsel`) accountable, with the Technology researcher contributing the research question, the partner and what would be shared (The Board, R-10, 11 December 2026; graph change listed in the run notes).
- **In `tech:journey/graduate-intake`,** stage 4, "Feedback to the university or research partner": the Technology researcher, in the graph today. The capability leaves that stage unless a recorded research partnership exists (steward survey decision, Experimentation & Innovation 11; graph change proposed in the survey knock-on notes).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **human-only**, secondary mode AI-assisted; provider **in-house**. Reason given there: "Relationships with universities and researchers rest on trust between people; AI only helps prepare material and follow-ups."

## Starts when

- A research question would benefit from an outside research partner, or a partner approaches Durion (`tech:journey/research-partnership`, trigger; a candidate journey).
- Not from graduate hiring. A university that graduates are hired from is a separate kind of party, handled in Talent Development; this capability is not used in `tech:journey/graduate-intake`, stage 4, unless a recorded research partnership with that university exists, and then only for the partnership itself (steward survey decision, Experimentation & Innovation 11).

## Ends when

The joint research is completed, its results recorded and the partnership closed or renewed (`tech:journey/research-partnership`, outcome; a candidate journey). Promising results pass to Generalization & validation (Technical context map, subdomain link "promising results"; the journey "leads to" generalizing and validating an innovation).

What closes or renews a partnership is not recorded (Open questions 6).

## Exceptions

Settled by a domain map or a catalog rule:

- **Coordination makes no agreement.** Drafting and negotiating partner contracts sits in Contract support (Business Support domain map); contracts within delegated limits are signed under that authority and those above go to the Management Team for signature (Business Support domain map, scope decision "Contract signature"). Coordination drafts, negotiates and signs nothing.
- **Nothing is run in production.** The Technical Team runs nothing in production; it runs only its own tools-development sandboxes (Technical domain map, purpose and scope decision "Production operations"; [Tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md), draft).
- **What a partner brings is translated at the edge.** A partner's own vocabulary and model do not enter Durion's reusable assets as they are (Technical context map, section 3 and design principle 3).
- **A university graduates are hired from is not, as such, a research partner.** It is a separate kind of party, handled in Talent Development (steward survey decision, Experimentation & Innovation 11; needs agreement from `tech-talent-development`). Feedback to it about graduates is not this capability's: the existing code `tech.declined.not-a-research-partner` applies, unless a recorded research partnership with that university exists. Even then, nothing about a named graduate is taken in or told here.

- **Nothing is shared before the partnership is agreed.** A research partnership needs the Management Team's agreement and a research agreement before anything is shared with the partner (steward survey decision, Talent Development 11); Strategy agrees by Management Team consensus (Q-084); until both exist, sharing stops with `tech.not-ready.research-partnership-not-agreed`. The Technology researcher asks for both: the request to Strategy names the partner as an organisation only, with the research question, why a partner is needed, what would be shared and that nothing runs in production (mgmt4-052); the request to Contract support gives Contract counsel the research question, the partner and what would be shared (R-10).
- **What a research agreement settles.** The Board's P-14 (bss4-068, 11 December 2026): parties and scope; background IP (each side keeps what it brings); results (who owns what each side creates, any licence to the other side; Durion's share recorded by Intellectual property support, any assignment approved by the Management Team); data sharing (no customer or personal data unless the privacy check is on record); publication and Durion's review time; confidentiality; term, ending, return or deletion of shared data; governing law. Contract support writes the agreement; this capability relies on it.

Not settled; each is an open question:
- Who on Durion's side decides that shared results are published, within the agreement's terms (Open questions 5).
- A partner withdraws before the joint research is completed (Open questions 6).
- The other party is not a university or a member of the research community: a vendor or an open-source community connects through other rows of the context map ("tools to evaluate", "components, licences"). What makes a party part of "the research community" is not defined (Open questions 7).

## Rules it depends on

- [Tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft). Its point 1 restates the team-wide rule that the Technical Team runs nothing in production; no team-wide catalog entry exists for that rule. Whether joint experiments with a research partner run in the Technical Team's sandboxes on the same terms as the team's own work is listed there as not settled.
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): the records of a partnership are records the team keeps itself.
- "External parties always connect through an anti-corruption layer" (context-map design rules; Technical context map, section 3). Recorded; no catalog entry.
- "Contract signature: delegated authority within limits; above the limits, Management Team signature" (Business Support domain map, scope decisions). Recorded; no catalog entry. The delegated signature limits are not yet defined (known gap).
- "Demonstrate, don't police" and "Practices and tooling, not execution" (Technical domain map, purpose). Recorded; no catalog entry.

No rule was written for this capability: no domain map, decision or operating-model line states one. The operating model does not mention universities, research partners or graduates.

## Used by

- `tech:journey/research-partnership`, "Running a research partnership", stage 1, Identification of the partner and question, and stage 5, Recording of shared results (not taken through phase 5 yet).
- `tech:journey/graduate-intake`, "Bringing graduate hires into the Technical Team", stage 4, Feedback to the university or research partner, in the graph today. Decided to leave that stage unless a recorded research partnership exists (Experimentation & Innovation 11); the graph change is proposed in the survey knock-on notes. The specification and contract promise nothing for this stage.

## Specification

[`../specifications/research-partnership-coordination.feature`](../specifications/research-partnership-coordination.feature)

## Contract

[`../contracts/research-partnership-coordination.md`](../contracts/research-partnership-coordination.md) (draft). Cross-domain contracts for the two Q-084 rows (fourth open register, tech4-019): [`../contracts/technology-research-experiments-to-strategy-research-partnership-agreement.md`](../contracts/technology-research-experiments-to-strategy-research-partnership-agreement.md) and [`../contracts/technology-research-experiments-to-contract-support-research-agreement.md`](../contracts/technology-research-experiments-to-contract-support-research-agreement.md) (draft). No cross-domain contract was written for the external-party row "research partnerships": everything the row carries is open (Open questions 4 and 8).

## Personal data

A partnership is with an organisation, but the working relationship is between people: who at a partner Durion works with is a fact about an identifiable person. It is held where the work sits, in Technology research & experiments, and never in this repository. How a named graduate has fared is a fact about an identifiable employee held in Talent Development; it does not cross to this capability (Experimentation & Innovation 11).

No law is stated here. Which rules bear on what an employer may tell a university or research body about a named graduate, on the ownership of results of joint research with a university, and on sharing technical material or data with a research partner (US federal law first, then the states involved, which are not listed; Canada differs federally and by province; a partner outside the US and Canada would change the answer again) has no source in the RAG.

## Open questions

1. **Feedback to a university about graduates. Settled** (Experimentation & Innovation 11): a university that graduates are hired from is a separate kind of party, handled in Talent Development, and this capability leaves stage 4 of `tech:journey/graduate-intake` unless a recorded research partnership exists. Whether feedback is given at all, and what may be shared without personal data, is now Talent Development's question. Needs agreement from `tech-talent-development`.
2. **Strategic partnership. Decided** (Talent Development 11; Q-084, confirmed by The Board on 10 December 2026): a research partnership needs the Management Team's agreement before anything is shared; Strategy agrees it by Management Team consensus (Strategy & Governance 1; not in the reserved set of the board of directors), recorded in `mgmt:capability/strategic-partnership-planning`, whose scope ends at the point a partnership is agreed; this capability runs the partnership after that, so there is no conflict with the Management domain map's "running a strategic partner is out of scope for now". The two-way row is drawn in both maps and its cross-domain contract is written (tech4-019), with the request agreed in mgmt4-052 (events `tech:event/research-partnership-coordination/partnership-agreement-requested` out and `mgmt:event/strategic-partnership-planning/research-partnership-decided` back). *Decided* (R-11): the Chief technology officer puts the request to the Management Team and records its answer.
3. **The research agreement. Decided** (Q-084): a research agreement with a named partner is a partner contract in Contract support, signed within the delegated limit or, above it, by the Management Team; any IP assignment goes to Product portfolio management on the existing IP row (Legal 16). The two-way row is drawn and its cross-domain contract written (tech4-019). *Decided* (The Board, P-14, 11 December 2026): what the agreement must settle (Exceptions); the stage 3 gap of `tech:journey/research-partnership` can close. *Decided* (R-10): the Technology researcher contributes at stage 3. Still not checked: which US state's or Canadian province's law governs a given agreement (point 8; E-02 parks the list of states).
4. **Joint experiments in the sandboxes.** Whether a partner's people may work in the Technical Team's sandboxes, and on what terms, is not settled (sandbox policy, "Not settled by this rule"); which data may enter is settled (sandbox policy, point 4); access for an outside person is open in Sandbox provisioning too.
5. **Publication of shared results** and their review: each research agreement now settles publication and Durion's review time (P-14, point 5). Who on Durion's side decides to publish, within those terms, is not covered (gap, `tech:journey/research-partnership`, stage 5).
6. **Closing, renewing and a partner's withdrawal.** The journey's outcome says "closed or renewed"; nothing says who decides, or what happens to work in hand when a partner withdraws.
7. **What "the research community" includes,** and where a body that is both a vendor and a research body connects.
8. **What a partnership record holds,** where it is kept and for how long (the retention schedule reaches it; its periods are not stated here).
9. **Money.** Whether a partnership may involve payment either way (sponsored research, grants), and through which budget, is not recorded anywhere. Needs agreement from `tech-team-management` and `mgmt-finance-investor-relations` if it arises.
10. **How the capability relates to Research agenda setting** in stage 1 of the partnership journey: which comes first, the question or the partner, is not recorded. Both sit in one subdomain and have the same accountable role.
11. **Role question, parked:** who holds the Technology researcher role is a role question for the Management domain map's open questions.
