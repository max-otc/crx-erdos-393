# Erdős Problem #393, conditional on the abc conjecture

**Credit.** The proof is due to Daniel Veljjanoski (`github.com/veljjanoski/erdos393-palomar`, commit `ec05768`, Apache-2.0; Palomar entry PALOMAR-2026-11-02-000011). It formalises Luca's argument (Glas. Mat. Ser. III 37 (2002), Proposition 1) for the polynomials ∏_{i∈T} (x + i). erdosproblems.com notes that Luca's theorem gives #393 under abc. This repository ports his proof to Lean v4.37.0-rc1 and Mathlib `31ce06ea` and connects it to the abc statement released by L. Alpöge.

**Statement.** Erdős Problem #393, `f(n) → ∞`, copied verbatim from formal-conjectures (`ErdosProblems/393.lean`, `erdos_393`) as `FC_erdos_393`, with the definition `f` copied verbatim.

**Hypothesis.** The abc conjecture in the Masser–Oesterlé form (`MasserOesterle`, `AbcCond/Conjectures.lean`). `masserOesterle_of_statement` derives it from `AbcInequalityRationals.Statement`, the explicit abc statement released by L. Alpöge on 7 December 2026 (`Alpoge/`, copied byte for byte; its proof is not yet released). `abcFinite_of_masserOesterle` derives the formal-conjectures form `ABC.abc` (`ABCFinite`).

**Theorems** (`AbcCond/Erdos393.lean`, namespace `AbcCond.Erdos393`):

| Theorem | Statement | Axioms |
|---|---|---|
| `erdos_393_variants_luca` | `ABCFinite → Tendsto f atTop atTop` (formal-conjectures `erdos_393.variants.luca`) | propext, Classical.choice, Quot.sound |
| `erdos_393_of_abc` | `MasserOesterle → FC_erdos_393` | propext, Classical.choice, Quot.sound |
| `erdos_393_of_statement` | `AbcInequalityRationals.Statement → FC_erdos_393` | propext, Classical.choice, Quot.sound |
| `erdos_393` | the same from Alpöge's statement | also `sorryAx` until his proof is released |

**Build.** Lean v4.37.0-rc1, Mathlib `31ce06ea`: `lake exe cache get && lake build`.

**License.** Apache-2.0 for `AbcCond/`. `AbcCond/Erdos393.lean` is adapted from Daniel Veljjanoski's Apache-2.0 work; its header keeps his notice and lists the changes. The files in `Alpoge/` belong to their author (`Alpoge/SOURCE.md`).

Max Guillabert (CRX), 8 December 2026.
