import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (Q : Type) [TopologicalSpace Q] [T2Space Q] [LocallyCompactSpace Q]
    [MeasurableSpace Q] [BorelSpace Q] (mul : Q → Q → Q),
    Continuous (fun p : Q × Q => mul p.1 p.2) →
    (∃ leftDivide : Q → Q → Q,
      Continuous (fun p : Q × Q => leftDivide p.1 p.2) ∧
        (∀ a b, mul a (leftDivide a b) = b) ∧
        (∀ a b, leftDivide a (mul a b) = b)) →
    (∃ rightDivide : Q → Q → Q,
      Continuous (fun p : Q × Q => rightDivide p.1 p.2) ∧
        (∀ a b, mul (rightDivide a b) a = b) ∧
        (∀ a b, rightDivide a (mul b a) = b)) →
    (∀ x y z, mul (mul (mul x y) z) y = mul x (mul y (mul z y))) →
    ∀ (μ : MeasureTheory.Measure Q), μ.Regular →
      ∀ (j : Q → ℝ), (∀ a, 0 < j a) →
        (∀ a, MeasureTheory.Measure.map (mul a) μ = ENNReal.ofReal (j a) • μ) →
        ∀ a, j a = 1
