# Brief: re-review every buy-or-build proposal (14 December 2026)

The Board asked for every proposed realization in the tool designs to be reviewed again against the buy-or-build criteria, each by its owning domain's agent (Technical domain map, "How do the buy-or-build criteria apply?", answer 3). This brief is the same for every agent.

## What to read

1. The criteria: `ontologies/technical/domain-models/reviews/buy-build-criteria/DRAFT.md`, mainly **The Board's inputs** (top), section 2 (defaults by class), section 3 (criteria in order), section 4 (outcomes) and **The Board's answers** (end). The Board's inputs and answers are decided; the rest of the draft is a reviewed proposal you apply.
2. Your worklist: `recheck/worklist-<your domain>.md` (one line per tool design: file, capability, subdomain, mode, provider, current realization and note, and your domain's class).
3. Only if a line needs it: that capability's entry in `knowledge-catalog/capabilities/`. Do not read graph.yaml files.

## The values (one per tool design)

- `open_source`: adopt an open-source platform and add Durion's own behaviour in Durion's systems. **The usual outcome.**
- `buy_and_extend`: buy a cheap, thin platform and build the distinctive behaviour on top, through its published interfaces only. The usual outcome when no open-source platform fits.
- `buy`: a full-featured hosted product (SaaS). Needs a reason in the note: the exception class (compliance-heavy or fast-moving security work, such as PCI billing and card processing, or identity and access management), or a stated reason that outweighs the dependency and the added subscription. Never where it would own core data or run a core workflow in a core domain.
- `build`: Durion builds it, at today's AI-assisted cost. Fits distinctive behaviour, and small pieces where adapting a platform costs more.
- `provider_handover`: an outside expert or provider does the work. **Required where the work needs legal judgement** (law, privacy, tax, employment), instructed through Business Support Legal; the hand-over moves the work, not the duty.
- `manual`: done by people with no tool, where the volume or the human judgement makes a tool pointless (always for a `human-only` capability unless a record tool helps).
- `not_decided`: only if you truly cannot choose; say what is missing.

Keep the graph's facts consistent: a `third-party` provider means `provider_handover` (or say why not); `human-only` usually means `manual`.

## What to do

For **every** line in your worklist:

1. Decide the value. Changing it or keeping it are both fine; keep it only when the criteria support it.
2. In that tool design file, change **only** the two lines `realization:` and `realization_note:`. The note is one line in double quotes, starting `"Reviewed against the buy-or-build criteria (14 December 2026): "`, then the value's reason in a sentence or two (for `open_source` or `buy_and_extend`, the kind of platform, never a product name you are unsure of; for `buy`, the exception or reason; for `provider_handover`, whose expertise). Do not touch anything else in the file. Escape any double quote inside the note.
3. Write one notes file, `recheck/notes-<your domain>.md`: a table `| capability | was | now | reason |` for every line, then short sections: **Questions for The Board** (only where the criteria truly cannot settle it; lettered options and your recommendation), **Cross-team points** (a capability whose choice depends on another domain's, for example a shared platform), and **Proposals** (anything you invented, labelled).

## Rules

- Work only inside your own domain's worklist. You may invent only to answer this question and label it a proposal; never invent facts, products' features, prices or laws.
- Product Teams: the criteria are guidance, not a gate; never add an approval step.
- No personal data.
- Reply in under 80 words: counts before and after by value, and the number of questions.
