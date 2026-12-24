# 약동학 with R · Lean 4

[![Lean](https://github.com/AMC-CPT/PKwR/actions/workflows/lean.yml/badge.svg)](https://github.com/AMC-CPT/PKwR/actions/workflows/lean.yml) · [English](README.md)

두 구획의 속도와 일반 포유동물형 모형에 관한 정리 3개를 확인했습니다. 식 7.6은 제시된 시각에서 도함수가 0이라는 것과 그때의 값까지 보였습니다. 전역 최대 여부는 별도 문제입니다.

장 번호를 누르면 이 책의 Lean 파일이 열립니다. 정리 이름을 누르면 [공통 라이브러리](https://github.com/AMC-CPT/Lean/tree/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d)에서 해당 증명의 첫 줄로 이동합니다. 이 책은 7개 장에서 서로 다른 정리 38개를 참조합니다. 같은 정리를 여러 장에서 사용해도 한 번만 셉니다.

## 직접 검증하기

Elan, Git, Python 3.9 이상을 설치한 뒤 다음 명령을 실행하세요. 이미 저장소를 내려받았다면 그 안의 `Lean` 폴더에서 세 번째 줄부터 실행하세요.

```sh
git clone https://github.com/AMC-CPT/PKwR.git
cd PKwR/Lean
lake exe cache get
lake build
lake env python verify.py
```

Python 명령이 `python3`인 환경에서는 마지막 줄에 `lake env python3 verify.py`를 쓰세요. VS Code의 Lean 4 확장으로 이 폴더를 열면 각 단계의 증명 상태를 확인할 수 있습니다.

`alias`는 공통 정리에 장별 이름을 붙입니다. `lake build`는 교재 예제까지 컴파일하고, `verify.py`는 이름이 붙은 정리와 별칭에서 `propext`, `Classical.choice`, `Quot.sound` 이외의 공리에 의존하는지 확인합니다.

## 장별 증명

| 장 | 교재 위치 | 내용 | 공통 증명 |
|---|---|---|---|
| [2](PKwR/Chapter02.lean) | 2.1–2.3 | 일차 소실과 반감기 | [`decay_deriv`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L14), [`bolus_solution`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L19), [`bolus_unique`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L24), [`half_life`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L31) |
| [2](PKwR/Chapter02.lean) | 2.5 | 지수 보간의 정확한 면적 | [`exponential_trapezoid`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L51) |
| [5](PKwR/Chapter05.lean) | 5.1–5.2 | 청소율과 log 2의 근삿값 | [`clearance_half_life`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L42), [`half_life_rounding`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L38) |
| [5](PKwR/Chapter05.lean) | 5.6, 5.8 | 포화 전 정상상태와 거듭제곱 모형 | [`steady_state_mm`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L130), [`power_model`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L135) |
| [6](PKwR/Chapter06.lean) | 6.8 | 교반 모형의 추출률 범위 | [`well_stirred`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L142) |
| [7](PKwR/Chapter07.lean) | 7.1 (정리) | 거시·미시 속도상수의 순서 | [`two_comp_interlace`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L119) |
| [7](PKwR/Chapter07.lean) | 7.2–7.6 | 일시 투여와 경구 흡수의 해, 농도와 정상점 | [`bolus_solution`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L19), [`bateman_solution`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L75), [`bateman_equal`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L84), [`concentration_parameterization`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L92), [`peak_stationary`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L105) |
| [7](PKwR/Chapter07.lean) | 7.9–7.12 | 미시 속도상수와 부피의 복원 | [`two_comp_roots`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L96), [`biexponential_inverse`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L146), [`recover_rates`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Connections.lean#L84) |
| [8](PKwR/Chapter08.lean) | 8.1 (정리), 8.13 | 양의 소실률, 중근과 라플라스 극점 | [`two_comp_discriminant`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L83), [`two_comp_roots`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L96), [`laplace_factor`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L114) |
| [8](PKwR/Chapter08.lean) | 8.2 (정리) | 임의 유한 말초 구획에서 근의 실수성과 음성 | [`flux_negative`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Mammillary.lean#L23), [`mammillary_roots`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Mammillary.lean#L59) |
| [8](PKwR/Chapter08.lean) | 8.8 | 초기량과 지속 입력이 있는 동일 속도 모형 | [`infusion_equal`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L96) |
| [9](PKwR/Chapter09.lean) | 9.1–9.2 | 선형·지수 보간과 말단 면적 | [`linear_trapezoid`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Connections.lean#L14), [`exponential_trapezoid`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L51), [`auc_tail`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L45) |
| [9](PKwR/Chapter09.lean) | 9.12–9.13 | 불균일한 시점, 공분산과 Bailer 분산의 비편향성 | [`trapezoid_weights`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Sampling.lean#L135), [`weighted_covariance`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Sampling.lean#L14), [`weighted_uncorrelated`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Sampling.lean#L32), [`bailer_unbiased`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Sampling.lean#L147), [`bailer_from_samples`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Connections.lean#L25) |
| [16](PKwR/Chapter16.lean) | 16.4–16.7 | 절반 효과, 농도 축과 로짓 축의 기울기 | [`emax_half`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L131), [`baseline_half`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L134), [`hill_half`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L101), [`hill_midpoint_slope`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L111), [`hill_logit`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L121) |
| [16](PKwR/Chapter16.lean) | 16.11–16.12, 16.15–16.16 | 운영 모형의 매개변수와 효과 지속시간 | [`operational_emax`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L130), [`effect_duration`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L136), [`half_effect_time`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L141) |
