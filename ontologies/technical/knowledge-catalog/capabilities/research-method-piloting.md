---
id: tech:catalog/capability/research-method-piloting
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/research-method-piloting]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, basis "proposal", its mode, mode reason, owned_by and relates_to edges; none agreed)
  - ontologies/technical/domain-models/domain-map.md (Purpose, "Practices and tooling, not execution"; Knowledge Engineering, Practitioner research methods)
  - ontologies/technical/domain-models/context-map.md (design principles 1, 2 and 4; section 1, "Practitioner research methods | Domain agent methods | interview & observation agents"; section 2, "Knowledge Engineering → Product Teams, Open host service"; section 3, "Domain practitioners | Practitioner research methods | method pilots | Two-way"; section 4, "Practitioner research methods | practitioner research methods | Out to the team")
  - ontologies/technical/domain-models/journey-map.md (Releasing a practitioner research method, stages 1 to 5; Adapting practitioner interviews for agents, stage 4)
  - guidelines/product-ontology/04-practitioner-research.md (Safeguards, Proposed; last paragraph)
  - tech:catalog/capability/practitioner-research-safeguards
  - tech:catalog/contract/practitioner-research-safeguards
  - tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention
  - tech:catalog/capability/adoption-documentation
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/capability/data-protection-impact-checks
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 7 and 8)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-055)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-048)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-049)
---

# Research method piloting

Pilots new interview and observation methods with domain practitioners before offering them to Product Teams (graph description).

This entry is written for the journey *Releasing a practitioner research method* (`tech:journey/practitioner-research-method-release`, stage 4, "Pilot with domain practitioners"). Its other use is covered only as far as the journey map reaches.

## Where it sits

Subdomain **Practitioner research methods**, in the Technical Team's **Knowledge Engineering** domain: "Methods and safeguards for AI-assisted interviews and observation of domain practitioners" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

The pilots are this subdomain's link to an external party: "Domain practitioners | Practitioner research methods | method pilots | Two-way" (Technical context map, section 3). Every external interface goes through an anti-corruption layer (same section); how that layer works for a pilot is not described (open question 4). For agent-run sessions, the agent side comes from Domain agent methods on the row "interview & observation agents" (section 1), inside the team but in another domain. What a pilot produces is offered to Product Teams only afterwards, at stage 5, through the open host service (section 2; row "practitioner research methods").

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Practitioner research methodologist (`tech:role/practitioner-research-methodologist`).
- **Contributing:** Agent methods engineer (`tech:role/agent-methods-engineer`): "Agent side of piloted interview and observation methods".
- Both are named at stage 4 of the journey.

## How it is done

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Pilots happen with real practitioners, which needs a person present to build trust and judge how the method worked." An AI agent may help prepare a pilot and draft an assessment of how the method worked, in a session a person is driving; the Practitioner research methodologist is present at the pilot and makes the judgement.

## Starts when

- In `tech:journey/practitioner-research-method-release`, stage 4: an interview or observation method has been designed (stage 1), its safeguards defined (stage 2) and, where agents are to run sessions, it has been adapted for them (stage 3).
- In `tech:journey/agent-interview-method-adaptation`, stage 4: the method has been adapted for agent-run sessions (stage 3). Not examined further.

## Ends when

*Proposed* boundary, drawn from the journey and not from a decision: the Practitioner research methodologist has recorded a pilot result, a judgement of how the method worked with domain practitioners against the success criteria written before the pilot started (Knowledge Engineering 8), held in Practitioner research methods as de-identified findings about the method (Knowledge Engineering 7), which the documentation and offer of the method (stage 5) can draw on. Documenting and offering the method is not this capability (Adoption documentation, Ontology method coaching, stage 5); neither is running a Product Team's research (stage 6, Product Team).

## Exceptions

Settled by a domain map, a context map, the guidelines or a catalog rule:

- **No pilot before the safeguards are set.** A pilot is practitioner research, and practitioner research follows the safeguards, including informed consent and authorization before recording ([policy](../policies/practitioner-research-safeguards-consent-minimal-data-access-retention.md), point 1, *Proposed*). The safeguards stand only once the Practitioner research methodologist has set them (`tech:catalog/contract/practitioner-research-safeguards`, guarantee 2).
- **A drafted assessment is not a pilot result.** The judgement of how the method worked is the methodologist's (graph mode reason; candidate).
- **Knowledge, not people's data.** What the pilot says about the method holds no practitioner's personal details (policy, point 5; guide 4).
- **Piloting adds no rule.** It sets no privacy requirement or retention period and chooses no US state or Canadian province (policy, point 6; Business Support policies).
- **Piloting offers nothing and approves nothing.** The method is offered at stage 5, as a method teams adopt because it helps (Technical context map, design principle 2; open host service). Piloting runs, approves or stops no Product Team's research ("The Product Team runs the research", guide 4).
- **A pilot runs inside a willing Product Team's research, and that team holds the records.** The piloting team holds the recordings, transcripts and consent, and carries out the retention rule for them; Practitioner research methods keeps only de-identified findings about the method (decided 7 December 2026, Technical survey decisions, Knowledge Engineering 7).
- **A pilot is an open invitation, with no gate and no obligation.** Research method piloting sends the invitation on the existing two-way row to Knowledge acquisition & practitioner research, with the method description, the success criteria written beforehand (Knowledge Engineering 8) and what is kept as de-identified findings (Knowledge Engineering 7). The Product Team accepts or declines by its own consensus, recorded as its own decision; the hosting team keeps recordings and transcripts under `pt:capability/research-privacy-safeguards`. (decided 9 December 2026, `FINAL-SET.md` tech-055). The decision is reached in `pt:capability/consensus-decision-making` and recorded in `pt:capability/team-decision-record`, from which piloting reads the accept or decline (decided 10 December 2026, open-register-2 `FINAL-SET.md` tech2-048).
- **The hosting Product Team finds its practitioners and handles a withdrawal.** It recruits them in `pt:capability/practitioner-interviews-and-observation` after the safeguards and consent are recorded in `pt:capability/research-privacy-safeguards`; a withdrawal is recorded there, and nothing more is recorded from the practitioner. Practitioner research methods recruits nobody. A pilot with too few practitioners, or one weakened by a withdrawal, is recorded as "pilot incomplete", a finding against its success criteria and never a result about the method, and only de-identified findings already made are kept (decided 10 December 2026, open-register-2 `FINAL-SET.md` tech2-049).
- **No offer without a pilot, and no pilot without criteria.** A new interview or observation method is piloted before it is offered. It is judged against success criteria written before the pilot starts, and the judgement is recorded in Practitioner research methods (Knowledge Engineering 8).

