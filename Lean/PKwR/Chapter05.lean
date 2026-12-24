module

public import Series

public section
namespace PKwR.Chapter05

/- 5.1–5.2 · Clearance and rounding of log 2 / 청소율과 log 2의 근삿값 -/
alias clearance_half_life := Series.clearance_half_life
alias half_life_rounding := Series.half_life_rounding

/- 5.6, 5.8 · Steady state below saturation and the power model / 포화 전 정상상태와 거듭제곱 모형 -/
alias steady_state_mm := Series.steady_state_mm
alias power_model := Series.power_model

/- 5.9 · Dose proportionality bounds on the exponent / 용량 비례성과 지수의 허용 구간 -/
alias dose_power_bounds := Series.dose_power_bounds

example : 0.693 < Real.log 2 := by
  linarith [half_life_rounding.1]

end PKwR.Chapter05
end
