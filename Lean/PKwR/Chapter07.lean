module

public import Series

public section
namespace PKwR.Chapter07

/- 7.1 (theorem) · Ordering of macro and micro rate constants / 거시·미시 속도상수의 순서 -/
alias two_comp_interlace := Series.two_comp_interlace

/- 7.2–7.6 · Bolus and oral solutions, concentration and stationary time / 일시 투여와 경구 흡수의 해, 농도와 정상점 -/
alias bolus_solution := Series.bolus_solution
alias bateman_solution := Series.bateman_solution
alias bateman_equal := Series.bateman_equal
alias concentration_parameterization := Series.concentration_parameterization
alias peak_stationary := Series.peak_stationary

/- 7.9–7.12 · Recovering microscopic rates and volume / 미시 속도상수와 부피의 복원 -/
alias two_comp_roots := Series.two_comp_roots
alias biexponential_inverse := Series.biexponential_inverse
alias recover_rates := Series.recover_rates

/-- PKwR 7.1. Both microconstants lie strictly between the decay rates. -/
theorem micro_rate_order {k10 k12 k21 : ℝ} (h10 : 0 < k10) (h12 : 0 < k12)
    (h21 : 0 < k21) :
    let α := Series.fast k10 k12 k21
    let β := Series.slow k10 k12 k21
    β < k21 ∧ k21 < α ∧ β < k10 ∧ k10 < α := by
  obtain ⟨h₁,h₂,h₃,h₄⟩ := two_comp_interlace h10 h12 h21
  exact ⟨h₃,h₄,h₁,h₂⟩

end PKwR.Chapter07
end
