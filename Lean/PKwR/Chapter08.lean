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

open Matrix Series

/- Refinement of PKwR 8.2 for strictly positive transfer rates.
   Central elimination is a. Each pair (b,c), (d,e), (f,g) consists
   of an outward and a return rate. The determinant variable is s. -/
noncomputable section

def detThree (a b c d e s : ℝ) := (poolThree s a b c d e).det

theorem det_three_factored (a b c d e s : ℝ) :
    detThree a b c d e s =
      (s+a+b+d)*(s+c)*(s+e)-b*c*(s+e)-d*e*(s+c) := by
  rw [detThree,three_pool_polynomial]
  ring

theorem det_three_derivative (a b c d e s : ℝ) :
    deriv (detThree a b c d e) s =
      (s+c)*(s+e)+(s+a+b+d)*((s+c)+(s+e))-b*c-d*e := by
  rw [show detThree a b c d e = fun t => (t+a+b+d)*(t+c)*(t+e)-b*c*(t+e)-d*e*(t+c) from
    funext (det_three_factored a b c d e)]
  have h := hasDerivAt_id' s
  have h₁ := ((h.add_const a).add_const b).add_const d
  have h₂ := h.add_const c
  have h₃ := h.add_const e
  convert ((((h₁.mul h₂).mul h₃).sub (h₃.const_mul (b*c))).sub (h₂.const_mul (d*e))).deriv using 1
  simp only [Pi.mul_apply]
  ring

/-- A polynomial identity valid even at s = -c and s = -e. -/
theorem three_secular_identity (a b c d e s : ℝ) :
    deriv (detThree a b c d e) s * ((s+c)*(s+e)) -
      detThree a b c d e s * ((s+c)+(s+e)) =
      ((s+c)*(s+e))^2+b*c*(s+e)^2+d*e*(s+c)^2 := by
  rw [det_three_derivative,det_three_factored]
  ring

/-- All real roots are simple, even if the two return rates agree. -/
theorem three_simple {a b c d e s : ℝ} (hb : 0 < b) (hc : 0 < c)
    (hd : 0 < d) (he : 0 < e) (h : detThree a b c d e s = 0) :
    deriv (detThree a b c d e) s ≠ 0 := by
  intro h'
  have k := three_secular_identity a b c d e s
  rw [h,h',zero_mul,zero_mul,sub_zero,eq_comm,
    add_eq_zero_iff_of_nonneg (by positivity) (by positivity),
    add_eq_zero_iff_of_nonneg (by positivity) (by positivity)] at k
  have u := sq_eq_zero_iff.mp ((mul_eq_zero.mp k.1.2).resolve_left (by positivity))
  have v := sq_eq_zero_iff.mp ((mul_eq_zero.mp k.2).resolve_left (by positivity))
  rw [det_three_derivative,u,v] at h'
  nlinarith [mul_pos hb hc,mul_pos hd he]

