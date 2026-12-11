-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.ArithUnits.SelfConjugateEvenPolynomialRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  rintro ⟨e, h⟩
  apply D5.S3.ArithUnits.SelfConjugateEvenPolynomialRefutation.result
  cases e with
  | exponents => exact ⟨.exponents, h⟩
  | degree => exact ⟨.degree, h⟩
  | support => exact ⟨.support, h⟩
  | zeroConstant => exact ⟨.zeroConstant, h⟩
  | divisibleByX => exact ⟨.divisibleByX, h⟩
  | reflection => exact ⟨.reflection, h⟩
