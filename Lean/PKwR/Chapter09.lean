module

public import Series

public section
namespace PKwR.Chapter09

/- 9.1–9.2 · Linear and exponential interpolation, terminal area / 선형·지수 보간과 말단 면적 -/
alias linear_trapezoid := Series.linear_trapezoid
alias exponential_trapezoid := Series.exponential_trapezoid
alias auc_tail := Series.auc_tail

/- 9.3–9.5 · Extrapolated fraction bounds and normalization of an integrable curve with positive area / 외삽 백분율의 범위와 양의 면적을 갖는 곡선의 정규화 -/
alias extrapolated_fraction := Series.extrapolated_fraction
alias normalized_curve := Series.normalized_curve

/- 9.5, 9.7 · Exponential first-moment tail and mean residence time after bolus / 지수 소실의 말단 AUMC와 일시 투여 후 평균체류시간 -/
alias aumc_tail := Series.aumc_tail
alias bolus_residence := Series.bolus_residence

/- 9.6 · Integrated steady-state volume in a two-compartment model / 2구획 모형의 AUC와 AUMC로 정상상태 분포용적 계산 -/
alias two_pool_volumes := Series.two_pool_volumes

/- 9.9 · Mean absorption time is the reciprocal of the absorption rate for distinct rates / 양의 서로 다른 속도상수에서 일차 흡수의 평균흡수시간은 흡수 속도상수의 역수 -/
alias decay_time_integral := Series.decay_time_integral
alias oral_first_moment := Series.oral_first_moment
alias mean_absorption_time := Series.mean_absorption_time

/- 9.12–9.13 · Unequal times, covariance terms and unbiased Bailer variance / 불균일한 시점, 공분산과 Bailer 분산의 비편향성 -/
alias trapezoid_weights := Series.trapezoid_weights
alias weighted_covariance := Series.weighted_covariance
alias weighted_uncorrelated := Series.weighted_uncorrelated
alias bailer_unbiased := Series.bailer_unbiased
alias bailer_from_samples := Series.bailer_from_samples

example (C t : ℝ) :
    (∫ u in Set.Ioi t, C * Series.decay 1 u) = C * Series.decay 1 t := by
  simpa using auc_tail (k := 1) (by norm_num) C t

/-- PKwR 9.11. Partial collection and total AUC use the same dose. -/
theorem renal_fraction {A total D : ℝ} (hA : 0 < A) (ht : 0 < total)
    (hd : 0 < D) (urine : ℝ) :
    (urine/A)/(D/total) = (urine/D)*(total/A) := by field_simp

theorem renal_fraction_bound {A total D urine : ℝ} (hA : 0 < A)
    (ht : 0 < total) (hd : 0 < D) (hu : 0 ≤ urine) :
    0 ≤ (urine/A)/(D/total) ∧ ((urine/A)/(D/total) ≤ 1 ↔ urine*total ≤ D*A) := by
  refine ⟨by positivity, ?_⟩
  rw [div_le_one (by positivity),div_le_div_iff₀ hA ht]

end PKwR.Chapter09
end
