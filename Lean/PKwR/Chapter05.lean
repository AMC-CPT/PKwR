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

example : 0.693 < Real.log 2 := by
  linarith [half_life_rounding.1]

end PKwR.Chapter05
end
