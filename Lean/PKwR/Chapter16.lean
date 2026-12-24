module

public import Series

public section
namespace PKwR.Chapter16

/- 16.4–16.7 · Half effect, concentration slope and logit slope / 절반 효과, 농도 축과 로짓 축의 기울기 -/
alias emax_half := Series.emax_half
alias baseline_half := Series.baseline_half
alias hill_half := Series.hill_half
alias hill_midpoint_slope := Series.hill_midpoint_slope
alias hill_logit := Series.hill_logit

/- 16.11–16.12, 16.15–16.16 · Operational parameters and effect duration / 운영 모형의 매개변수와 효과 지속시간 -/
alias operational_emax := Series.operational_emax
alias effect_duration := Series.effect_duration
alias half_effect_time := Series.half_effect_time

example {EC50 : ℝ} (h : 0 < EC50) (Emax : ℝ) :
    Emax * EC50 / (EC50 + EC50) = Emax / 2 :=
  emax_half Emax EC50 h

end PKwR.Chapter16
end
