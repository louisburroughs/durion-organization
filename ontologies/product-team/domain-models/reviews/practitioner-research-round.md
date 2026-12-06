---
id: pt:domain-model/review/practitioner-research-round
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Running a round of practitioner research

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/practitioner-research-round` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-ai-agent-engineering-1`, `tech-knowledge-engineering-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-ai-agent-engineering-1` | May the agent-conducted interview method let an agent conduct a session with a practitioner with no person present, given the Product Team's contract promises AI never leads sessions alone? | A specification's outcome (agent-conducted-practitioner-interviews and practitioner-interviews-and-observation) |
| `tech-ai-agent-engineering-1` | Must a version of the agent-conducted method be piloted before a Product Team may choose it at stage 2 of pt:journey/practitioner-research-round? | A journey's stages (a pilot stage or precondition before the choice) and a specification's outcome |
| `tech-ai-agent-engineering-1` | Should the practitioner research safeguards (stage 3) come before the choice of method (stage 2) in pt:journey/practitioner-research-round, since the agent-conducted method requires set safeguards? | A journey's stages |
| `tech-knowledge-engineering-1` | Must a version of a practitioner research method be piloted with practitioners before it is offered to Product Teams, or may an unpiloted version be approved and offered? | The outcome of tech:catalog/specification/practitioner-observation-method (an approval scenario) and a precondition of its contract; also the stages of tech:journey/practitioner-research-method-release (pilot as a gate or as an option) |
| `tech-knowledge-engineering-1` | What does 'attributed evidence' (guide 4, Established) name, given the proposed safeguard that personal details stay out of the catalog and the graph? | The outcome of the evidence scenario in practitioner-observation-method and in pt:catalog/specification/practitioner-interviews-and-observation; needs agreement from pt-product-ontology |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-ai-agent-engineering-1` | pt:subdomain/knowledge-acquisition-practitioner-research | tech:subdomain/domain-agent-methods | A Product Team's request for agents to conduct structured practitioner sessions (trigger of tech:journey/agent-interview-method-adaptation) |
| `tech-ai-agent-engineering-1` | tech:subdomain/domain-agent-methods | tech:subdomain/practitioner-research-methods | A version of the agent-conducted method to pilot (Research method piloting) before teams choose it; the only row runs the other way, Practitioner research methods to Domain agent methods |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-ai-agent-engineering-1` | Whether consent is required to record an interview or observation of a practitioner conducted by an AI agent, and from whom (one-party or all-party consent) | US federal and the states where practitioners are (not recorded); Canada federal and provinces | Federal and state wiretap and recording-consent statutes; Canadian federal and provincial privacy law |
| `tech-ai-agent-engineering-1` | Whether a practitioner must be told they are interacting with an AI agent | US federal and states (not recorded); Canada federal and provinces | State AI or chatbot disclosure statutes; FTC guidance; Canadian federal guidance |
| `tech-ai-agent-engineering-1` | Privacy duties toward research participants whose data an agent collects | US states where practitioners are (not recorded); Canada federal (PIPEDA) and provinces | State consumer privacy statutes; Office of the Privacy Commissioner of Canada guidance |
| `tech-knowledge-engineering-1` | Whether consent is needed to observe, and to record, a person at work for research, and in what form | US federal; Delaware (entity); the US states where practitioners are (not recorded) | Statutes or regulator guidance on recording consent and workplace observation |
| `tech-knowledge-engineering-1` | Whether observing a practitioner at a customer's workplace needs the employer's authorization as well as the practitioner's consent | US federal and states involved (not recorded) | Statutes or regulator guidance on workplace monitoring and research participants |
| `tech-knowledge-engineering-1` | Consent and privacy rules for observing and recording practitioners in Canada | Canada federal (PIPEDA) and provinces involved (not recorded) | Office of the Privacy Commissioner of Canada guidance; provincial privacy statutes |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-ai-agent-engineering-1` | The Technical graph describes the capability as letting agents 'run structured sessions with domain practitioners'; pt:catalog/contract/practitioner-interviews-and-observation guarantee 4 says AI helps run sessions 'and never leads them alone'. Not resolved; needs agreement from pt-product-ontology (for_steward 1). |
| `tech-ai-agent-engineering-1` | pt:journey/practitioner-research-round puts the choice of method (stage 2) before the safeguards (stage 3), while the Technical journeys set safeguards before adapting the method for agents. Not resolved; needs agreement from pt-product-ontology. |
| `tech-knowledge-engineering-1` | Not cross-team, but must be checked: the cross-domain contract practitioner-research-methods-to-domain-agent-methods-interview-observation-agents.md was written at the same moment by a parallel run (the AI-assisted interview method's run). My first write replaced that run's version, which I had not seen (a search just before showed no file). I then rewrote it as a merge covering both methods, keeping that run's error codes (tech.not-ready.interview-method-not-set, tech.not-found.interview-method-not-found, tech.declined.outside-ai-assisted-interview-method, tech.undecided.interview-method-change-notice-not-defined) and the exposed fact 'The AI-assisted interview method' that its tool design's event uses. The other run's original text is lost unless git holds it; the main session should compare (git diff on that path) and keep one version. |
| `tech-knowledge-engineering-1` | The contract reads the row 'interview & observation agents' as the methods the agents are built on (from the graph), not the agents themselves; needs agreement from tech-ai-agent-engineering. It changes no journey stage, owner or specification outcome; park in ontologies/technical/domain-models/domain-map.md. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-ai-agent-engineering-1` | The cross-domain contract domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods does not list the agent-conducted interview method in its Exposed table; it should be added there. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | The cross-domain contract for the row 'interview & observation agents' (practitioner-research-methods-to-domain-agent-methods-interview-observation-agents), named in the AI-assisted interview method entry, was not found in the catalog; it is owned by Practitioner research methods (tech-knowledge-engineering). | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | No cross-domain contract exists for the row 'knowledge-engineering method' (Ontology engineering methods to Domain agent methods). | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | The Practitioner research methodologist is named with this capability in two journeys but has no graph relation to it; whether that role also completes a version, and who holds the Agent methods engineer role, are role questions. | ontologies/management/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Stage 3 roles differ between journeys: Agent methods engineer with Ontology methodologist (agent-interview-method-adaptation) or with Practitioner research methodologist (practitioner-research-method-release). | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | How long agent logs of a team's sessions are kept: the retention schedule reaches AI agent logs but no period is written. | ontologies/business-support/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | No criterion is recorded for when observation fits a research question better than an interview; the choice at stage 2 is the team's. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Two codes now cover notice of a changed research method (tech.undecided.interview-method-change-notice-not-defined from the interview method run; tech.undecided.research-method-change-notice-not-defined from this run); one may replace the other. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | The interview method's contract says it is 'set' (publish operation); this one says 'approved' (approve and decline operations), by the same role and with the same effect. Wording to align. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | The existing cross-domain contract practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods still marks 'The interview and observation methods' as open because no capability contract was written; both are now written. Not edited here (another run's file). | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | pt:catalog/contract/practitioner-interviews-and-observation says no cross-domain contract exists for the Technical Team's rows; both now exist. Not edited (another team's file). | ontologies/product-team/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Who holds the Practitioner research methodologist role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
