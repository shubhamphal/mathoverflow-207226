# Unbounded Basis Supplements for Co-Monogenic Subgroups of a Countable-Rank Free Group (MathOverflow 207226)

Complete, self-contained Lean 4 disproof of
[MathOverflow question 207226](https://mathoverflow.net/questions/207226) (*"Primitive elements in
a free group"*, posed by Pablo on May 21, 2015), together with a standalone AMS LaTeX paper.

## Main Results

Let $F$ be the free group `FreeGroup ℕ` of countably infinite rank $\aleph_0$ (whose free bases are
all countably infinite and represented by `FreeGroupBasis ℕ (FreeGroup ℕ)`). Pablo asked whether
there exists an absolute finite constant $K$ (and in particular whether $K = 1$ suffices) such that
every subgroup $H \le F$ satisfying $\langle H \cup \{a\} \rangle = F$ for some $a \in F$ also
satisfies $\langle H \cup B_0 \rangle = F$ for some free basis $B$ of $F$ and some subset
$B_0 \subseteq B$ with $|B_0| \le K$. We resolve both parts in the negative and establish two sharp
positive companions:

1. **`Mathoverflow207226.mathoverflow_207226`** and
   **`Mathoverflow207226.not_forall_exists_primitive_supplement`**: No finite uniform bound $K$
   exists, and in particular one cannot take $K = 1$.
2. **`Mathoverflow207226.exists_subgroup_no_bounded_basis_normalClosure`**: For every $K \in \mathbb{N}$,
   there exist $H \le F$ and $a \in F$ with $\langle H \cup \{a\} \rangle = F$ such that for every
   free basis $B$ of $F$ and every subset $B_0 \subseteq B$ with $|B_0| \le K$, even adjoining the
   full normal closure $\mathrm{normalClosure}(B_0)$ fails to generate $F$ (having index at least
   $5$), proved by intersecting point-stabilizer preimages across prefix-pinned epimorphisms
   $F \twoheadrightarrow A_5$ via P. Hall's direct-power lemma, an explicit geodesic Schreier
   spanning-tree basis preserving root self-loops, and a uniform-fiber counting inequality.
3. **`Mathoverflow207226.finiteIndex_exists_primitive_supplement`** and
   **`Mathoverflow207226.normal_exists_primitive_supplement`**: Both infinite index and
   non-normality are indispensable—$K = 1$ always suffices whenever $[F : H] < \infty$ and whenever
   $H \trianglelefteq F$.

All theorems use strictly standard axioms `[propext, Classical.choice, Quot.sound]` (zero `sorry`,
zero custom axioms, zero `decide` tactic or `native_decide`, zero `maxHeartbeats` overrides) and
only two Mathlib imports (`Mathlib.GroupTheory.FreeGroup.IsFreeGroup` and
`Mathlib.GroupTheory.SpecificGroups.Alternating.Simple`).

## Repository Layout

- `Challenge.lean` — concise human-auditable statement module (48 lines).
- `Solution.lean` — re-exports `Mathoverflow207226` for mechanical verification by `lake comparator`.
- `Mathoverflow207226.lean` — complete self-contained Lean 4 formalization (2,167 lines).
- `paper/mathoverflow_207226.tex`, `paper/mathoverflow_207226.pdf` — standalone 7-page AMS LaTeX paper and compiled PDF.
- `comparator.json` — `lake comparator` verification specification (5 exported theorems).
- `formalization.yaml` — structured provenance, source alignment, and AI-assistance metadata.
- `LICENSE` — Apache License 2.0.

## Verification

```bash
python3 scripts/check-lean-sources.py
ruby scripts/validate-formalization.rb
lake exe cache get
lake build
./scripts/verify-comparator.sh
```

Structured according to [PalomarTemplate](https://github.com/PalomarRegistry/PalomarTemplate)
for registration at [https://submit.palomar-registry.org/](https://submit.palomar-registry.org/).
