import Mathlib

open scoped MatrixOrder ComplexOrder Matrix.Norms.L2Operator

/-- Operator monotonicity on positive semidefinite complex matrices of every finite size. -/
def YuOhSkewInformation.operatorMonotone (f : ℝ → ℝ) : Prop :=
  ∀ (n : ℕ) (A B : Matrix (Fin n) (Fin n) ℂ),
    A.PosSemidef → B.PosSemidef → A ≤ B → cfc f A ≤ cfc f B

/-- The class of regular normalized symmetric operator monotone functions used by Yu and Oh. -/
def YuOhSkewInformation.admissible (f : ℝ → ℝ) : Prop :=
  (∀ x, 0 ≤ x → 0 ≤ f x) ∧
    YuOhSkewInformation.operatorMonotone f ∧
    (∀ x, 0 < x → x * f (1 / x) = f x) ∧ f 1 = 1 ∧ 0 < f 0

/-- The function minimized in Appendix 2, Eq. (A.5). -/
noncomputable def YuOhSkewInformation.lambdaIntegrand (f : ℝ → ℝ) (x : ℝ) : ℝ :=
  (1 + x - f 0 * (1 - x) ^ 2 / (2 * f x)) / (2 * f x)

/-- Yu and Oh's conjectured minimum in Appendix 2. -/
def wishpool_target_prop : Prop :=
  ∀ f : ℝ → ℝ, YuOhSkewInformation.admissible f →
    IsLeast (YuOhSkewInformation.lambdaIntegrand f '' Set.Ici 0) (min 1 (1 / (4 * f 0)))