Not settled; each is an open question:

- What happens to records already made when a practitioner withdraws (Business Support's privacy policy), and incentive rules: policy content (open question 3). (How a willing team is asked and agrees, who recruits and what a shortfall or withdrawal gives are decided: see above.)
- How the pilot result reaches stage 5 (open question 5).

## Rules it depends on

- [Practitioner research safeguards: consent, minimal data, restricted access, defined retention](../policies/practitioner-research-safeguards-consent-minimal-data-access-retention.md) (Technical Team, draft).
- [Privacy requirements are published once, for every team, with help to meet them](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft).
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft).

## Jurisdiction

No law is stated here. A pilot records interviews or observation of practitioners, so consent to record and the privacy of the practitioners may be governed by law: in the US by federal law and the law of the states where practitioners are (not recorded; Delaware only as the entity's state), and in Canada by federal or provincial law if practitioners there take part. The RAG holds no source on either (see the safeguards entry, Jurisdiction). Each point is listed in the run notes as evidence needed. Beyond the US and Canada (for example the EU or the UK), pilots there would bring further privacy law; not researched.

## Used by

- `tech:journey/practitioner-research-method-release`, "Releasing a practitioner research method", stage 4, Pilot with domain practitioners. The specification and contract are written for this journey.
- Also, in the graphs: `tech:journey/agent-interview-method-adaptation` (stage 4).

## Specification

[`../specifications/research-method-piloting.feature`](../specifications/research-method-piloting.feature)

## Contract

[`../contracts/research-method-piloting.md`](../contracts/research-method-piloting.md) (draft). No cross-domain contract: the only cross-domain row for this subdomain toward Product Teams is already covered, and the pilot result has no row to Packaging & dissemination (open question 5).

## Personal data

The pilot result and the observations on how the method worked hold none. The pilot's research records (recordings, transcripts, consent of the practitioners who took part) are personal data. The Technical glossary says research records are "held by the Product Team that runs the research ... Not held by the Technical Team"; a pilot's records are held by the Product Team whose research ran the pilot (Knowledge Engineering 7).

## Open questions

1. **Who holds a pilot's research records.** Decided 7 December 2026 (Knowledge Engineering 7): the pilot runs inside a willing Product Team's research and that team holds the records; Practitioner research methods keeps only de-identified findings (Exceptions). How a willing team is asked and agrees is decided 9 December 2026 (`FINAL-SET.md` tech-055: an open invitation on the existing two-way row, accepted or declined by the team's own consensus, no gate). Still open: whether the external row "Domain practitioners | Practitioner research methods | method pilots" should now run through the Product Team (context map). Needs agreement from `pt-product-ontology`.
2. **What a pilot must show.** Decided 7 December 2026 (Knowledge Engineering 8): success criteria written before the pilot starts, against which the judgement is made and recorded (Exceptions). What the criteria for a given method say is written with each pilot; no general criteria are recorded.
3. **Finding practitioners; too few or a withdrawal.** Decided 10 December 2026 (open-register-2 `FINAL-SET.md` tech2-049): the hosting Product Team recruits and handles a withdrawal in its own research; too few or a withdrawal gives "pilot incomplete" (Exceptions). `tech.undecided.pilot-practitioner-recruitment-not-defined` is no longer used here (to be retired); `tech.undecided.pilot-participation-shortfall-or-withdrawal` is reworded to that outcome. Still open, policy content: what happens to records already made when a practitioner withdraws (Business Support's privacy policy, `bss-data-management-security`), and incentive rules.
4. **The anti-corruption layer with domain practitioners.** The context map requires one for every external party; what it translates for a pilot is not described.
5. **How the pilot result reaches stage 5.** Adoption documentation sits in Packaging & dissemination (Experimentation & Innovation); no context-map row runs from Practitioner research methods to it, and between domains only agreed messages cross (design principle 4). `tech.undecided.pilot-results-handover-not-agreed`.
6. **A data protection impact check.** A pilot collects practitioners' personal data in a new way, which is the trigger of `bss:journey/data-protection-impact-check`; when a check is required rather than optional is not decided (`bss:catalog/capability/data-protection-impact-checks`, open question 2). Needs agreement from `bss-data-management-security`.
7. **Jurisdiction and retention.** Consent and recording law (above) and the retention period for any pilot records (`bss.not-found.no-retention-period-published`).
8. **Role question, parked:** who holds the Practitioner research methodologist role belongs in the Management domain map's open questions.
