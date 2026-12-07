import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

namespace VerifiedOLH.UnbiasedOLHEstimator

/-- Clearing the common denominator shows the collision-corrected numerator
factors as `nv` times the probability gap. -/
theorem olh_collision_correction_numerator (N nv p g : ℝ) (hg : g ≠ 0) :
    nv * p + (N - nv) * (1 / g) - N / g = nv * (p - 1 / g) := by
  field_simp [hg]
  ring

/-- The collision-corrected OLH estimator recovers the true count exactly:
`(c - N / g) / (p - 1 / g) = nv`, where `c` is the expected support count. -/
theorem olh_debiased_estimator_exact (N nv p g : ℝ) (hg : g ≠ 0) (hGap : p - 1 / g ≠ 0) :
    let c := nv * p + (N - nv) * (1 / g)
    (c - N / g) / (p - 1 / g) = nv := by
  dsimp
  have hId : nv * p + (N - nv) * (1 / g) - N / g = nv * (p - 1 / g) := by
    field_simp [hg]
    ring
  rw [hId, mul_div_cancel_right₀ _ hGap]

/-- At the optimal bucket count `g* = E + 1`, the true item lands in the reported
support with constant probability `1 / 2` for every privacy parameter. -/
theorem olh_optimal_g_star_support_probability_is_half (E : ℝ) (hE : E ≠ 0) :
    (E : ℝ) / (E + (E + 1) - 1) = 1 / 2 := by
  have hden : E + (E + 1) - 1 = 2 * E := by ring
  rw [hden]
  field_simp [hE]

end VerifiedOLH.UnbiasedOLHEstimator
