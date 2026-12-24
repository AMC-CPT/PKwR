module

public import Series

public section
namespace PKwR.Chapter02

/- 2.1–2.3 · First-order elimination and the half-life / 일차 소실과 반감기 -/
alias decay_deriv := Series.decay_deriv
alias bolus_solution := Series.bolus_solution
alias bolus_unique := Series.bolus_unique
alias half_life := Series.half_life

/- 2.1, 2.3 · Time to any positive fraction and the integrating factor / 임의의 양의 잔존분율에 도달하는 시간과 적분인자 -/
alias time_to_fraction := Series.time_to_fraction
alias log_bolus := Series.log_bolus
alias integrating_factor := Series.integrating_factor

/- 2.5 · Exact area of an exponential interpolant / 지수 보간의 정확한 면적 -/
alias exponential_trapezoid := Series.exponential_trapezoid

example {k : ℝ} (hk : 0 < k) :
    Series.decay k (Real.log 2 / k) = 1/2 :=
  (half_life hk _).mpr rfl

end PKwR.Chapter02
end
