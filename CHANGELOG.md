# Changelog

This file records user-visible changes in the official Mindflow release
entrance. Living design and implementation development occurs in a separate
private laboratory; this repository receives reviewed source releases.

## [2026.12.3](https://github.com/bearxiong2k/Mindflow/releases/tag/v2026.12.3) — Unified Structuralist, trim practice, and cross-harness packaging prerelease

- Unifies Structuralist into one concise entrypoint (`SKILL.md`) and four
  focused references (`documentation-practice.md`, `structural-lenses.md`,
  `trim-practice.md`, and `mindflow-operations.md`), retiring the former
  fictional Fieldbook recipe assets and redundant pattern splits.
- Distills general conservation-backed trimming and `trim_manual/` practice
  into `references/trim-practice.md`, covering governance self-pollution,
  cross-layer thesis/contract/spec/sidecar drift, flooded steering and
  premature gate migration, Event summary versus rare mature-batch
  consolidation, shadow coverage bookkeeping, and generated/build workspace
  hygiene.
- Adds upstream drift-prevention rules to `documentation-practice.md` and
  `structural-lenses.md` for deliverable sidecars, claim-matched evidence
  gates, governance stability, and change-amplification diagnostics.
- Adds a synchronized Antigravity skill variant (`skills/antigravity/structuralist/`)
  and `--harness codex|antigravity` support in `distribution/install-structuralist.sh`,
  preserving explicit-only activation and minimal ambient context cost across
  harnesses.

