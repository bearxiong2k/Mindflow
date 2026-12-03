# Trimming, Tightening, and Reusable Trim Manuals

Use this reference when tightening drifted documentation, cleaning up flooded
steering or Event history, pruning shadow coverage bookkeeping or generated
workspaces, or distilling a recurring cleanup into a project-local
`trim_manual/` procedure. For layer roles and everyday change routing, see
[documentation-practice.md](documentation-practice.md); for boundary judgment,
see [structural-lenses.md](structural-lenses.md); for `MINDFLOW.yaml` and CLI
operations, see [mindflow-operations.md](mindflow-operations.md).

Project-local normative rules (`DOCUMENTATION.md`, `AGENTS.md`, profiles, and
behavioral contracts) always govern. Trimming clarifies ownership, authority,
and reviewability—a smaller line count is a diagnostic byproduct, never the
goal.

## Core laws of conservation-backed trimming

- **Signals justify inspection, never automatic deletion:** File length, age,
  commit churn, `mindflow qc` counts, `.gitignore` status, repeated terms, or
  large tables show *where to inspect*, not *what to cut*. Dense stable schemas
  belong in `specs/`; rich causal arguments belong in `profiles/`. Real drift is
  **duplicated authority, misplaced lifetime, premature gate migration, unowned
  claims, or change amplification**.
- **Trace change amplification:** Ask what else must be edited when one ordinary
  feature, test, benchmark, or Event changes. Repeated co-edits between routine
  downstream work and `DOCUMENTATION.md`, a profile, a contract, steering, or a
  coverage table reveal downstream state sitting in an upstream or parallel file.
- **Verify or update the destination first:** Build an owner map before deleting
  prose, configuration caches, or history. A *plausible* owner path is not
  conservation—confirm the target owner, test, preset, or carrier actually holds
  the obligation, caveat, or recipe (updating it first if needed). Never shrink
  a decided contract to match incomplete code or erase a typed negative or
  unsupported boundary.
- **Repair incoming links directly:** Update links, `#anchor` fragments,
  indexes, and `MINDFLOW.yaml` references to point to the true owner. Never
  leave empty compatibility headings, redirect stubs, or shadow archives.
- **Keep active review state disposable:** When a multi-file trim needs a live
  inventory or owner map across steps, hold it in an unregistered
  `temp_scaffold/` file reciprocally linked to its accountable owner, and delete
  both upon completion.

## Six recurring drift patterns and how to trim them

### 1. Local documentation-process self-pollution

- **Drift signals:** `DOCUMENTATION.md` or `AGENTS.md` requires coupled edits
  during ordinary feature, benchmark, steering, or `MINDFLOW.yaml` changes
  because it narrates current file/component inventories, format revisions,
  object or Event counts, commit hashes, active frontier status, or rationale.
- **Governance stability test:** *Would this statement remain true if an
  ordinary implementation, evidence case, steering edge, Region registration,
  Event, or Anchor changed without altering repository governance?*
- **Trim sequence:** Retain only durable authority order, role boundaries,
  change-routing rules, and required validation outcomes. An exact path may stay
  when assigning a stable carrier responsibility, without listing its changing
  members or contents. Replace live snapshots and counts with links to the
  carrier, steer, or validator that owns or generates them.

### 2. Cross-layer drift across theses, contracts, specs, and sidecars

- **Drift signals:**
  - **Profiles / design theses** accumulate development workflows, experiment
    instructions, maturity checklists, or protocol field tables that obscure the
    underlying problem, causal insight, and tradeoffs for an outside reviewer.
  - **Behavioral contracts (`canonical_docs/`)** explain replaceable internal
    mechanics (how current code caches, packs, ranks, or draws) after observable
    behavior is clear; mix a semantic invariant, current support status, and test
    witness in one paragraph; list source/test paths or fixture counts; or
    promote one benchmark/case into a universal requirement.
  - **Exact specifications (`specs/`)** copy another owner's payload validation
    (creating dual edit points) or absorb private caches and support tables.
  - **Deliverable or publication sidecars** (paper plans, slide/launch plans,
    external narrative drafts) start dictating engineering priorities, redefining
    contracts, or duplicating evidence tables.
