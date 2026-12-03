# Mindflow SOE and CLI Operations

Use this reference whenever inspecting, curating, validating, or mutating a
Mindflow Region (`MINDFLOW.yaml` and the `mindflow` CLI). For documentation
layers and routing, see [documentation-practice.md](documentation-practice.md);
for boundary and overload judgment, see [structural-lenses.md](structural-lenses.md);
for tightening drifted layers and `trim_manual/` procedures, see
[trim-practice.md](trim-practice.md).

## Version, format, and setup boundaries

- **Format `2026-10-27` only:** `MINDFLOW.yaml` is the sole authored Mindflow
  metadata file. Bound Markdown stays pure prose (no Mindflow frontmatter).
  Generated Mermaid (`PROJECT_MAP.mmd` or `--mermaid` output) is disposable view
  output, never an authored input.
- **Check before mutating:** Run `mindflow --version` and, when `MINDFLOW.yaml`
  exists, `mindflow version --json`. Never run `mindflow init` over an existing
  manifest. If a project uses an older format, follow `mindflow update-handoff`
  for a separately reviewed manual migration rather than inventing fallback
  parsers.
- **Initializing a new Region:** Run `mindflow --root /path/to/repo init` only
  inside a Git worktree when Mindflow setup is explicitly requested. It writes
  an empty manifest; curate meaningful entries afterward rather than registering
  every file in the repository.

## Bounded agent navigation

Avoid dumping the entire repository when answering a focused question:

```sh
# 1. Probe a folder's derived hierarchy and incident boundary relationships:
mindflow topology probe [DIRECTORY] --depth 1 --max-nodes 128 --mermaid

# 2. Read exact captured prose by component ID or relative path:
mindflow topology read COMPONENT_OR_PATH

# 3. Inspect active Opening concerns, Event history, or Anchors:
mindflow opening show --json
mindflow evolve events --offset 0 --limit 64 --json
mindflow anchor list

# 4. Recall exact historical Git bytes alongside a present concern:
mindflow evolve select \
  --concern "What earlier boundary constrains this change?" \
  --source REV path/to/file.md \
  --anchor anchor-name

# 5. Observe document volume and Git growth (disposable review signal only):
mindflow qc --commits 30 --json
```

- Read the probed folder's hierarchy first, then its incident relationships, and
  follow exact cross-folder Markdown links inside owner prose.
- Keep stable component IDs distinct from mutable file paths.
- Reserve `mindflow status --json` for tasks requiring complete whole-Region
  orientation.
- Treat `mindflow qc` counts and churn strictly as inspection cues—never as an
  automatic trigger to split or delete a file.

## Curating Structure and Opening in `MINDFLOW.yaml`

- **Deliberate per-entry registration:** Each `components` entry maps one stable
  ID to one exact relative `path`, with optional concise `description` (adding
  orientation beyond the filename) and optional `index: true` (on navigation
  Markdown files only).
- **Filesystem authority:** Names, entry kinds, containment, and folder role
  context come from disk. Registering a directory does *not* register its
  children. Unregistered intermediate folders appear automatically as
  navigational context without component IDs, relationships, or SOE membership.
  *(Note: placing an `index: true` file inside an unregistered non-root folder
  emits an advisory `check` warning because its folder remains context.)*
- **Coarse formal targets:** Source trees (e.g., `src`, `gui`) or non-Markdown
  files may be registered as coarse boundary targets so prose layers can declare
  `implemented by` relationships without ingesting source files into the Region.
- **Same-folder peer relationships:** Every relationship in `relationships` uses
  a declared `relationship-types` entry (`directional`, `bidirectional`, or
  `either`) and connects two registered components sharing the **same immediate
  parent directory** (the root `.` has no parent and cannot be an endpoint). A
  folder-to-folder edge states a coarse claim between those scopes and implies
  nothing about individual descendants; keep cross-folder file-to-file claims as
  ordinary Markdown links.
- **Explicit Opening (`opening.files`):** Ordered list of non-index Markdown
  component IDs (excluding any current Anchor document) holding unresolved
  directions or returning evidence pressure. Opening is independent of activity
  and Event history; leaving `opening.files` implies neither completion nor
  deletion. To register and open a new peer steering file in one reviewed step,
  you may use `change plan` / `change apply` with `"operation":
  "open-opening-branch"`.

## Authoring Events and summaries

### Recording a discussion Event

1. Write or update an ordinary Markdown file (typically under `evolve/`) stating
   the question or pressure, meaningful alternatives, scoped evidence and
   remaining uncertainty, how understanding changed, and links to the current
   owners carrying accepted consequences. Titles derive from filenames; an
   unresolved discussion is valid, and routine bug fixes or typos need no Event.
2. Register and append the Event in depth-first reading order using a reviewed
   change proposal:

   ```sh
   printf '%s\n' '{"operation":"register-event","component":"event_topic","file":"evolve/2026-11-23-topic.md"}' \
     | mindflow change plan --input-json - > /tmp/event-proposal.json
   # Inspect the unified manifest diff in /tmp/event-proposal.json, then apply:
   mindflow change apply --input-json /tmp/event-proposal.json
   rm -f /tmp/event-proposal.json
   ```

   Pass `"parent_event": "summary_id"` in the input JSON to append as the last
   child of an existing summary Event. `register-event` reuses an existing
   matching component registration if present, keeps `evolve.events` in full
   depth-first forest reading order (preventing divergent-order `check`
   warnings), and invents no prose or Opening transitions. Direct surgical
   `MINDFLOW.yaml` edits are also valid when preserving hand-formatted YAML—keep
   Event definitions in that same depth-first reading order.

### Authoring summaries and optional Opening transitions

- **Summaries:** Add a summary Event (`children: [child_a, child_b]`) when
  readers benefit from an authored synthesis explaining what a group of
  developments meant together—not merely to hide a long list. Each Event has at
  most one parent in an acyclic forest. Folding in the GUI is local presentation
  and never substitutes for absorbing settled commitments into current owners.
  Consolidating or removing Events is rare and requires conserving differential
  history, unresolved deferred IDs, and transitions first
  ([trim-practice.md](trim-practice.md#4-event-and-discussion-history-sprawl)).
- **Opening-file transitions:** Omit `opening` on discussion-only Events. Add
  `opening: {predecessors: [...], successors: [...]}` *only* when the Event
  genuinely records open files starting, branching, merging, or leaving that
  recorded flow. Never fabricate transitions to force the recorded flow's tail
  to match current `opening.files`.
- **Moves vs. retirement vs. deletion:** On file renames/moves, keep the same
  component ID and update `path` plus prose links together. Unregistering a
  component leaves its file on disk; if a retained Event transition still names
  that retired ID, record its last-known path and non-empty description under
  `historical-components` (never giving one ID both current and historical
  entries).

## Checking navigable relationships

After any semantic or `MINDFLOW.yaml` edit, run `mindflow check --json` (fixing
all errors and reviewing any advisory warnings). Whenever Structure
registrations, moves, or relationships changed, also perform this navigation
review:

1. Run `mindflow topology probe --depth 1 --max-nodes 128 --mermaid` at the root
   and on each changed directory scope.
2. Read the derived hierarchy first, then check that incident relationships
   truthfully express the consequential authority, realization, steering, or
   evidence connections between peers in that folder.
3. Follow `mindflow topology read` on touched owners to confirm exact cross-folder
   connections live as valid Markdown links where folder-level edges would
   overstate them.
4. Confirm deliberate containment-only folders remain clean rather than adding
   artificial edges to hit a visual target.
