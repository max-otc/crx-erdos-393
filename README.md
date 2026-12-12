# Erdős Problem #393: Lean 4 proof

Lean-checked proof, conditional on abc, public here since 8 Dec 2026 (https://github.com/max-otc/crx-erdos-393, commit b9ea551), a port of Daniel Veljjanoski's proof (PALOMAR-2026-11-02-000011). Unconditional since OpenAI's abc release on 12 Dec 2026; the Lean build against openai/math passes with standard axioms.

**Version 2 (12 December 2026).** Branch `palomar-v2`, commit [bf7b1fe](https://github.com/max-otc/crx-erdos-393/tree/bf7b1fee8c98bc50e409d799e8b0b62aa73638ec): `Erdos393.erdos_393` (f(n) → ∞) and the negation of `Erdos393.erdos_393.variants.infinitely_often_one`, with the abc theorem of openai/math (commit 0a7d702) in place of the hypothesis.

## Version 1 (8 December 2026)

**Credit.** The proof is due to Daniel Veljjanoski (`github.com/veljjanoski/erdos393-palomar`, commit `ec05768`, Apache-2.0; Palomar entry PALOMAR-2026-11-02-000011). It formalises Luca's argument (Glas. Mat. Ser. III 37 (2002), Proposition 1) for the polynomials ∏_{i∈T} (x + i). erdosproblems.com notes that Luca's theorem gives #393 under abc. This repository ports his proof to Lean v4.37.0-rc1 and Mathlib `31ce06ea` and connects it to the abc statement released by L. Alpöge.

**Statement.** Erdős Problem #393, `f(n) → ∞`, copied verbatim from formal-conjectures (`ErdosProblems/393.lean`, `erdos_393`) as `FC_erdos_393`, with the definition `f` copied verbatim. The site also asks how f(n) behaves. Under abc, n − O(log n) ≤ f(n) ≤ n − 2: a sketch by T. Tao (2025) and a write-up by Turturean (2026), both on the erdosproblems forum thread for #393. This repository does not formalise that estimate.

**Hypothesis.** The abc conjecture in the Masser–Oesterlé form (`MasserOesterle`, `AbcCond/Conjectures.lean`). `masserOesterle_of_statement` derives it from `AbcInequalityRationals.Statement`, the explicit abc statement released by L. Alpöge on 7 December 2026 (`Alpoge/`, fetched by `fetch-alpoge.sh` and checked by SHA-256; its proof is not yet released). `abcFinite_of_masserOesterle` derives the formal-conjectures form `ABC.abc` (`ABCFinite`).

**Theorems** (`AbcCond/Erdos393.lean`, namespace `AbcCond.Erdos393`):

| Theorem | Statement | Axioms |
|---|---|---|
| `erdos_393_variants_luca` | `ABCFinite → Tendsto f atTop atTop` (formal-conjectures `erdos_393.variants.luca`) | propext, Classical.choice, Quot.sound |
| `erdos_393_of_abc` | `MasserOesterle → FC_erdos_393` | propext, Classical.choice, Quot.sound |
| `erdos_393_of_statement` | `AbcInequalityRationals.Statement → FC_erdos_393` | propext, Classical.choice, Quot.sound |
| `erdos_393` | the same from Alpöge's statement | also `sorryAx` until his proof is released |

**Other theorems of the formal-conjectures file** (`AbcCond/Erdos393Variants.lean`). `f(n) → ∞` makes each set `{n | f n = m}` finite, which gives:

| Theorem | formal-conjectures statement | Axioms |
|---|---|---|
| `erdos_393_not_infinitely_often_one_of_abc` | `MasserOesterle → ¬ erdos_393.variants.infinitely_often_one` (f(n) = 1 only finitely often) | propext, Classical.choice, Quot.sound |
| `erdos_393_berend_osgood_of_abc` | `MasserOesterle → erdos_393.variants.berend_osgood` (density 0) | propext, Classical.choice, Quot.sound |
| `erdos_393_bui_pratt_zaharescu_of_abc` | `MasserOesterle → erdos_393.variants.bui_pratt_zaharescu` (O(N^{33/34})) | propext, Classical.choice, Quot.sound |
| the same three without `_of_abc` | from Alpöge's statement | also `sorryAx` until his proof is released |
| `one_le_f`, `f_three`, `f_seven_le_two`, `f_le_sub_two`, `f_one` | the five `category test` theorems, with the formal-conjectures proofs | propext, Classical.choice, Quot.sound |

Berend–Osgood (1992) and Bui–Pratt–Zaharescu (2023) prove their variants without abc; no public Lean proof of those exists. The statements, `Set.HasDensity` (`AbcCond/FCDensity.lean`) and the five tests are copied from formal-conjectures (The Formal Conjectures Authors, Apache-2.0).

**Build.** Lean v4.37.0-rc1, Mathlib `31ce06ea`: `./fetch-alpoge.sh && lake exe cache get && lake build`.

**License.** Apache-2.0 for `AbcCond/`. `AbcCond/Erdos393.lean` is adapted from Daniel Veljjanoski's Apache-2.0 work; its header keeps his notice and lists the changes. `AbcCond/FCDensity.lean` and parts of `AbcCond/Erdos393Variants.lean` are copied from formal-conjectures; their headers keep its notice. The files in `Alpoge/` belong to their author (`Alpoge/SOURCE.md`).

Max Guillabert (CRX), 8 December 2026.