- **Classification tests:**
  1. *Independent-implementation test:* Must two independent conforming
     implementations agree on this statement to preserve meaning,
     interoperability, or promised behavior? Keep observable semantics,
     authority, invariants, lifetimes, invalidation, and typed negative
     outcomes in contracts; move dense stable schemas, grammars, encodings, and
     diagnostic codes to a same-numbered `specs/` companion *only* when density
     interrupts contract reading; leave replaceable heuristics, geometry,
     tie-breaks, and exact test witnesses to code and direct tests; route
     realized-coverage gaps to steering or build-local checks.
  2. *Sidecar-removal test:* Temporarily disregard any disposable paper,
     presentation, or launch plan. Engineering purposes, behavioral contracts,
     and evidence accounts must remain complete and justified on their own when
     the sidecar is removed.
- **Match remedy to defect:** Distinguish an unexplained contract
  (documentation), a missing exact representation (spec), an expressible problem
  lacking an adequate algorithm (implementation), an experiment lacking
  discriminating pressure (evidence), and a bounded win lacking independent
  transfer (broader evaluation).

### 3. Flooded steering and premature gate migration

- **Drift signals:** Steering (`long_term_steering/`, `Opening` files, or
  overviews) grows harder rather than easier to read as work succeeds—readers
  must replay completed checkpoints, test matrices, benchmark numbers, or
  Event-by-Event `Opening` chronology just to find the one active question or
  pause trigger; the same milestone is copied across overview, steer, Anchor,
  and `README.md`; or a high bar protecting a *later* claim (end-to-end win,
  external transfer) migrates backward to block prerequisite construction or
  routine maintenance.
- **Trim sequence:**
  1. Rewrite the active edge first so **one bounded active question and stop
     condition**—or **one explicit pause and concrete reactivation trigger**—is
     immediately legible without history.
  2. Express long-horizon maps as reusable questions, prerequisites, and claim
     ceilings rather than one-off first-case instructions, test names, or counts.
  3. Bind each evidence gate to the specific claim it protects, freeing
     prerequisite construction and bug fixes from late-stage comparative gates.
  4. Summarize settled work by durable theme with links to contracts, evidence,
     and Event discussions; leave step-by-step chronology to Git and `evolve/`.

### 4. Event and discussion history sprawl

First separate a **navigation/reading problem** from **redundant history**:

- **Default—authored summary Event (non-destructive):** When related discussions
  are hard to read together, write a summary synthesizing the shared question,
  shifts in understanding, and links to current consequence owners, grouping the
  finer Events under `children` ([mindflow-operations.md](mindflow-operations.md#authoring-events-and-summaries))
  while keeping the original files intact. Never delete focused or recent
  discussions merely because a summary exists.
- **Rare—mature-batch consolidation:** Remove source discussion files *only* for
  a substantial, explicitly bounded, fully concluded and absorbed batch whose
  rationale is obscured by heavy repetition, after confirming that every live
  open choice is in `deferred_questions/`, incoming links and Mindflow Event
  references are inventoried, and Git preserves forensic bytes:
  1. Reorganize by **questions a current contributor asks** rather than dates or
     checkpoints.
  2. Conserve **differential history**—what earlier design failed and why, what
     pressure or observation changed the judgment, serious rejected
     alternatives, reversed decisions, negative comparisons, resolved
     deferred-question outcomes, and links to current owners (without copying
     current contract prose).
  3. Explicitly preserve, compose, or retire Mindflow `evolve.events` memberships
     and `opening` transitions, repair all incoming links directly, and resume
     ordinary per-decision Events afterward.

### 5. Verification and coverage bookkeeping amplification

- **Drift signals:** Coverage matrices, capability audits, or test registries
  mirror source nouns (every function, operation, flag, or fixture), force
  synchronized multi-file edits for ordinary feature work, leak into exported,
  installed, or runtime code without a maintained external consumer, treat a
  test-name string in a table as proof the test ran, or rely on brittle tests
  asserting exact population counts and limitation prose.
- **Trim sequence:** Separate four verification roles:
  1. *Direct semantic and integration tests* for detailed positive, negative,
     invalid, unsupported, and round-trip behavior;
  2. *Test-runner / CI output* for execution attestation;
  3. *Public compatibility declarations* for external version, schema, ABI, or
     extension promises; and
  4. *Coarse capability summaries* (when needed) collapsed to broad semantic
     boundaries and kept build/dev-local unless an external consumer requires
     them.
  Replace source-count and exact-prose assertions with structural invariant
  tests, verify an ordinary feature edit touches only code and direct tests
  unless a coarse capability or compatibility boundary changed, and never invent
  a replacement tracking manifest after removing one.

### 6. Generated, build, and scratch workspace hygiene

- **Drift signals:** Ignored or generated trees (`build/`, caches, benchmark or
  qualification workspaces) accumulate with duplicate configs, stale source-path
  caches after moves, leftover one-shot runs, or disk pressure.
- **Trim sequence:**
  1. **Inventory before deleting:** Check `git status --short` (any tracked file
     requires ordinary source review), active OS processes or locks, cached
     configure flags and dependency revisions, and unique logs or qualified
     measurements. Never treat `.gitignore` status, age, size, or a pre-move
     path string as automatic deletion authority—and never keep gigabytes of
     objects merely because the configure command went unrecorded.
  2. **Conserve recipes and evidence first:** Extract useful cache-only flags
     and dependency revisions into maintained presets or scripts, and move
     qualified empirical results plus validity metadata to their durable
     evidence owner before deleting a workspace.
  3. **Remove only classified, idle exact paths:** Delete exact target paths
     individually (never broad globs or active trees; keep or quarantine
     unknown or unreproducible workspaces and ask), then verify retained presets
     and test discovery still load cleanly.

## Before-and-after conservation review

Before accepting any trim, confirm concrete answers to:

1. **Ownership & contracts:** Who owns each affected behavior now, and did every
   typed input/output, invariant, lifetime, invalidation rule, and negative or
   unsupported boundary survive without weakening contracts to match current
   code?
2. **Rationale & limits:** Can a reader still recover causal design tradeoffs,
   rejected or reversed alternatives, empirical conditions and counterevidence,
   and every live `deferred_questions/` record?
3. **Steering & gates:** Is the single active question (or paused reactivation
   checkpoint) immediately clear without replaying finished checkpoints, with
   each gate matched to the claim it protects?
4. **Executability & reduced coupling:** Do direct tests, public compatibility
   surfaces, reproducible build presets, local links/anchors, and Mindflow
   `Structure`, `Opening`, `Evolve`, and `Anchor` bindings pass—and did coupled
   edit paths drop for a representative downstream change?

If any protected answer vanished rather than moving to a verified owner, restore
it before finishing.

## When and how to distill a project-local `trim_manual/`

- **Earn manuals by recurrence:** Do not create `trim_manual/` in advance or
  turn a one-time cleanup plan into a manual. Add a manual *only* when a
  completed review or credible recurrence shows a specific drift pattern will
  return; fix blind spots in an existing manual before creating another.
- **Keep manuals nonnormative and stateless:** A `trim_manual/` sits outside the
  authority chain—if it conflicts with `DOCUMENTATION.md`, profiles, or
  contracts, the normative owner wins and the manual is corrected. Store **no**
  current counts, live review status, active checklists, repository policy, or
  unresolved choices inside a manual.
- **Include six compact elements:**
  1. *Drift pattern & investigation triggers* (diagnostic cues, not automatic
     deletion rules);
  2. *Protected boundaries & owners* that must remain distinct;
  3. *Ordered classification questions & routing table* mapping suspect material
     to its single owner;
  4. *Safe edit sequence* (destination check, rewrite, link and manifest repair);
  5. *Conservation checks, validation, and explicit "Do not..." failure modes*;
     and
  6. *Learning trace* linking the governing local rule and the concluded Event
     or discussion from which the method was distilled.