The CLI and app report `2026.12.3`; project format remains `2026-10-27`.
Existing current-format projects need no conversion, and installation does not
change their recorded adoption. Source and standalone Structuralist archives
include installation guidance, license notices, and SHA-256 checksums. The
optional GUI is built locally; no prebuilt application is included. The existing
[beta limitations](https://github.com/bearxiong2k/Mindflow/blob/v2026.12.3/docs/gui.md#beta-limitations) still apply.

## [2026.11.23](https://github.com/bearxiong2k/Mindflow/releases/tag/v2026.11.23) — Reader and Event authoring prerelease

- Adds Reader window pinning to keep a selected Reader above other windows.
  Each new Reader starts unpinned; pinning stays local to that window.
- Adds Reader font controls from 12px to 24px, with a one-click reset to the
  15px default. Readers share a locally saved font preference; text reflows
  without reloading the document.
- Adds `register-event` through the CLI's reviewed `change plan` / `change apply`
  workflow. It registers an existing Markdown discussion, appends it at the
  Present end or beneath a named summary, and normalizes registry definitions
  while preserving existing root/child order, transitions, and current Opening.
- Warns when Event registry order differs from nested reading order, helping
  expose authoring mistakes that can disrupt Git evidence placement. Also warns
  when an indexed Markdown document's non-root folder lacks registration.
  These warnings do not invalidate otherwise valid projects or infer intent.
- Includes regression coverage for Event registration, stale proposals, preserved
  history evidence, warning behavior, and Reader font preferences.

The CLI and app report `2026.11.23`; project format remains `2026-10-27`.
Existing current-format projects need no conversion, and installation does not
change their recorded adoption. Source and standalone Structuralist archives
include installation guidance, license notices, and SHA-256 checksums. The
optional GUI is built locally; no prebuilt application is included. The existing
[beta limitations](https://github.com/bearxiong2k/Mindflow/blob/v2026.11.23/docs/gui.md#beta-limitations) still apply.

## [2026.11.6-r1](https://github.com/bearxiong2k/Mindflow/releases/tag/v2026.11.6-r1) — Structuralist working guide prerelease

- Recasts the Structuralist recipe as a working documentation guide with
  concrete defaults for ownership, authority, change routing, development
  practice, writing, evidence, and completion.
- Makes project-local design and maintained guidance explicitly take priority.
  The five patterns remain unchanged; adopted conventions stay in the project.
- Adds a Mermaid Structure map of the suggested documentation folders, files,
  and relationships. Fieldbook illustrates the guide with its existing scoped
  evidence, Event discussions, summary, and optional steering extension.
- Consolidates general practice in the recipe and keeps the operational
  reference focused on Mindflow commands, Event authoring, and navigation.

This is a new immutable publication of calendar release `2026.11.6`. The CLI
and app keep version `2026.11.6`, and the project format remains `2026-10-27`.
Existing projects require no format conversion. Source and standalone skill
archives include installation guidance, license notices, and SHA-256 checksums.
The optional GUI is built locally; no prebuilt application is included.
The existing [beta limitations](https://github.com/bearxiong2k/Mindflow/blob/v2026.11.6-r1/docs/gui.md#beta-limitations) still apply.

## [2026.11.6](https://github.com/bearxiong2k/Mindflow/releases/tag/v2026.11.6) — Reader and Structuralist prerelease

- Improves Reader typography with 15px body text, a bounded responsive prose
  column, supported native paragraph and heading wrapping, and mixed-script
  spacing. Wide technical blocks retain their own space; code whitespace and
  natural left alignment are preserved.
- Opens Reader folder links and folder relationship entries in the owning
  workspace's Structure view and project tab. Empty folders are revealed in
  their parent; the Reader retains its current document and scroll position.
- Strengthens Structuralist's practice guidance while keeping all five patterns.
  Each project's maintained instructions govern its methods, evidence, and
  stopping conditions, including when its situation or development phase changes.
- Extends the compact recipe with a complete fictional design cycle, a separate
  evidence account with explicit limits, revised local practice, Event reasoning,
  and remaining uncertainty. The cycle is adaptable; ordinary repairs need no
  new Event, steer, or scaffold.
- Keeps project format `2026-10-27`. Updating the app or skill requires no
  structural conversion for projects already using this format and does not
  automatically change their recorded adoption.

Includes source and standalone Structuralist archives with SHA-256 checksums.
The optional macOS GUI is built locally; no prebuilt application is included.
The existing [beta limitations](https://github.com/bearxiong2k/Mindflow/blob/v2026.11.6/docs/gui.md#beta-limitations) still apply.

## [2026.10.29](https://github.com/bearxiong2k/Mindflow/releases/tag/v2026.10.29) — Navigation and Structuralist prerelease

- Gives Structure, Opening, and Evolve distinct labeled icon buttons. Structure
  returns home to the root overview; Opening frames the current selection in
  the graph; Evolve opens the history view.
- Starts Files navigation alongside the graph transition, including returns to
  a parent. Folding and reveal scrolling run together and finish sooner when
  listings are available, with delayed responses kept independent of rendering.
- Simplifies Structuralist guidance while preserving all five patterns. Event
  discussions can carry unresolved questions and evidence; summaries connect
  finer reasoning and link accepted consequences to their current owners.
- Replaces the full recipe template with a compact worked example and optional
  extensions. The supplied steering extension demonstrates changing current
  Opening independently of Event history. Package checks validate both forms.
- Keeps project format `2026-10-27`. Projects already using this format need no
  structural conversion. Updating the app or skill does not automatically
  change a project's recorded adoption.

Includes source and standalone Structuralist archives with SHA-256 checksums.
The optional macOS GUI is built locally; no prebuilt application is included.
The existing [beta limitations](docs/gui.md#beta-limitations) still apply.

## [2026.10.27](https://github.com/bearxiong2k/Mindflow/releases/tag/v2026.10.27) — Evolve prerelease

- **Format changes to `2026-10-27`.** Events now select ordinary registered
  Markdown discussions and nested summaries. Existing projects, including
  `2026-10-20`, need reviewed manual adoption through `mindflow update-handoff`.
  Installing this release does not convert their files or manifest.
- Renames Timeline to **Evolve** and combines nested Event reading with
  Opening-file lifelines. Folding a summary composes its whole section;
  expanding it reveals finer discussions and detailed file transitions.
  Current Opening remains independent of the recorded historical flow.
- Adds a progressive Event navigator with independent zoom at each hierarchy
  level and one coordinated history position. Empty child ranges inherit the
  ancestor's navigation scale. Every level uses the same compact controls,
  readable centered titles, and ancestry colors.
- Integrates Git evidence into the inspector: selecting a commit shows its
  message, author, committer, parents, and exact identity. Event prose appears
  when an Event is selected, with snapshot-bound reads and retry handling.
- Keeps Event-bar scrolling synchronized with the lifelines, bounds rendering
  to visible geometry, and reuses geometry when the lane order is unchanged.
  Focus, folding, navigation, and document reading retain their own state.
- Preserves completed QC and Volume observations when returning to an unchanged
  window, including when unrelated filesystem activity occurs.
- Ships portable Event validation tests, updated public setup and format guides,
  and the complete Structuralist package and recipe for this source release.

Source and standalone Structuralist archives are accompanied by release notes
and SHA-256 checksums. The optional macOS GUI is built locally from source;
there is no prebuilt application asset. First measurements, large Git histories,
and dense initial graph layouts can still take time. Two-host SSH deployment
remains unqualified.

## [2026.10.25](https://github.com/bearxiong2k/Mindflow/releases/tag/v2026.10.25) — QC and volume caching prerelease

- Reuses numeric documentation measurements across app and CLI sessions, so
  unchanged Git history does not need repeated measurement. Each project keeps
  one replaceable cache of the requested window, capped at 8 MiB, in local Git
  state. It contains counts and source identities, not document prose.
- Shares completed observations between QC and graph volume/growth displays.
  Reopening a panel, toggling Volume, or choosing an already covered shorter
  recent window avoids another measurement request and loading flash.
- Refresh revalidates the captured project inputs. Working edits, changed
  registrations, and Git replacements are reflected correctly; unavailable or
  damaged cache files fall back to ordinary measurement. Workspace snapshots
  remain independent. Cached reports still reject missing historical Git
  objects instead of concealing unavailable history.
- Adds portable regression coverage for process reuse, cache replacement,
  corruption, concurrent requests, retained snapshots, and linked worktrees.
- Keeps format `2026-10-20`, the Structuralist installation route, and source-only
  distribution. First measurements and dense initial graph layouts can still
  take time; two-host SSH deployment remains unqualified.

## [2026.10.24](https://github.com/bearxiong2k/Mindflow/releases/tag/v2026.10.24) — GUI integration prerelease

- Loads Git history only when Timeline opens, with loading, failure, and retry
  states. Groups dense commit markers while preserving exact commit selection
  through bounded pages and a commit-number field.
- Reuses graph geometry and bounded render caches, prioritizes foreground
  navigation, and cancels superseded queued layouts.
- Keeps Reader, Timeline, and measurement observations independent across
  workspace windows, including when another window refreshes or closes.
- Wraps graph names, relationships, and Reader prose at natural boundaries,
  preserving long filenames, Unicode graphemes, and table-header words.
- Groups entry line counts with their growth charts and removes excess space
  so more of the graph fits on screen.
- Keeps project format `2026-10-20` and the optional Structuralist setup route.
  Source and standalone skill archives include checksums; no prebuilt app is
  included. Dense initial layouts and explicit long-history requests remain
  performance limits, and two-host SSH deployment remains unqualified.

## [2026.10.20](https://github.com/bearxiong2k/Mindflow/releases/tag/v2026.10.20) — Source beta prerelease

- Uses ordinary paths and one `MINDFLOW.yaml` in format `2026-10-20` for
  explicit registrations, relationships, Opening, Events, and Anchors.
- Replaces the old Practice Skill in the current slice with the complete living
  Structuralist package, an installer that preserves existing copies, and
  separate human/agent setup instructions. The recipe remains optional.
- Fixes large Git-history loading, Reader state when leaving a Region, refreshed
  inline images, folder-only Structure views, graph-render failure recovery,
  minimap navigation, and dialog keyboard focus.
- Replaces obsolete public guides and screenshots with a small current manual.
- Records exact committed source provenance and ships portable tests and a
  GitHub Actions workflow. Hosted workflow results are reported by GitHub.
- Provides CLI-first source installation; no macOS application download is
  required. Optional GUI source remains included. SSH is not a supported beta
  installation route. See the guides for remaining performance limitations.

Source and standalone Structuralist archives are available from the prerelease
page, with checksums for the convenience assets. No prebuilt application is
included.

The older format is not loaded automatically. `mindflow version --json` and
`mindflow update-handoff` support a deliberate manual adoption review.

## 0.1.0 — Source preview candidate

- Introduces the coordinated Mindflow Core, CLI, macOS GUI, and
  `integrate-mindflow` Practice Skill as one exact source slice.
- Supports format 13 project regions over ordinary Markdown, `.mindthese`,
  `MINDFLOW.yaml`, and Git.
- Exposes complete current semantic orientation through `mindflow status
  --json`, continuous and discrete frontiers, and Git-backed anchors.
- Presents Structure, Tension, Timeline, Files, Region, and native Reader
  surfaces in the desktop application. Files is an always-available, read-only
  navigator for the complete project folder without enlarging the semantic
  region.
- Leads the public entrance with the natural-language-layer paradigm, the
  boundary between Mindflow's light semantics and project-owned pragmatics,
  and recorded glimpses of the stable GUI views those semantics enable.
- Makes the public repository itself an independently valid light Mindflow
  region for inspecting its real documentation through Structure, Region,
  Reader, Tension, and a branch-and-merge Timeline before integrating another
  project.
- Separates product insight from a rigorous public semantics reference covering
  object meaning, ownership, lifetime, invariants, and non-implications.
- Ships a progressively disclosed Practice Skill for pressure-triggered
  construction and evolution, read-only drift diagnosis, and explicitly
  authorized conservation-first trimming. Its complete intensive personal
  practice remains an opt-in CC0 reference rather than a required endpoint.
- Establishes deterministic promotion and exact development-laboratory revision
  provenance in `release-source.json`.

This candidate is source-only. It does not include signed or notarized binaries,
automatic updates, package-registry distribution, general cross-platform GUI
support, or stable compatibility across future preview versions.
