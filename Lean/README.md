# Pharmacokinetics with R · Lean 4

[![Lean](https://github.com/AMC-CPT/PKwR/actions/workflows/lean.yml/badge.svg)](https://github.com/AMC-CPT/PKwR/actions/workflows/lean.yml) · [한국어](README.ko.md)

The three numbered theorems on two-compartment rates and the general mammillary model are covered. For Eq. 7.6 the proof checks a stationary point and its value. It leaves global optimality open.

Open a chapter to see the Lean file for this book. Follow a theorem name to the first line of its proof in the [shared library](https://github.com/AMC-CPT/Lean/tree/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d). The 7 chapters refer to 38 distinct library theorems, counting each theorem once across chapters.

## Check the proofs

Install Elan, Git and Python 3.9 or later. If you already have this repository, start on the third line from its `Lean` directory.

```sh
git clone https://github.com/AMC-CPT/PKwR.git
cd PKwR/Lean
lake exe cache get
lake build
lake env python verify.py
```

Use `lake env python3 verify.py` if your Python command is `python3`. Open this directory in VS Code with the Lean 4 extension to inspect the proof steps.

`alias` gives a shared theorem a chapter-specific name. `lake build` compiles the examples as well. For each named theorem and alias, `verify.py` checks that any axioms used belong to the set `propext`, `Classical.choice` and `Quot.sound`.

## Proofs by chapter

| Chapter | Location | Topic | Shared proofs |
|---|---|---|---|
| [2](PKwR/Chapter02.lean) | 2.1–2.3 | First-order elimination and the half-life | [`decay_deriv`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L14), [`bolus_solution`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L19), [`bolus_unique`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L24), [`half_life`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L31) |
| [2](PKwR/Chapter02.lean) | 2.5 | Exact area of an exponential interpolant | [`exponential_trapezoid`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L51) |
| [5](PKwR/Chapter05.lean) | 5.1–5.2 | Clearance and rounding of log 2 | [`clearance_half_life`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L42), [`half_life_rounding`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L38) |
| [5](PKwR/Chapter05.lean) | 5.6, 5.8 | Steady state below saturation and the power model | [`steady_state_mm`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L130), [`power_model`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L135) |
| [6](PKwR/Chapter06.lean) | 6.8 | Bounds for the well-stirred model | [`well_stirred`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L142) |
| [7](PKwR/Chapter07.lean) | 7.1 (theorem) | Ordering of macro and micro rate constants | [`two_comp_interlace`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L119) |
| [7](PKwR/Chapter07.lean) | 7.2–7.6 | Bolus and oral solutions, concentration and stationary time | [`bolus_solution`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L19), [`bateman_solution`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L75), [`bateman_equal`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L84), [`concentration_parameterization`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L92), [`peak_stationary`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L105) |
| [7](PKwR/Chapter07.lean) | 7.9–7.12 | Recovering microscopic rates and volume | [`two_comp_roots`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L96), [`biexponential_inverse`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L146), [`recover_rates`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Connections.lean#L84) |
| [8](PKwR/Chapter08.lean) | 8.1 (theorem), 8.13 | Positive decay rates, equal roots and Laplace poles | [`two_comp_discriminant`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L83), [`two_comp_roots`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L96), [`laplace_factor`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L114) |
| [8](PKwR/Chapter08.lean) | 8.2 (theorem) | Real negative roots for finitely many peripheral compartments | [`flux_negative`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Mammillary.lean#L23), [`mammillary_roots`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Mammillary.lean#L59) |
| [8](PKwR/Chapter08.lean) | 8.8 | Equal rates with initial amount and infusion | [`infusion_equal`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L96) |
| [9](PKwR/Chapter09.lean) | 9.1–9.2 | Linear and exponential interpolation, terminal area | [`linear_trapezoid`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Connections.lean#L14), [`exponential_trapezoid`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L51), [`auc_tail`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L45) |
| [9](PKwR/Chapter09.lean) | 9.12–9.13 | Unequal times, covariance terms and unbiased Bailer variance | [`trapezoid_weights`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Sampling.lean#L135), [`weighted_covariance`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Sampling.lean#L14), [`weighted_uncorrelated`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Sampling.lean#L32), [`bailer_unbiased`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Sampling.lean#L147), [`bailer_from_samples`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Connections.lean#L25) |
| [16](PKwR/Chapter16.lean) | 16.4–16.7 | Half effect, concentration slope and logit slope | [`emax_half`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L131), [`baseline_half`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L134), [`hill_half`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L101), [`hill_midpoint_slope`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L111), [`hill_logit`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L121) |
| [16](PKwR/Chapter16.lean) | 16.11–16.12, 16.15–16.16 | Operational parameters and effect duration | [`operational_emax`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L130), [`effect_duration`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L136), [`half_effect_time`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L141) |
