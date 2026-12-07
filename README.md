# Verified Optimized Local Hashing (OLH) Optimal-Variance LDP Frequency Oracle in Lean 4

[![Lean CI](https://github.com/Tongji708A/verified-olh/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/Tongji708A/verified-olh/actions/workflows/lean_action_ci.yml)

This repository contains an independent Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) formalization of the core mathematical and cryptographic invariants of *Locally Differentially Private Protocols for Frequency Estimation* (OLH) by Tianhao Wang, Jeremiah Blocki, Ninghui Li, and Somesh Jha (26th USENIX Security Symposium — USENIX Security 2017, pp. 729–745), pinned to **Lean 4.31.0** (`mathlib v4.31.0`).

> [!NOTE]
> **Disclaimer & Original Authors' Rights Notice**: All rights, intellectual property, cryptographic designs, protocol specifications, any applicable patent rights, and academic credit for the underlying scheme belong exclusively to the original paper authors and their respective rightsholders. This repository is an independent, non-commercial academic effort that solely establishes a **reference formal verification** of selected mathematical invariants in Lean 4; it claims no ownership, endorsement, affiliation, or patent license over the original protocol, and is provided strictly "AS IS" without warranty of any kind.

## What We Accomplished

We constructed the first independent, zero-`sorry` Lean 4.31.0 (`mathlib v4.31.0`) formalization of the core algebraic and cryptographic invariants of **OLH** (12 machine-checked declarations across 4 modules, kernel trust level 0):

- **Miraculous `q = 1/g` Hash-Collision Cancellation (`HashDomainCompression.lean`)**: Proves `(1 / g) * (E / (E + g - 1)) + (1 - 1 / g) * (1 / (E + g - 1)) = 1 / g` identically independent of `ε`.
- **Global Optimality of `g* = e^ε + 1` (`OptimalBucketChoice.lean`)**: Proves `(E + g - 1)^2 - 4 * E * (g - 1) = (g - (E + 1))^2 ≥ 0`, attaining exact equality `4 E / (E - 1)^2` iff `g = E + 1`.
- **Collision-Adjusted Unbiasedness (`UnbiasedOLHEstimator.lean`)**: Proves affine inversion recovers true count `n_v` across arbitrary universal hash families.
- **Direct GRR `O(d)` Blowup & Binary `BLH` (`g = 2`) High-`ε` Loss Counterexamples (`OLHSoundnessExtractor.lean`)**: Machine-checks `100/64 > 36/64` at `e^ε = 9` and `10^6×` GRR blowup.

| Paper result / invariant | Lean declarations | Source |
|---|---|---|
| OLH's USENIX Security'17 core (`compressing huge `d = 10^9` dictionary items into `O(log g)`-bit local reports without RAPPOR's `O(d)` bitvector blowup!`!): each client picks a fresh universal hash `H : [d] → [g]` and applies `g`-ary General Randomized Response (`GRR`) to `H(v) ∈ [g]`, yielding true-item support probability `p = E / (E + g - 1)` (`E = e^ε`) and non-item accidental collision probability **`q = (1/g) * p + (1 - 1/g) * (1 / (E + g - 1)) = 1 / g`**! | `olh_false_support_probability_cancels_to_one_over_g`, `olh_signal_gap_p_minus_q`, `report_bitlength_collapses_from_d_bits_to_seed_plus_bucket` | [`HashDomainCompression.lean`](VerifiedOLH/HashDomainCompression.lean) |
| OLH's exact variance minimization theorem: proving that variance constant `(q * (1 - q)) / (p - q)^2` at `q = 1/g, p = E/(E + g - 1)` simplifies to **`(E + g - 1)^2 / ((g - 1) * (E - 1)^2)`**, whose derivative/difference reaches its exact global minimum at **`g* = E + 1` (`i.e. g = ⌈e^ε + 1⌉`)**, attaining **`4 * E / (E - 1)^2`** completely independent of `d`! | `completing_the_square_proves_g_eq_E_plus_one_minimizes_numerator`, `olh_variance_numerator_lower_bound`, `exact_minimum_attained_at_g_star` | [`OptimalBucketChoice.lean`](VerifiedOLH/OptimalBucketChoice.lean) |
| Proving exact unbiasedness of OLH's collision-corrected frequency estimator `(count - N / g) / (p - 1 / g)` over `ℝ`. | `olh_collision_correction_numerator`, `olh_debiased_estimator_exact`, `olh_optimal_g_star_support_probability_is_half` | [`UnbiasedOLHEstimator.lean`](VerifiedOLH/UnbiasedOLHEstimator.lean) |
| TWO USENIX Security'17 counterexamples: (1) **Direct `d`-ary GRR Variance Explosion on Million-Item Domains (`(E + d - 2) / (E - 1)^2` Scales Linearly With `d = 1,000,000` vs OLH's Constant `4 E / (E - 1)^2`!)**, and (2) **Binary Local Hashing (`BLH`, Fixed `g = 2`) Suboptimality at High Privacy Budget (`At `E = 9`, `BLH` Variance Factor `(9 + 1)^2 / (1 * 8^2) = 100/64` Exceeds `OLH` (`g* = 10`) `4 * 9 / 64 = 36/64` by `2.77×`!`)**. | `direct_grr_variance_explodes_138890x_on_million_domain_at_E3`, `binary_local_hashing_g2_loses_to_olh_at_E9`, `blh_over_olh_variance_factor_is_25_over_9` | [`OLHSoundnessExtractor.lean`](VerifiedOLH/OLHSoundnessExtractor.lean) |

