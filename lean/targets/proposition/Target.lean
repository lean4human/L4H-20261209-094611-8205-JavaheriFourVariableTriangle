import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Data.Real.Sqrt
import Mathlib.Logic.Equiv.Fin.Rotate

open scoped BigOperators

/-- The exponent on the right of Javaheri's inequality (1.1). -/
noncomputable def JavaheriFourVariableTriangle.exponent (a b : ℝ) : ℝ :=
  (a + b + 1) / 2

/-- Inequality (1.1) for a quadruple in the given cyclic order. -/
def JavaheriFourVariableTriangle.arrangementInequality (a b : ℝ) (x : Fin 4 → ℝ) : Prop :=
  (∑ i : Fin 4, x i) *
      (∑ i : Fin 4, Real.rpow (x i) a * Real.rpow (x (finRotate 4 i)) b) ≤
    (∑ i : Fin 4, Real.rpow (x i) (JavaheriFourVariableTriangle.exponent a b)) ^ 2

/-- The four-variable prediction in Section 8, with the weak condition of Lemma 4.3. -/
def wishpool_target_prop : Prop :=
  ∀ (a b : ℝ), 0 ≤ a → 0 ≤ b →
    ((∀ x : Fin 4 → ℝ, (∀ i : Fin 4, 0 ≤ x i) →
        JavaheriFourVariableTriangle.arrangementInequality a b x) ↔
      (Real.sqrt a ≤ Real.sqrt b + 1 ∧
        Real.sqrt b ≤ Real.sqrt a + 1 ∧ 1 ≤ Real.sqrt a + Real.sqrt b))
