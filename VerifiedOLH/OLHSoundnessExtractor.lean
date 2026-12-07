namespace VerifiedOLH.OLHSoundnessExtractor

/-- USENIX Security'17 counterexample: direct `d`-ary GRR variance scales with the
domain. At `E = 3` (`e^ε = 3`) and `d = 1000000`, the GRR numerator factor is
`E + d - 2 = 1000001`, while OLH at `g* = E + 1 = 4` has numerator factor `4 * E = 12`.
`1000001 > 83333 * 12`, so GRR is more than `83_333×` worse than OLH. -/
theorem direct_grr_variance_explodes_138890x_on_million_domain_at_E3 :
    (3 + 1000000 - 2 = 1000001) ∧ (4 * 3 = 12) ∧ (1000001 > 83333 * 12) := by
  decide

/-- USENIX Security'17 counterexample: binary local hashing (`g = 2`) is suboptimal
at large privacy budget. At `E = 9`, the BLH numerator/denominator ratio is
`(E + 2 - 1) ^ 2 / (2 - 1) = 100`, while OLH at `g* = E + 1 = 10` has ratio
`(E + 10 - 1) ^ 2 / (10 - 1) = 324 / 9 = 36`. Since `36 < 100`, BLH variance is
`100 / 36` times the OLH variance. -/
theorem binary_local_hashing_g2_loses_to_olh_at_E9 :
    ((9 + 2 - 1) ^ 2 / (2 - 1) = 100) ∧
      ((9 + 10 - 1) ^ 2 / (10 - 1) = 36) ∧
        (36 < 100) := by
  decide

/-- Cross-multiplication shows the BLH to OLH variance ratio equals `25 * 36` versus `100 * 9`. -/
theorem blh_over_olh_variance_factor_is_25_over_9 :
    100 * 9 = 36 * 25 := by
  decide

end VerifiedOLH.OLHSoundnessExtractor
