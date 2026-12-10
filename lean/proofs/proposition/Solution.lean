-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Residue.AbsoluteReciprocalSquareFibbinaryParity

open PowerSeries
open D5.S1.Recurrence.Invariants.AbsoluteReciprocalSquareParity (absSeries)
open D5.S1.Recurrence.Parity.FibbinarySquareSubstitutionParity (Fibbinary)
open D5.S1.Recurrence.Residue.AbsoluteReciprocalSquareFibbinaryParity
  (a generatingSeries generating_equation generating_unique hanna_conjecture)

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  refine ⟨⟨generatingSeries, ?_⟩, ?_⟩
  · simpa only [HannaA380708.IsGeneratingSeries, HannaA380708.absSeries, absSeries]
      using generating_equation
  · intro A hA n hn
    unfold HannaA380708.IsGeneratingSeries at hA
    rcases hA with ⟨h0, hEq⟩
    have h : A = generatingSeries := by
      apply generating_unique A h0
      simpa only [HannaA380708.absSeries, absSeries] using hEq
    rw [h]
    change Odd (coeff n (mk a)) ↔ ∃ f : ℕ, Fibbinary f ∧ n = 2 * f + 1
    simpa only [coeff_mk] using hanna_conjecture n hn
