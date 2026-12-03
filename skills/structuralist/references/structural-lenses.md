# Structuralist Diagnostic Lenses

Compose these five lenses when diagnosing drift, untangling mixed prose,
choosing file or Mindflow SOE boundaries, or planning a refactor or trim. Load
them to sharpen judgment—never to impose mechanical splits.

## Distinction — *What is the same, what differs, and why does it matter?*

**Tension:** Separating concepts clarifies authority and change, while
over-splitting creates artificial borders, cross-file boilerplate, and drift.

**Diagnostic questions:**
- Are governing commitments (what must hold), formal realizations (what code
  currently does), and scoped evidence (what was observed under specific
  conditions) being blurred together?
- Are two documents grouped merely because both are Markdown, even though one
  governs project development and the other is a shipped downstream deliverable?
- Does a proposed distinction still matter if current filenames disappeared?

**Moves in practice:** Differentiate real collisions of responsibility;
recombine false splits that force readers to bounce between fragments of one
idea; keep open interpretation distinct from settled contract and settled
contract distinct from current test coverage.

## Position and Relation — *Where does meaning live, and how is it connected?*

**Tension:** Centralizing concentrates authority but risks overloading one file;
distributing serves focused contexts but risks orphan rules and unmaintained
edges.

**Diagnostic questions:**
- Where will a human maintainer or agent naturally look first when changing this
  behavior?
- Is lower-level code or test behavior pressuring an upstream contract (healthy
  feedback) or silently overriding it without explicit reform (drift)?
- Should a connection be expressed through **directory placement**, a **coarse
  same-folder Structure relationship** in `MINDFLOW.yaml`, or an **exact
  cross-folder link in prose** ([mindflow-operations.md](mindflow-operations.md))?

**Moves in practice:** Place each commitment at the narrowest owner with the
authority to govern it; author a Mindflow Structure relationship only between
peers in the same parent folder whose whole scope supports that claim; keep
fine-grained cross-folder references as ordinary Markdown links rather than
inventing noisy aggregate edges.

## Perspective — *Whose question is this document answering?*

**Tension:** Flattening perspectives forces evaluators and implementers through
one dense document; multiplying perspectives without clear authority creates
competing rulebooks.

**Diagnostic questions:**
- What specific reader and question give this file its reason to exist (for
  example: design evaluator in `profiles/`, implementer in `canonical_docs/`,
  protocol caller in `specs/`)?
- Can an intelligent reader unfamiliar with internal project history follow the
  problem, causal reasoning, tradeoffs, and limits here?
- Are two files offering genuinely distinct perspectives (e.g., *why* vs.
  *observable contract*), or merely repeating the same conclusions?

**Moves in practice:** Strip mechanical inventories, CLI flags, and procedural
checklists out of design perspectives when they obscure the causal argument,
moving them to contracts or specs; preserve plural peer perspectives where
subjects genuinely differ, while linking shared commitments to one owner.

## Temporality — *How does this meaning participate in time right now?*

**Tension:** Keeping every note "live" buries current authority under historical
accretion; deleting too aggressively erases rationale, caveats, or open choices
that still constrain future work.

**Diagnostic questions:**
- Which temporal role and Mindflow aspect fits this material today
  ([documentation-practice.md](documentation-practice.md)):
  - **Present Structure owner:** governs current design or behavior;
  - **Active Opening member:** unresolved direction or returning evidence
    deliberately held in present focus;
  - **Event discussion / summary:** revisitable account of how understanding
    changed, without claiming current contract authority;
  - **Anchor:** current interpretive lens pinned to an exact Git commit;
  - **Deferred question:** protected open choice with safe boundary and revisit
    trigger;
  - **Temporary scaffold:** active task coordination slated for deletion upon
    absorption; or
  - **Git-only history:** superseded phrasing whose live consequences already
    live in current owners?
- Is a crowded document holding *live uncertainty* that still needs to stay
  together during exploration, or *settled responsibilities* that now diverge in
  maintenance cadence?

**Moves in practice:** Stabilize, keep provisional, reopen, absorb, historicize
into an Event, pin an Anchor, or release into Git history. Never use age, line
count, or recent edits alone to infer whether meaning is live or expired.

## Transformation — *Expanding, absorbing, and repairing structural overload*

**Tension:** Expansion without absorption clogs high-level docs with settled
detail and expired plans; premature absorption freezes uncertain ideas; trimming
without conservation silently deletes obligations.

**Overload diagnosis & repair sequence:**
An owner is **structurally overloaded** only when it mixes responsibilities
requiring independent authority, audiences, or change cadences—never merely
because it is long. A strong signal is **change amplification**: when one
ordinary feature, test, benchmark, or Event edit repeatedly forces synchronized
updates in governance, theses, contracts, steering, or coverage tables,
downstream state has leaked into the wrong owner. When repairing overload or
trimming drift ([trim-practice.md](trim-practice.md)):

1. **Inventory obligations first:** list every commitment, invariant, failure
   boundary, evidence caveat, and open question in the current text.
2. **Choose the smallest clean move:** clarify internal sections or recombine
   false splits when authority is shared; split or reposition only the
   responsibilities that genuinely change independently.
3. **Absorb downward, keep rationale upward:** move exact behavioral rules to
   contracts/specs and enforceable invariants to code/tests while keeping
   enduring purpose and tradeoffs in design perspectives.
4. **Reconnect navigation:** update prose links, indexes, `MINDFLOW.yaml`
   registrations/relationships, and `Opening` or `Evolve` references together.
5. **Conservation audit before deletion:** verify every obligation from Step 1
   survived in its proper owner (or was explicitly retired by authorized
   decision) before deleting duplicate or provisional residue. Escalate whenever
   reconciliation requires choosing between competing project intents.
