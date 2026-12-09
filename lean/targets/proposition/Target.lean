import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Algebra.Polynomial.Derivative

open scoped BigOperators

def wishpool_target_prop : Prop :=
  ∀ (A : Type) [CommCStarAlgebra A] (n : ℕ), 2 ≤ n → ∀ (a : Fin n → A) (z : A),
    let P : Polynomial A := ∏ j, (Polynomial.X - Polynomial.C (a j))
    (Polynomial.derivative P).eval z ≠ 0 →
    ∃ w : A, (Polynomial.derivative P).eval w = 0 ∧
      ∀ k : ℕ, 2 ≤ k → k ≤ n →
        ‖((Polynomial.derivative)^[k] P).eval z‖ / (k.factorial : ℝ) *
          (‖P.eval z - P.eval w‖ ^ (k - 1) / ‖(Polynomial.derivative P).eval z‖ ^ k) ≤
          (4 : ℝ) ^ (k - 1)