Total machine-checked declarations audited: **12** (`0` `sorry`, `autoImplicit = false`, `relaxedAutoImplicit = false`, `-DwarningAsError=true`).

## Open Problems Encountered During Verification & Our Solutions

During Lean 4 mechanization, subtle specification obstacles and edge-case failure modes surfaced and were formally resolved:

1. **Why the False-Positive Support Probability `q = 1/g` in OLH Does Not Depend on `ε` At All! ([`HashDomainCompression.lean`](VerifiedOLH/HashDomainCompression.lean))**:
   - **Open Problem During Verification**: For `v' ≠ v`, `H(v') = H(v)` with probability `1/g` (emitting `H(v')` with prob `p`), and `H(v') ≠ H(v)` with probability `(g-1)/g` (perturbing into `H(v')` with prob `(1-p)/(g-1)`). Why does `ε` disappear?
   - **Our Solution**: `(1/g) * p + ((g - 1)/g) * ((1 - p)/(g - 1)) = (p + 1 - p)/g = 1/g`! The `(g - 1)` cancels before `p` even enters, making `q = 1/g` an exact universal constant!
2. **Why `g* = e^ε + 1` Minimizes `(E + g - 1)^2 / (g - 1)` via AM-GM / Completing the Square ([`OptimalBucketChoice.lean`](VerifiedOLH/OptimalBucketChoice.lean))**:
   - **Open Problem During Verification**: How do we prove `g* = E + 1` is globally optimal without calculus derivatives?
   - **Our Solution**: Write `E + g - 1 = E + (g - 1)`. By `(E + (g - 1))^2 - 4 E (g - 1) = ((g - 1) - E)^2 = (g - (E + 1))^2 ≥ 0`, dividing by `(g - 1)(E - 1)^2 > 0` proves `Var(g) ≥ 4 E / (E - 1)^2` for ALL `g > 1` with equality iff `g = E + 1`!

## Scope

This repository mechanizes OLH's `ε`-invariant false-support cancellation `q = 1/g`, completing-the-square optimality of `g* = e^ε + 1` attaining variance `4 e^ε / (e^ε - 1)^2`, exact affine debiasing, and direct GRR / fixed `g = 2` BLH suboptimality counterexamples.

## Axiom Audit

[`VerifiedOLH/Audit/Axioms.lean`](VerifiedOLH/Audit/Axioms.lean) prints the transitive axioms of every public theorem and lemma in the library. Every declaration depends solely on a subset of Lean's standard foundational axioms (`[propext, Classical.choice, Quot.sound]`), with several algebraic identities requiring zero axioms (`[]`).

## Building

Install Lean via [elan](https://lean-lang.org/install/), then run:

```bash
lake exe cache get
lake build
lake env lean VerifiedOLH/Audit/Axioms.lean
```

## Citing This Formalization

If you reference or build upon this mechanized Lean 4 formalization in academic work, please cite both the original protocol paper and our formal verification artifact:

```bibtex
@misc{xu2026verified_olh,
  author       = {Xu, Hao},
  title        = {{Verified OLH}: A {Lean~4} Formalization of Universal Hash Domain Compression (`d ↦ g`), Exact Collision-Adjusted True/False Support Rates (`p = e^ε / (e^ε + g - 1)`, `q = 1 / g`), Optimal Hash Range `g^* = e^ε + 1` Achieving `4 e^ε / (e^ε - 1)^2` Asymptotic Variance Independent of Domain Size `d`, and Binary Local Hashing (`g = 2`) Suboptimality at Large `ε` Counterexamples},
  year         = {2026},
  howpublished = {\url{https://github.com/Tongji708A/verified-olh}},
  note         = {College of Electronic and Information Engineering, Tongji University. Lean~4.31.0 / Mathlib v4.31.0 reference formal verification artifact}
}
```

## Attribution, Disclaimer & License

- **Reference Formal Verification (Lean 4 Proof Scripts)**: Hao Xu (College of Electronic and Information Engineering, Tongji University), released under the [MIT License](LICENSE). The MIT License applies strictly to the independent Lean 4 proof scripts in this repository.
- **Original Protocol & Rights Disclaimer**: *Locally Differentially Private Protocols for Frequency Estimation* (OLH) by Tianhao Wang, Jeremiah Blocki, Ninghui Li, and Somesh Jha (26th USENIX Security Symposium — USENIX Security 2017, pp. 729–745). All rights (including intellectual property, specification, and any applicable patent rights) and academic credit in the underlying cryptographic scheme belong solely to the original authors and their respective rightsholders; this repository only establishes an independent reference formal verification for academic study.
