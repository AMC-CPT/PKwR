module

public import Series

public section
namespace PKwR.Chapter08

/- 8.1 (theorem), 8.13 · Positive decay rates, equal roots and Laplace poles / 양의 소실률, 중근과 라플라스 극점 -/
alias two_comp_discriminant := Series.two_comp_discriminant
alias two_comp_roots := Series.two_comp_roots
alias laplace_factor := Series.laplace_factor

/- 8.2 (theorem) · Real negative roots for finitely many peripheral compartments / 임의 유한 말초 구획에서 근의 실수성과 음성 -/
alias flux_negative := Series.flux_negative
alias mammillary_roots := Series.mammillary_roots

/- 8.5–8.7 · Constant infusion with an initial dose and first-order absorption / 초기량과 일차 흡수가 있는 정속 주입 -/
alias infusion_solution := Series.infusion_solution
alias infusion_absorption := Series.infusion_absorption

/- 8.8 · Equal rates with initial amount and infusion / 초기량과 지속 입력이 있는 동일 속도 모형 -/
alias infusion_equal := Series.infusion_equal

/- 8.11–8.12, 8.19–8.21 · Two-compartment inverse and three-compartment determinant and adjugate / 두 구획 역행렬과 세 구획 특성다항식 및 수반행렬 -/
alias two_pool_resolvent := Series.two_pool_resolvent
alias three_pool_polynomial := Series.three_pool_polynomial
alias three_pool_adjugate := Series.three_pool_adjugate

/- 8.16–8.18 · Two compartments with simultaneous bolus, infusion and absorption, including mass balance / 일시 투여·정속 주입·흡수를 결합한 2구획 해와 질량수지 -/
alias forced_modes := Series.forced_modes
alias mixed_two_pool := Series.mixed_two_pool
alias mixed_pool_balance := Series.mixed_pool_balance

/-- PKwR 8.1. A repeated rate requires zero outward transfer. -/
theorem repeated_rate {k10 k12 k21 : ℝ} (h10 : 0 < k10) (h12 : 0 ≤ k12)
    (h21 : 0 < k21) :
    Series.slow k10 k12 k21 = Series.fast k10 k12 k21 ↔ k12 = 0 ∧ k10 = k21 :=
  (two_comp_roots h10 h12 h21).2.2.2.2

/-- PKwR 8.2 with two peripheral compartments, including equal return rates. -/
theorem three_compartment_poles {k10 : ℝ} {outward inward : Fin 2 → ℝ} {s : ℂ}
    (h10 : 0 < k10) (ho : ∀ i, 0 < outward i) (hi : ∀ i, 0 < inward i)
    (h : (Series.mammillary k10 outward inward s).det = 0) :
    s.im = 0 ∧ s.re < 0 :=
  mammillary_roots h10 ho hi h

end PKwR.Chapter08
end
