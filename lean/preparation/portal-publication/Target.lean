import Mathlib

open scoped BigOperators
open PowerSeries

def wishpool_target_prop : Prop :=
  let f : Polynomial ℚ := Polynomial.X * ((1 - Polynomial.X^2)^2 - Polynomial.X)
  ∃ U : PowerSeries ℚ,
    let a := fun n : ℕ => coeff (n + 1) U
    let A : PowerSeries ℚ := PowerSeries.mk a
    constantCoeff U = 0 ∧
    (f : PowerSeries ℚ).subst U = X ∧
    U.subst (f : PowerSeries ℚ) = X ∧
    (∀ V : PowerSeries ℚ, constantCoeff V = 0 →
      (f : PowerSeries ℚ).subst V = X → V = U) ∧
    X * A = U ∧
    (∃ (d : ℕ) (p : Fin (d + 1) → Polynomial ℚ),
      (∃ j, p j ≠ 0) ∧
      ∑ j : Fin (d + 1), (p j : PowerSeries ℚ) *
        (derivative (R := ℚ))^[j.val] A = 0) ∧
    ∀ n : ℕ, 5 ≤ n →
      283*(n : ℚ)*(n-1)*(n-2)*(83022305213*n-178385058984)*(n+1)*a n -
      6*n*(n-1)*(n-2)*(12196786904129*n^2-45110300936020*n+52641391340361)*a (n-1) -
      6*(n-1)*(n-2)*(67790996421377*n^3-248299346995054*n^2+202497447227007*n+3061418504418)*a (n-2) -
      2*(n-2)*(192167357944360*n^4-559010679688491*n^3-2120668219560541*n^2+9123363136130610*n-8342981628089220)*a (n-3) +
      5*(15640122296875*n^5-565964885220500*n^4+4989857715427325*n^3-18667678380008380*n^2+32085126156301848*n-20925325629575136)*a (n-4) +
      10*(5*n-17)*(5*n-18)*(5*n-21)*(5*n-19)*(22509687685*n-60308240636)*a (n-5) = 0
