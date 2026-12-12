module

public import Mathlib
import Derivations
import OAI.NumberTheory.ABC.Main

/-!
# Proof of the theorems of `Challenge.lean`

`OAI.NumberTheory.ABC.abc.variants.lt_constant_mul` is the abc theorem of openai/math
(https://github.com/openai/math, commit `0a7d702`), in the constant form `AbcCond.MasserOesterle`.
The files under `OAI/` are copied verbatim from `lean/` of that commit: the import closure of
`OAI.NumberTheory.ABC.Main`. `AbcCond.Erdos393.erdos_393_of_abc` (`Derivations.lean`) derives
Erdős Problem 393 from it. Since `f(n) → ∞`, the value `1` is taken only finitely often.
-/

@[expose] public section

open Filter Asymptotics
open scoped Nat

namespace Erdos393

/--
`f n` is $f(n)$, the minimal $m \geq 1$ such that $n! = a_1 \cdots a_t$ with
$a_1 < \cdots < a_t = a_1 + m$. The factors are recorded as a finite set
$s \subseteq [a, a + m]$ of natural numbers that contains $a = a_1$ and $a + m = a_t$. Since
$m \geq 1$ there are at least two factors, and they are positive because $n! \neq 0$.

Such a factorisation exists for $n \geq 2$. For $n \leq 1$ there is none, since $n! = 1$, and
`f n` is the junk value `0`.
-/
noncomputable def f (n : ℕ) : ℕ :=
  sInf {m : ℕ | 1 ≤ m ∧ ∃ a : ℕ, ∃ s ⊆ Finset.Icc a (a + m), a ∈ s ∧ a + m ∈ s ∧
    ∏ i ∈ s, i = n !}

/--
Let $f(n)$ denote the minimal $m\geq 1$ such that
$$n! = a_1\cdots a_t$$
with $a_1<\cdots <a_t=a_1+m$. What is the behaviour of $f(n)$?

We formalise the question as: does $f(n) \to \infty$? A result of Luca [Lu02] implies a positive
answer, conditional on the $abc$ conjecture (see `Erdos393.erdos_393.variants.luca`).
-/
theorem erdos_393 : Tendsto f atTop atTop :=
  AbcCond.Erdos393.erdos_393_of_abc OAI.NumberTheory.ABC.abc.variants.lt_constant_mul

/-- The negation of formal-conjectures `Erdos393.erdos_393.variants.infinitely_often_one`:
$f(n) = 1$ for only finitely many $n$. -/
theorem erdos_393.variants.not_infinitely_often_one :
    ¬ ({n : ℕ | f n = 1}.Infinite) := by
  intro hi
  obtain ⟨N,hN⟩ := eventually_atTop.1 (tendsto_atTop.1 erdos_393 2)
  exact hi ((Set.finite_Iio N).subset fun n hn => by
    change f n = 1 at hn
    exact lt_of_not_ge fun h => by
      have := hN n h
      omega)

end Erdos393
