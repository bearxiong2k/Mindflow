# Structuralist Documentation Practice

This reference defines the Structuralist documentation architecture, how it
scales from small projects to large systems, how changes route across owners,
and how to write and maintain each layer alongside Mindflow.

## The ten responsibilities

Give every maintained commitment one current owner and link to it from related
documents. Make the direction of authority explicit: design theses govern
behavioral contracts; exact specifications refine contracts; code and tests
realize them; scoped evidence can pressure any layer and trigger deliberate
reform.

| Responsibility | Default path when separated | What it owns and how it relates |
| --- | --- | --- |
| **Entrances & local rules** | `README.md`, `AGENTS.md`, `DOCUMENTATION.md` | Project orientation (`README.md`), concise agent working rules (`AGENTS.md`), and local ownership/routing discipline (`DOCUMENTATION.md`). Never a duplicate spec or status log. |
| **Purpose & design theses** | `profiles/` | Reviewer-facing essays explaining the problem, core insight, causal reasoning, tradeoffs, and durable boundaries. Govern behavioral contracts without mirroring schemas or CLI flags. |
| **Readable contracts** | `canonical_docs/` | Implementable behavioral contracts: meaning, inputs, outputs, invariants, lifetime, persistence, invalidation, and failure—kept distinct from current implementation coverage. |
| **Exact specifications** | `specs/` | Subordinate schemas, command grammars, diagnostic codes, and deterministic procedures created *only* when mechanical density interrupts a contract's readability. Canonical meaning prevails on conflict. |
| **Implementations & checks** | `src/`, `tests/`, etc. | Executable realizations and automated validators. Existing code demonstrates coverage; it never silently redefines an upstream contract. |
| **Scoped evidence** | `evidence/` or beside benchmarks/tests | Concrete observations, inputs, reproduction steps, claim limits, and counterevidence—kept separate from both starting premises and governing commitments. |
| **Continuing steering** | `long_term_steering/` | Nonnormative multi-turn directions stating durable intent, concise present state, one active edge, and an explicit absorption boundary. Typically forms `Opening`. |
| **Event discussions & summaries** | `evolve/` | Authored reasoning: the question or pressure, serious alternatives, how understanding changed, and links to current consequence owners. Summaries synthesize child Events without replacing current contracts. |
| **Protected deferred choices** | `deferred_questions/` | Live unresolved choices that would alter a protected boundary, paired with a current safe boundary and an evidence-based revisit condition. Deleted once resolved and absorbed. |
| **Temporary scaffolds** | `temp_scaffold/` | Unregistered, disposable task plans, checklists, bounded reviews, or deliverable/publication sidecars (paper, slide, or launch plans) reciprocally linked in prose to one accountable owner. Absorbed and deleted together when finished. |
| **Maintenance procedures** | `trim_manual/` | Nonnormative reusable procedures created only after a specific drift pattern recurs ([trim-practice.md](trim-practice.md)). Subordinate to normative owners; contains diagnostic and conservation steps, never live inventories or active tasks. |

## Scaling by real pressure (compact to layered)

Never create empty directories in advance to match a diagram. Start with the
smallest arrangement that keeps distinct authorities clear, and split layers
only when real structural overload appears ([structural-lenses.md](structural-lenses.md)):

- **Compact project (1–4 prose files):** Keep purpose, accepted behavior, and
  local working rules in one `DESIGN.md` or `project.md`, with a short
  `AGENTS.md` entrance. Add individual `evolve/` discussion files or `evidence/`
  notes only when real decisions or measurements need independent inspection.
- **Growing project:** Extract `long_term_steering/` when multiple open
  directions carry independent multi-turn edges; separate `profiles/` from
  `canonical_docs/` when architectural rationale for evaluators and behavioral
  contracts for implementers diverge in audience and edit cadence; extract
  `specs/` only for contracts whose exact schemas or grammars obscure prose.
- **Existing repositories:** Map these responsibilities onto coherent folders
  already in use (for example, keeping an established `docs/architecture/` tree
  unless reorganization is requested). Always write the repository's active
  ownership and routing rules into its own `AGENTS.md` or `DOCUMENTATION.md` so
  contributors understand the system without Structuralist installed.

When a long-lived project reaches full differentiation, its Mindflow Structure
commonly resembles:

```mermaid
flowchart TD
    subgraph project["project/"]
        direction TB
        readme["README.md<br/>Project entrance"]
        agents["AGENTS.md<br/>Agent entrance"]
        documentation["DOCUMENTATION.md<br/>Documentation process"]
        profiles["profiles/<br/>Design theses"]
        canonical["canonical_docs/<br/>Behavioral contracts"]
        specs["specs/<br/>Exact specifications"]
        source["src/<br/>Implementation"]
        evidence["evidence/<br/>Observations and limits"]
        steering["long_term_steering/<br/>Continuing directions"]
        events["evolve/<br/>Discussions and summaries"]
        deferred["deferred_questions/<br/>Protected open choices"]
        maintenance["trim_manual/<br/>Maintenance procedures"]
    end

    profiles -->|governs| canonical
    canonical -->|refined in exact form by| specs
    canonical -->|implemented by| source
    steering -->|tracks development of| profiles
    steering -->|tracks development of| canonical
    events -->|records accepted reasoning for| profiles
    events -->|records accepted reasoning for| canonical
    events -->|is governed by| documentation
    evidence -->|supports| steering
    deferred -->|prompts reconsideration in| events
    maintenance -->|provides trimming guidance for| canonical
```

