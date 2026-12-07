import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

namespace VerifiedOLH.HashDomainCompression

/-- OLH false-support mass: a true report lands in the hashed bucket with probability `p`,
and every other bucket with probability `pOther`. Weighted by the `1 / g` chance that a
false item hashes into the observed bucket, the mixture collapses to `q = 1 / g`. -/
theorem olh_false_support_probability_cancels_to_one_over_g
    (E g : ℝ) (hg : g ≠ 0) (hDen : E + g - 1 ≠ 0) :
    let p := E / (E + g - 1)
    let pOther := 1 / (E + g - 1)
    (1 / g) * p + (1 - 1 / g) * pOther = 1 / g := by
  dsimp
  field_simp [hg, hDen]
  ring

/-- Gap between the true-bucket probability and the invariant false-support level `1 / g`. -/
theorem olh_signal_gap_p_minus_q
    (E g : ℝ) (hg : g ≠ 0) (hDen : E + g - 1 ≠ 0) :
    E / (E + g - 1) - 1 / g = ((g - 1) * (E - 1)) / (g * (E + g - 1)) := by
  field_simp [hg, hDen]
  ring

/-- RAPPOR OUE uploads one bit per domain element (`d = 1_000_000`).
OLH uploads a 64-bit hash seed plus an 8-bit bucket index (72 bits),
which is `13_888` times smaller. -/
theorem report_bitlength_collapses_from_d_bits_to_seed_plus_bucket :
    (1000000 : Nat) / 72 = 13888 := by
  decide

end VerifiedOLH.HashDomainCompression
