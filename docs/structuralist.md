# Structuralist

Structuralist is Mindflow's optional, explicitly invoked methodology for
understanding and evolving a project's natural-language system. It first
locates that system within the wider project, then helps an agent reason about
owners, distinctions, relationships, perspectives, history, and transformation.

It complements Evolve's authored historical record. It does not predict the
future, store plans in SOE, run continuously, or become a new project authority.
Core, CLI, and GUI work without it.

## Install the complete package

The [2026.12.3 prerelease](https://github.com/bearxiong2k/Mindflow/releases/tag/v2026.12.3) includes the complete package
in its source and offers a separate skill archive:

```text
skills/structuralist/
├── SKILL.md
├── agents/openai.yaml
└── references/
    ├── documentation-practice.md
    ├── mindflow-operations.md
    ├── structural-lenses.md
    └── trim-practice.md
```

With Python 3, run from this source checkout:

```sh
./distribution/install-structuralist.sh
./distribution/install-structuralist.sh --check
```

The default harness is Codex (`~/.agents/skills/structuralist`), which disables
implicit invocation via `agents/openai.yaml`. See the official
[skill documentation](https://learn.chatgpt.com/docs/build-skills). For
Antigravity, pass `--harness antigravity` to install the synchronized minimal-
frontmatter variant to `~/.gemini/config/skills/structuralist`.

The installer refuses any existing destination. Inspect an existing copy before
moving it aside; `--check` verifies that all installed files match this source.
For another agent, copy the whole package into its supported skill location or
pass the exact destination to the installer:

```sh
./distribution/install-structuralist.sh /path/to/agent/skills/structuralist
```

For the separate skill archive, extract it and enter `structuralist-2026.12.3/`.
Run the same `./distribution/install-structuralist.sh` and `--check` commands
there. The archive includes its installer and license notices. For manual
installation, copy its complete `skills/structuralist/` directory into your
agent's skill location, preserving any existing installation.

Confirm that the agent discovers the skill. If it does not appear, refresh or
restart the agent. Installing the package changes future agent capability only;
it does not initialize, register, or edit a consuming project.

## Invoke it with a clear scope

For inspection:

> Use $structuralist to understand this project's natural-language system.
> Identify its current owners and concrete maintenance pressures. Do not edit
> files.

For an authorized change:

> Use $structuralist to resolve the duplicated guidance in these two documents.
> Preserve unique meaning and project authority, make the smallest useful edits,
> and show the resulting diff and validation.

Method selection does not itself authorize every possible project change.
State the project, intended outcome, and editing scope. Ordinary project
instructions and human decisions remain authoritative afterward.

## Unified practice and adoption

Structuralist integrates five diagnostic lenses—distinction, position and
relation, perspective, temporality, and transformation
([structural-lenses.md](../skills/structuralist/references/structural-lenses.md))—directly
into one documentation and SOE practice that loads only the focused reference
needed for the task:

- [documentation-practice.md](../skills/structuralist/references/documentation-practice.md)
  covers the ten documentation responsibilities, compact-to-layered scaling by
  real pressure, change routing, claim-matched evidence gates, disposable
  deliverable sidecars, reader-focused writing, and completion checks.
- [trim-practice.md](../skills/structuralist/references/trim-practice.md)
  covers conservation-backed trimming across six recurring drift patterns
  (governance self-pollution, cross-layer thesis/contract/spec/sidecar drift,
  flooded steering and premature gate migration, Event summary versus rare
  mature-batch consolidation, shadow coverage bookkeeping, and generated/build
  workspace hygiene) and how to distill a project-local `trim_manual/`.
- [mindflow-operations.md](../skills/structuralist/references/mindflow-operations.md)
  covers format `2026-10-27` CLI navigation, Region curation, `register-event`,
  summaries, optional Opening transitions, Anchors, `qc` cues, and navigation
  checks.

The project's maintained guidance determines goals, methods, evidence, and
stopping conditions. Responsibilities share one or two files in small projects
and split into dedicated folders only under genuine structural overload.
Adopted ownership and routing rules belong in the project's own documentation
(`AGENTS.md` or `DOCUMENTATION.md`) so the repository stays self-explanatory
without Structuralist installed.

[First use](quick-start.md) separates CLI setup, skill installation, and project
adoption. The current format uses one manifest and filesystem-derived hierarchy.
For an older project, read `mindflow update-handoff` before authorizing manual
adoption. The frozen `integrate-mindflow` package from `0.1.0` is historical and
is not an alias for Structuralist or part of this current package.

Uninstalling the skill leaves adopted project files intact. Accepted results
must remain understandable without the skill, its invocation, or private agent
context.
