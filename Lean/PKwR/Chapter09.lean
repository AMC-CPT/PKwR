module

public import Series

public section
namespace PKwR.Chapter09

/- 9.1–9.2 · Linear and exponential interpolation, terminal area / 선형·지수 보간과 말단 면적 -/
alias linear_trapezoid := Series.linear_trapezoid
alias exponential_trapezoid := Series.exponential_trapezoid
alias auc_tail := Series.auc_tail

/- 9.5, 9.7 · Exponential first-moment tail and mean residence time after bolus / 지수 소실의 말단 AUMC와 일시 투여 후 평균체류시간 -/
alias aumc_tail := Series.aumc_tail
alias bolus_residence := Series.bolus_residence

/- 9.12–9.13 · Unequal times, covariance terms and unbiased Bailer variance / 불균일한 시점, 공분산과 Bailer 분산의 비편향성 -/
alias trapezoid_weights := Series.trapezoid_weights
alias weighted_covariance := Series.weighted_covariance
alias weighted_uncorrelated := Series.weighted_uncorrelated
alias bailer_unbiased := Series.bailer_unbiased
alias bailer_from_samples := Series.bailer_from_samples

example (C t : ℝ) :
    (∫ u in Set.Ioi t, C * Series.decay 1 u) = C * Series.decay 1 t := by
  simpa using auc_tail (k := 1) (by norm_num) C t

end PKwR.Chapter09
end
