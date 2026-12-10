import Mathlib

open PowerSeries

/-- Absolute value applied to each coefficient of an integer power series. -/
noncomputable def HannaA380708.absSeries (A : PowerSeries ℤ) : PowerSeries ℤ :=
  mk (fun n => |coeff n A|)

/-- The normalized generating equation of OEIS A380708. -/
def HannaA380708.IsGeneratingSeries (A : PowerSeries ℤ) : Prop :=
  constantCoeff A = 1 ∧ A = 1 + X * (HannaA380708.absSeries (invOfUnit A 1)) ^ 2

/-- A nonnegative integer whose binary expansion has no adjacent ones. -/
def HannaA380708.Fibbinary (f : ℕ) : Prop :=
  f &&& (f >>> 1) = 0

/-- Hanna's conjecture on the odd coefficients of OEIS A380708. -/
def wishpool_target_prop : Prop :=
  (∃ A : PowerSeries ℤ, HannaA380708.IsGeneratingSeries A) ∧
    ∀ A : PowerSeries ℤ, HannaA380708.IsGeneratingSeries A →
      ∀ n : ℕ, 0 < n →
        Odd (coeff n A) ↔ ∃ f : ℕ, HannaA380708.Fibbinary f ∧ n = 2 * f + 1
