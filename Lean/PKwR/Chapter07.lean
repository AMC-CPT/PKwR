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

/- 7.6 · Unique global peak with distinct or equal rates / 서로 다른 속도와 같은 속도에서 유일한 전역 최대점 -/
alias peak_of_slope := Series.peak_of_slope
alias bateman_global_peak := Series.bateman_global_peak
alias equal_rate_peak := Series.equal_rate_peak

/- 7.7–7.10 · Both compartment equations, initial amounts and total mass balance / 두 구획 연립방정식의 해, 초기량과 질량 수지 -/
alias two_pool_solution := Series.two_pool_solution
alias central_concentration := Series.central_concentration
alias pool_balance := Series.pool_balance

/- 7.9–7.12 · Recovering microscopic rates and volume / 미시 속도상수와 부피의 복원 -/
alias two_comp_roots := Series.two_comp_roots
alias biexponential_inverse := Series.biexponential_inverse
alias recover_rates := Series.recover_rates

/- 7.13–7.14, 9.6 · From two-compartment integrals to clearance, terminal and steady-state volumes / 2구획 모형의 적분에서 청소율, 말단 분포용적, 정상상태 분포용적 유도 -/
alias central_moments := Series.central_moments
alias two_pool_volumes := Series.two_pool_volumes

/- 7.15 · First-order oral absorption into two compartments with distinct rates / 서로 다른 속도상수에서 경구 흡수와 2구획 모형의 연립방정식 및 초기조건 -/
alias oral_two_pool := Series.oral_two_pool

/- 7.17–7.19 · Metabolite amount, concentration and integrated exposure ratio / 대사체의 양과 농도, 적분으로 구한 AUC 비 -/
alias metabolite_solution := Series.metabolite_solution
alias total_oral_area := Series.total_oral_area
alias metabolite_area_ratio := Series.metabolite_area_ratio

/-- PKwR 7.1. Both microconstants lie strictly between the decay rates. -/
theorem micro_rate_order {k10 k12 k21 : ℝ} (h10 : 0 < k10) (h12 : 0 < k12)
    (h21 : 0 < k21) :
    let α := Series.fast k10 k12 k21
    let β := Series.slow k10 k12 k21
    β < k21 ∧ k21 < α ∧ β < k10 ∧ k10 < α := by
  obtain ⟨h₁,h₂,h₃,h₄⟩ := two_comp_interlace h10 h12 h21
  exact ⟨h₃,h₄,h₁,h₂⟩

/-- Eq. 7.6 with bioavailability, dose and volume in the concentration formula. -/
theorem unique_concentration_peak {ka ke F D V : ℝ} (ha : 0 < ka) (he : 0 < ke)
    (hne : ka ≠ ke) (hf : 0 < F) (hd : 0 < D) (hv : 0 < V) :
    let tmax := Real.log (ka/ke)/(ka-ke)
    let C := fun t => Series.oral (F*D) ka ke t / V
    0 < tmax ∧ C tmax = F*D/V * Series.decay ke tmax ∧
      ∀ t : ℝ, t ≠ tmax → C t < C tmax := by
  obtain ⟨ht,hm,hu⟩ := bateman_global_peak ha he hne (mul_pos hf hd)
  exact ⟨ht, by dsimp only; rw [hm]; ring,
    fun t h => div_lt_div_of_pos_right (hu t h) hv⟩

/-- A two-pool example with a = 3/2, b = 1/2, c = 2 and central volume 10. -/
theorem two_pool_example {D : ℝ} (hd : 0 < D) :
    let area := ∫ x in Set.Ioi (0:ℝ), Series.central D 3 1 2 x / 10
    let moment := ∫ x in Set.Ioi (0:ℝ), x*(Series.central D 3 1 2 x / 10)
    D/area = 15 ∧ D*moment/area^2 = 25/2 := by
  have h := Series.two_pool_volumes (α := 3) (β := 1) (a := 3/2) (b := 1/2)
    (c := 2) (V := 10) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num) hd (by norm_num)
  norm_num at h ⊢
  exact h

end PKwR.Chapter07
end
