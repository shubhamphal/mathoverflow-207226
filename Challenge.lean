module

public import Mathlib.GroupTheory.FreeGroup.IsFreeGroup
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple

@[expose] public section

namespace Mathoverflow207226

theorem exists_subgroup_no_bounded_basis_normalClosure (K : ℕ) :
    ∃ (H : Subgroup (FreeGroup ℕ)) (a : FreeGroup ℕ),
      Subgroup.closure ((H : Set (FreeGroup ℕ)) ∪ {a}) = ⊤ ∧
      ∀ (B : FreeGroupBasis ℕ (FreeGroup ℕ)) (B₀ : Finset ℕ),
        B₀.card ≤ K →
          Subgroup.closure
            ((H : Set (FreeGroup ℕ)) ∪ Subgroup.normalClosure (B '' (B₀ : Set ℕ))) ≠ ⊤ := by
  sorry

theorem mathoverflow_207226 :
    ¬ (∃ K : ℕ, ∀ H : Subgroup (FreeGroup ℕ),
      (∃ a : FreeGroup ℕ, Subgroup.closure ((H : Set (FreeGroup ℕ)) ∪ {a}) = ⊤) →
        ∃ (B : FreeGroupBasis ℕ (FreeGroup ℕ)) (B₀ : Finset ℕ),
          B₀.card ≤ K ∧
            Subgroup.closure ((H : Set (FreeGroup ℕ)) ∪ B '' (B₀ : Set ℕ)) = ⊤) := by
  sorry

theorem not_forall_exists_primitive_supplement :
    ¬ (∀ H : Subgroup (FreeGroup ℕ),
      (∃ a : FreeGroup ℕ, Subgroup.closure ((H : Set (FreeGroup ℕ)) ∪ {a}) = ⊤) →
        ∃ (B : FreeGroupBasis ℕ (FreeGroup ℕ)) (i : ℕ),
          Subgroup.closure ((H : Set (FreeGroup ℕ)) ∪ {B i}) = ⊤) := by
  sorry

theorem finiteIndex_exists_primitive_supplement (H : Subgroup (FreeGroup ℕ)) [H.FiniteIndex]
    (ha : ∃ a : FreeGroup ℕ, Subgroup.closure ((H : Set (FreeGroup ℕ)) ∪ {a}) = ⊤) :
    ∃ (B : FreeGroupBasis ℕ (FreeGroup ℕ)) (i : ℕ),
      Subgroup.closure ((H : Set (FreeGroup ℕ)) ∪ {B i}) = ⊤ := by
  sorry

theorem normal_exists_primitive_supplement (H : Subgroup (FreeGroup ℕ)) [H.Normal]
    (ha : ∃ a : FreeGroup ℕ, Subgroup.closure ((H : Set (FreeGroup ℕ)) ∪ {a}) = ⊤) :
    ∃ (B : FreeGroupBasis ℕ (FreeGroup ℕ)) (i : ℕ),
      Subgroup.closure ((H : Set (FreeGroup ℕ)) ∪ {B i}) = ⊤ := by
  sorry

end Mathoverflow207226

end