def poolFour (s a b c d e f g : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![s+a+b+d+f,-c,-e,-g; -b,s+c,0,0; -d,0,s+e,0; -f,0,0,s+g]

def detFour (a b c d e f g s : ℝ) := (poolFour s a b c d e f g).det

theorem det_four_factored (a b c d e f g s : ℝ) :
    detFour a b c d e f g s = (s+a+b+d+f)*(s+c)*(s+e)*(s+g)
      - b*c*(s+e)*(s+g) - d*e*(s+c)*(s+g) - f*g*(s+c)*(s+e) := by
  rw [detFour,det_succ_row_zero]
  simp [poolFour,Fin.sum_univ_succ,det_fin_three,Fin.succAbove]
  ring

theorem det_four_derivative (a b c d e f g s : ℝ) :
    deriv (detFour a b c d e f g) s =
      (s+c)*(s+e)*(s+g) + (s+a+b+d+f)*((s+c)*(s+e)+(s+c)*(s+g)+(s+e)*(s+g))
      - b*c*((s+e)+(s+g)) - d*e*((s+c)+(s+g)) - f*g*((s+c)+(s+e)) := by
  rw [show detFour a b c d e f g = fun t => (t+a+b+d+f)*(t+c)*(t+e)*(t+g) -
    b*c*(t+e)*(t+g) - d*e*(t+c)*(t+g) - f*g*(t+c)*(t+e) from
    funext (det_four_factored a b c d e f g)]
  have h := hasDerivAt_id' s
  have h₁ := (((h.add_const a).add_const b).add_const d).add_const f
  have u := h.add_const c
  have v := h.add_const e
  have w := h.add_const g
  convert ((((((h₁.mul u).mul v).mul w).sub ((v.const_mul (b*c)).mul w)).sub
    ((u.const_mul (d*e)).mul w)).sub ((u.const_mul (f*g)).mul v)).deriv using 1
  simp only [Pi.mul_apply]
  ring

set_option maxHeartbeats 800000 in
theorem four_secular_identity (a b c d e f g s : ℝ) :
    deriv (detFour a b c d e f g) s * ((s+c)*(s+e)*(s+g)) -
      detFour a b c d e f g s * ((s+c)*(s+e)+(s+c)*(s+g)+(s+e)*(s+g)) =
      ((s+c)*(s+e)*(s+g))^2+b*c*((s+e)*(s+g))^2+
      d*e*((s+c)*(s+g))^2+f*g*((s+c)*(s+e))^2 := by
  rw [det_four_derivative,det_four_factored]
  ring

/-- A multiple real root occurs precisely when all three return rates
    agree. No positive elimination assumption is needed for simplicity. -/
theorem four_multiple_iff {a b c d e f g s : ℝ}
    (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) (he : 0 < e) (hf : 0 < f) (hg : 0 < g) :
    detFour a b c d e f g s = 0 ∧ deriv (detFour a b c d e f g) s = 0 ↔
    s = -c ∧ c = e ∧ c = g := by
  constructor
  · rintro ⟨h,h'⟩
    have k := four_secular_identity a b c d e f g s
    rw [h,h',zero_mul,zero_mul,sub_zero,eq_comm,
      add_eq_zero_iff_of_nonneg (by positivity) (by positivity),
      add_eq_zero_iff_of_nonneg (by positivity) (by positivity),
      add_eq_zero_iff_of_nonneg (by positivity) (by positivity)] at k
    have vw := sq_eq_zero_iff.mp ((mul_eq_zero.mp k.1.1.2).resolve_left (by positivity))
    have uw := sq_eq_zero_iff.mp ((mul_eq_zero.mp k.1.2).resolve_left (by positivity))
    have uv := sq_eq_zero_iff.mp ((mul_eq_zero.mp k.2).resolve_left (by positivity))
    rw [det_four_derivative,uv,uw,vw] at h'
    have h₁ : s+c = 0 := by
      by_contra hx
      rw [(mul_eq_zero.mp uv).resolve_left hx,(mul_eq_zero.mp uw).resolve_left hx] at h'
      have heq : (d*e+f*g)*(s+c) = 0 := by linarith
      exact (mul_ne_zero (by positivity) hx) heq
    have h₂ : s+e = 0 := by
      by_contra hx
      rw [h₁,(mul_eq_zero.mp vw).resolve_left hx] at h'
      have heq : (b*c+f*g)*(s+e) = 0 := by linarith
      exact (mul_ne_zero (by positivity) hx) heq
    rw [h₁,h₂] at h'
    have h₃ : s+g = 0 := by
      have heq : (b*c+d*e)*(s+g) = 0 := by linarith
      exact (mul_eq_zero.mp heq).resolve_left (by positivity)
    exact ⟨by linarith,by linarith,by linarith⟩
  · rintro ⟨rfl,rfl,rfl⟩
    simp [det_four_factored,det_four_derivative]

def reducedDet (a B c s : ℝ) := (s+a+B)*(s+c)-B*c

/-- For three equal returns the remaining quadratic does not vanish
    at -c. Thus the multiplicity is exactly two. -/
theorem four_double {b c d f : ℝ} (hb : 0 < b) (hc : 0 < c)
    (hd : 0 < d) (hf : 0 < f) (a : ℝ) :
    (∀ s, detFour a b c d c f c s = (s+c)^2*reducedDet a (b+d+f) c s) ∧
      reducedDet a (b+d+f) c (-c) ≠ 0 := by
  constructor
  · intro s; rw [det_four_factored,reducedDet]; ring
  · simp only [reducedDet,neg_add_cancel,mul_zero,zero_sub]
    exact neg_ne_zero.mpr (by positivity)

/-- A common return rate creates an unobservable mode. The central
    cofactor and determinant share a factor even with three compartments. -/
theorem three_central_reduction {s c : ℝ} (h : s+c ≠ 0) (a b d : ℝ)
    (_hD : reducedDet a (b+d) c s ≠ 0) :
    (poolThree s a b c d c).adjugate 0 0 / detThree a b c d c s =
      (s+c)/reducedDet a (b+d) c s := by
  have e : detThree a b c d c s = (s+c)*reducedDet a (b+d) c s := by
    rw [det_three_factored,reducedDet]; ring
  rw [e,three_pool_adjugate]
  change (s+c)*(s+c)/_ = _
  exact mul_div_mul_left _ _ h

theorem central_cofactor_four (s a b c d e f g : ℝ) :
    (poolFour s a b c d e f g).adjugate 0 0 = (s+c)*(s+e)*(s+g) := by
  rw [adjugate_fin_succ_eq_det_submatrix]
  simp [poolFour,det_fin_three]

theorem four_central_reduction {s b c d f : ℝ} (h : s+c ≠ 0)
    (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) (hf : 0 < f) (a : ℝ)
    (_hD : reducedDet a (b+d+f) c s ≠ 0) :
    (poolFour s a b c d c f c).adjugate 0 0 / detFour a b c d c f c s = (s+c)/reducedDet a (b+d+f) c s := by
  rw [central_cofactor_four,(four_double hb hc hd hf a).1 s,← sq]
  exact mul_div_mul_left _ _ (pow_ne_zero _ h)

/-- At a shared return rate, central input and output cannot
    distinguish a redistribution of the outward transfer rates. -/
theorem indistinguishable_splits {b d b' d' : ℝ} (hs : b+d = b'+d') (a c s : ℝ)
    (_h : detThree a b c d c s ≠ 0) :
    (poolThree s a b c d c).adjugate 0 0 / detThree a b c d c s =
    (poolThree s a b' c d' c).adjugate 0 0 / detThree a b' c d' c s := by
  have hd : detThree a b c d c s = detThree a b' c d' c s := by
    rw [det_three_factored,det_three_factored]
    linear_combination (s*(s+c)) * hs
  rw [hd,three_pool_adjugate,three_pool_adjugate]
  rfl

/-- Time-domain version. Two peripheral pools sharing return rate c
    can be summed exactly, for any input F to the central pool. -/
theorem equal_return_lumping {X Y Z : ℝ → ℝ} {a b c d t F : ℝ}
    (hx : HasDerivAt X (F+c*Y t+c*Z t-(a+b+d)*X t) t)
    (hy : HasDerivAt Y (b*X t-c*Y t) t)
    (hz : HasDerivAt Z (d*X t-c*Z t) t) :
    HasDerivAt X (F+c*(Y t+Z t)-(a+(b+d))*X t) t ∧
      HasDerivAt (fun u => Y u+Z u) ((b+d)*X t-c*(Y t+Z t)) t := by
  constructor
  · convert hx using 1; ring
  · convert hy.add hz using 1; ring

end

end PKwR.Chapter08
end
