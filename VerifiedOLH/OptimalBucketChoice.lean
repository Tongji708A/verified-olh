import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace VerifiedOLH.OptimalBucketChoice

/-- Completing the square: the variance numerator excess is exactly the squared distance from `g* = E + 1`. -/
theorem completing_the_square_proves_g_eq_E_plus_one_minimizes_numerator (E g : ℝ) :
    (E + g - 1) ^ 2 - 4 * E * (g - 1) = (g - (E + 1)) ^ 2 := by
  ring

/-- The numerator `(E + g - 1) ^ 2` is at least `4 * E * (g - 1)` for every real `E` and `g`. -/
theorem olh_variance_numerator_lower_bound (E g : ℝ) :
    4 * E * (g - 1) ≤ (E + g - 1) ^ 2 := by
  have h := sq_nonneg (g - (E + 1))
  have hId : (E + g - 1) ^ 2 - 4 * E * (g - 1) = (g - (E + 1)) ^ 2 := by ring
  linarith

/-- Equality holds at the optimal bucket count `g* = E + 1`. -/
theorem exact_minimum_attained_at_g_star (E : ℝ) :
    (E + (E + 1) - 1) ^ 2 = 4 * E * ((E + 1) - 1) := by
  ring

end VerifiedOLH.OptimalBucketChoice
