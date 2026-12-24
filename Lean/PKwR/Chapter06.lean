module

public import Series

public section
namespace PKwR.Chapter06

/- 6.8 · Bounds for the well-stirred model / 교반 모형의 추출률 범위 -/
alias well_stirred := Series.well_stirred

example {Q : ℝ} (hQ : 0 < Q) : Q/(Q+Q) = 1/2 := by
  rw [div_eq_div_iff (by positivity) (by norm_num)]; ring

end PKwR.Chapter06
end
