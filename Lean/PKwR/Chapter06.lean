module

public import Series

public section
namespace PKwR.Chapter06

/- 6.1, 6.4, 6.6 · Dissolution with constant coefficients, binding and clearance / 상수 계수 용출 모형의 해, 결합과 내인성 청소율 -/
alias dissolution_solution := Series.dissolution_solution
alias binding_fraction := Series.binding_fraction
alias intrinsic_clearance := Series.intrinsic_clearance

/- 6.8 · Bounds for the well-stirred model / 교반 모형의 추출률 범위 -/
alias well_stirred := Series.well_stirred

/- 6.9–6.10, 6.14 · Parallel tube versus well-stirred extraction and a renal bound / 평행관과 교반 모형의 추출률 비교, 신기능 보정 범위 -/
alias extraction_order := Series.extraction_order
alias renal_adjustment := Series.renal_adjustment

example {Q : ℝ} (hQ : 0 < Q) : Q/(Q+Q) = 1/2 := by
  rw [div_eq_div_iff (by positivity) (by norm_num)]; ring

end PKwR.Chapter06
end