## Route each change across its full consequence chain

Read the affected owner and its upstream/downstream neighbors before editing:

| Kind of change | Required coordinated updates |
| --- | --- |
| **Product thesis, principle, or durable boundary** | Record weighed alternatives and changed understanding in an `evolve/` Event; update the owning profile and absorb behavioral consequences into canonical contracts. |
| **Observable behavior, invariant, or lifecycle** | Update every affected contract alongside exact specs, code, and tests (or record an explicit implementation gap in steering when design intentionally precedes code). |
| **Exact schema, CLI grammar, or wire format only** | Update the subordinate spec, code, and tests; confirm canonical meaning still holds. |
| **Bug fix within an accepted contract** | Repair code and tests; update prose only where an existing statement was inaccurate. Routine fixes need no Event, steer, or scaffold. |
| **New experiment, benchmark, or observation** | Record inputs, conditions, results, claim limits, and counterevidence at the evidence owner; if it shifts project understanding or commitments, record an Event and update affected owners. |
| **New or settled continuing direction** | Update steering and explicit `Opening` membership; when settled, absorb durable meaning into owners, delete any linked scaffold + prose link together, and retire exhausted steering prose. |
| **Genuinely unresolved protected choice** | Record the question, current safe boundary, and evidence-based revisit condition in `deferred_questions/` (remove once resolved). |
| **Recurring documentation or workspace drift** | Tighten with destination-first conservation ([trim-practice.md](trim-practice.md)); distill a focused `trim_manual/` procedure only when recurrence warrants it, linking the normative owner and concluded Event without copying live counts or checklists. |
| **Editorial clarity or navigation repair** | Tighten the owner and repair affected links/anchors; preserve every obligation and caveat. |

## Working through development and evidence

- **Premises vs. claim gates:** Separate the premise needed to start work from
  the evidence gate protecting a stronger later claim. Construction or repair
  needs clear intended behavior and boundary checks; end-to-end benefit,
  comparative wins, and independent transfer require scoped empirical evidence
  matching each claim—never let a late-stage gate block prerequisite
  construction or routine bug fixes.
- **Honest scope:** A passing test proves what it tests; a local win may leave
  end-to-end cost unchanged; a tie or negative result is valuable evidence that
  can sharpen the question. Preserve counterevidence rather than smoothing it
  away.
- **Scaffolds and sidecars stay disposable:** Use an unregistered
  `temp_scaffold/` file only while coordinating multi-step active work or a
  deliverable sidecar (such as a paper, slide, or launch plan). State its owner
  link, intended outcome, next step, and deletion condition; rewrite around the
  remaining edge rather than keeping a finished task log. Keep paper or launch
  claim labels local to the sidecar, link rather than copy evidence tables, and
  ensure engineering commitments and evidence accounts remain self-justified
  once the scaffold and its reciprocal owner link are deleted together.

## Writing for each reader

- **Local documentation rules (`DOCUMENTATION.md`):** State durable authority
  order, role boundaries, change routing, and validation outcomes that remain
  true when ordinary features, evidence cases, steering edges, or Events
  change—avoiding live inventories or counts that amplify routine edits.
- **Profiles / design theses:** Write for a thoughtful reviewer unfamiliar with
  internal history. Open with the real problem, argue from cause and tradeoff,
  avoid defensive jargon piles, workflow checklists, or schema inventories, and
  end with clear tests.
- **Behavioral contracts:** Give one unambiguous current answer per object or
  operation without forcing readers to trace internal code paths, test
  witnesses, or decision chronology.
- **Steering:** Keep only durable intent, concise established state, one current
  edge (or explicit paused reactivation trigger), and the absorption
  boundary—never a chronological diary or second spec.
- **Events and summaries:** Capture *why* understanding shifted, what serious
  alternatives lost (or remain open), and where accepted consequences now live.
  Summaries synthesize the meaning of a group rather than listing child titles.

## Maintenance and completion checklist

After a milestone or suspected drift, run a conservation-backed tightening pass
([trim-practice.md](trim-practice.md)). Before declaring a documentation or
cross-layer task complete:

1. **Single ownership:** Every changed commitment has one owner; duplicated
   explanations have been replaced by links after confirming conservation.
2. **Cross-layer agreement:** Profiles, contracts, exact specs, code/tests, and
   evidence claims agree—with any unimplemented scope stated explicitly in
   steering.
3. **Clean temporal state:** Active `Opening` reflects current open concerns;
   finished scaffolds and their owner links are deleted together; resolved
   deferred questions are absorbed and removed.
4. **Valid Region & links:** All local Markdown links and `#anchor` fragments
   resolve; when `MINDFLOW.yaml` exists, `mindflow check --json` passes and
   changed scopes pass the [navigation review](mindflow-operations.md#checking-navigable-relationships).
5. **Diff review:** Inspect the full `git diff` to confirm no unique obligation,
   caveat, or unrelated work was accidentally dropped.
