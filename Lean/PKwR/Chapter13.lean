module

public import Series

public section
namespace PKwR.Chapter13

/- 13.1–13.2, 13.5 · Proportional scaling, two steady states and maintenance amount / 비례식과 두 정상상태에서의 모수 복원, 유지량 -/
alias target_ratio := Series.target_ratio
alias two_point_mm := Series.two_point_mm
alias maintenance_rate := Series.maintenance_rate

/- 13.6 · Geometric accumulation and the unique fixed point after dosing / 등비급수에 의한 축적과 투여 후 고정점 -/
alias accumulation_factor := Series.accumulation_factor
alias loading_recurrence := Series.loading_recurrence

end PKwR.Chapter13
end
