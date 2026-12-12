# Erdős Problem #393: Lean 4 proof

Lean-checked proof, conditional on abc, public here since 8 Dec 2026 (https://github.com/max-otc/crx-erdos-393, commit b9ea551), a port of Daniel Veljjanoski's proof (PALOMAR-2026-11-02-000011). Unconditional since OpenAI's abc release on 12 Dec 2026; the Lean build against openai/math passes with standard axioms.

**Result.** `Challenge.lean` states, and `Solution.lean` proves, Erdős Problem 393 in its formal-conjectures form (`Erdos393.erdos_393`, commit 599cfdf): f(n) → ∞, where f(n) is the least m ≥ 1 such that n! = a₁⋯a_t with a₁ < ⋯ < a_t = a₁ + m. A second theorem, `Erdos393.erdos_393.variants.not_infinitely_often_one`, proves that f(n) = 1 for only finitely many n: the negation of formal-conjectures `Erdos393.erdos_393.variants.infinitely_often_one`. Axioms: propext, Classical.choice, Quot.sound.

**Proof.** The proof is due to Daniel Veljjanoski (`github.com/veljjanoski/erdos393-palomar`, commit `ec05768`, Apache-2.0; Palomar entry PALOMAR-2026-11-02-000011). It formalises Luca's argument (Glas. Mat. Ser. III 37 (2002), Proposition 1) for the polynomials ∏_{i∈T} (x + i); erdosproblems.com notes that Luca's theorem gives #393 under abc. `Derivations.lean` ports his proof to Lean v4.34.1 and Mathlib `d13f23b7` and keeps his notice. The abc input is `OAI.NumberTheory.ABC.abc.variants.lt_constant_mul` from openai/math (https://github.com/openai/math, commit 0a7d702).

**OAI/.** The import closure of `OAI.NumberTheory.ABC.Main` (505 files), copied verbatim from `lean/` of openai/math at commit 0a7d702, under its Apache-2.0 licence (`OAI/LICENSE`). `OAI/SHA256SUMS` lists the files.

**Build.** Lean v4.34.1, Mathlib `d13f23b7`: `lake exe cache get && lake build`.

**History.** Branch `main` holds the 8 December 2026 version, which proved the same statement from the abc conjecture as a hypothesis.

**License.** Apache-2.0 (`LICENSE`). `Derivations.lean` is adapted from Daniel Veljjanoski's Apache-2.0 work. Definitions and statements copied from formal-conjectures (Google DeepMind) are under its Apache-2.0 licence.

Max Guillabert (CRX), 12 December 2026.
