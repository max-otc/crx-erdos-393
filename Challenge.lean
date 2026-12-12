module

public import Mathlib

/-!
# Erdős Problem 393

The definition `Erdos393.f` and the statement `Erdos393.erdos_393` are copied verbatim from
formal-conjectures (https://github.com/google-deepmind/formal-conjectures, commit `599cfdf`,
Apache-2.0), file `FormalConjectures/ErdosProblems/393.lean`, with the same names.
`Erdos393.erdos_393.variants.not_infinitely_often_one` is the negation of formal-conjectures
`Erdos393.erdos_393.variants.infinitely_often_one`, `{n : ℕ | f n = 1}.Infinite`.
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
  sorry

/--
Erdős and Graham [ErGr80, p. 76] write that they do not even know whether $f(n) = 1$ for infinitely
many $n$, that is, whether a factorial is the product of two consecutive integers infinitely
often. This is the negation of formal-conjectures `Erdos393.erdos_393.variants.infinitely_often_one`:
$f(n) = 1$ for only finitely many $n$.
-/
theorem erdos_393.variants.not_infinitely_often_one :
    ¬ ({n : ℕ | f n = 1}.Infinite) :=
  sorry

end Erdos393
