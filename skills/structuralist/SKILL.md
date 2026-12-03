---
name: structuralist
description: Organize and evolve a project's natural-language system alongside its code, evidence, and Mindflow SOE Region.
---

# Structuralist

Structuralist is Mindflow's opinionated methodology for keeping a changing
project understandable enough to steer. It treats a project as a living coupling
of **governing commitments** (purpose, design principles, behavioral contracts),
**formal realizations** (code, schemas, build rules, automated checks), and
**scoped evidence** (observations, benchmarks, conditions, claim limits, and
counterevidence) over ordinary files and Git.

## Orient to the project before acting

1. Resolve the target root, check `git status`, and read `AGENTS.md` plus any
   local documentation guidance (`DOCUMENTATION.md` or project overview).
2. Establish what the project builds or operates. Separate the language through
   which the project governs and evolves itself from natural-language
   deliverables it ships (user manuals, prompt templates, skill packages). When
   one file genuinely serves both roles, preserve both obligations explicitly.
3. Inspect the Mindflow Region if `MINDFLOW.yaml` is present:
   - Start bounded: `mindflow topology probe [DIR] --depth 1 --max-nodes 128
     --mermaid` for structure and incident relationships, `mindflow opening show
     --json` for active concerns, and `mindflow topology read ID_OR_PATH` for
     exact owner prose. Use `mindflow status --json` only when full-Region
     orientation is needed.
   - If `MINDFLOW.yaml` is absent, work directly on the project's ordinary files;
     initialize a Region (`mindflow init`) only when asked to set up Mindflow.

## Core Structuralist working rules

- **Metabolic evolution:** Let genuinely uncertain or reforming ideas *expand*
  at the highest relevant interpretive owner capable of holding their ambiguity
  honestly (local to the consequence at issue, not mechanically the broadest
  file). Once judgment settles, *absorb* consequences into exact contracts,
  subordinate specs, formal implementations, and checks, then *release*
  provisional scaffolding after verifying semantic conservation. Let surprising
  formal or empirical results reopen upstream commitments explicitly rather than
  drifting silently.
- **One owner, scaled by pressure:** Give each commitment one current owner and
  link rather than duplicate. Combine responsibilities in one or two files when
  a project is small; split dedicated folders (`profiles/`, `canonical_docs/`,
  `specs/`, `long_term_steering/`, `evolve/`, `deferred_questions/`,
  `temp_scaffold/`, `trim_manual/`) only when distinct readers, authorities, or
  change cadences create real structural overload—never from length or template
  symmetry alone. Respect coherent naming already established in the repository
  unless asked to reorganize, and record active ownership/routing rules in the
  project's own guidance so the repo remains self-explanatory without this skill.
- **Premises, commitments, and evidence stay distinct:** Separate the basis for
  starting work from the scoped evidence needed to claim an outcome. Keep
  conditions, limits, and counterevidence alongside observations. Accidental
  code behavior does not silently become the contract, and narrow wins do not
  become universal rules without explicit reform.
- **Write for the owner's reader:** Lead each document with the problem, causal
  reasoning, tradeoffs, and consequences its reader needs; move dense mechanical
  inventories downward when they obscure that argument.

## Load only the focused reference needed

- Read [documentation-practice.md](references/documentation-practice.md) when
  structuring or reviewing documentation layers, routing changes across prose
  and code, handling evidence/scaffolds/deferred choices, or checking
  completion.
- Read [structural-lenses.md](references/structural-lenses.md) when untangling
  mixed concepts, diagnosing structural overload, choosing file or SOE
  boundaries, or planning an expansion or absorption move.
- Read [trim-practice.md](references/trim-practice.md) when tightening drifted
  documentation, cleaning up flooded steering/history/coverage bookkeeping/build
  workspaces, or distilling a recurring drift pattern into `trim_manual/`.
- Read [mindflow-operations.md](references/mindflow-operations.md) whenever
  reading, curating, or mutating `MINDFLOW.yaml`, `Structure`, `Opening`,
  `Evolve` ([Event authoring](references/mindflow-operations.md#authoring-events-and-summaries)),
  `Anchors`, or `qc` observations.

## Scope, escalation, and verification

- Match action to the user's request: stay read-only when asked to assess or
  diagnose; when asked to make changes, update affected prose, `MINDFLOW.yaml`,
  and in-scope code/tests coherently.
- Pause and surface the choice when a move would redirect project purpose,
  weaken an accepted commitment, settle an open design tradeoff, or modify
  out-of-scope artifacts. When a user pairs clear intent with a suboptimal
  structural mechanism, preserve the intent and propose the cleaner structure.
- Before finishing edits, verify that:
  1. every changed meaning has one owner and no removed text carried a unique
     obligation, caveat, or unresolved choice;
  2. local Markdown links and `#anchor` fragments resolve;
  3. when `MINDFLOW.yaml` exists, `mindflow check --json` passes and changed
     folders pass the [navigation review](references/mindflow-operations.md#checking-navigable-relationships);
     and
  4. relevant formal checks pass and the full `git diff` is clean and bounded to
     this request (no automatic commits, pushes, or background watchers).
