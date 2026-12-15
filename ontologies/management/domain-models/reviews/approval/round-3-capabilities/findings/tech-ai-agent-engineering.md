# tech-ai-agent-engineering: 20 capabilities, 1 flagged

| Id | Kind (1-5) | Source | Proposal |
| --- | --- | --- | --- |
| `tech:capability/pipeline-automation` | 5 | Technical domain map, AI & Agent Engineering, *Automation & agent tooling* ("agent frameworks, automation tools and their integration with models"); `tech:capability/pipeline-tooling-provision` (CI/CD practices & pipeline tooling) provides the pipeline tooling itself | The description is vague and reads like `pipeline-tooling-provision`. Old: "Provides automation that runs in the delivery pipelines Product Teams operate." New: "Provides agent and automation tools packaged to run as steps in the delivery pipelines Product Teams operate. The pipeline tooling itself sits in CI/CD practices & pipeline tooling." The name, `part_of` and spans stay as they are. |

Checked and not flagged:

- `agent-tooling-fault-notification` and `generator-fault-notification` are not duplicates of `adopter-fault-notification` or `shared-model-fault-notification`. The rule is one owner per item type (Technical `decisions-steward-survey.md`, Experimentation & Innovation 3, tech-039, tech-071).
- `agent-conducted-practitioner-interviews` fits *Domain agent methods* ("how domain agents research"). Its methods come from Practitioner research methods.

No other findings: I consent to the rest.
