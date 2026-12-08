import Mathlib.FieldTheory.Finite.GaloisField
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.SetTheory.Cardinal.Finite

/-- Rows record the squares of the vectors in the chosen natural basis. -/
abbrev PORCPerfectEvolutionMatrix (K : Type) [Field K] (n : ℕ) :=
  { A : Matrix (Fin n) (Fin n) K // A.det ≠ 0 }

/-- The bilinear product with the given structure matrix. -/
def porcEvolutionMul {K : Type} [Field K] {n : ℕ}
    (A : PORCPerfectEvolutionMatrix K n) (x y : Fin n → K) : Fin n → K :=
  fun j => ∑ i, A.val i j * x i * y i

/-- Identify structure matrices when their multiplications are isomorphic over K. -/
def porcEvolutionIso (K : Type) [Field K] (n : ℕ) :
    Setoid (PORCPerfectEvolutionMatrix K n) where
  r A B := ∃ f : (Fin n → K) ≃ₗ[K] (Fin n → K),
    ∀ x y, f (porcEvolutionMul A x y) = porcEvolutionMul B (f x) (f y)
  iseqv := by
    constructor
    · intro A
      exact ⟨LinearEquiv.refl K _, fun _ _ => rfl⟩
    · rintro A B ⟨f, hf⟩
      refine ⟨f.symm, fun x y => f.injective ?_⟩
      simpa only [LinearEquiv.apply_symm_apply] using (hf (f.symm x) (f.symm y)).symm
    · rintro A B C ⟨f, hf⟩ ⟨g, hg⟩
      refine ⟨f.trans g, fun x y => ?_⟩
      change g (f (porcEvolutionMul A x y)) = porcEvolutionMul C (g (f x)) (g (f y))
      rw [hf, hg]

/-- The number of isomorphism classes over the finite field K. -/
noncomputable def porcEvolutionClassCount (K : Type) [Field K] [Finite K] (n : ℕ) : ℕ :=
  Nat.card (Quotient (porcEvolutionIso K n))

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, ∃ M : ℕ, 0 < M ∧ ∃ P : ℕ → Polynomial ℚ,
    ∀ (p e : ℕ) [Fact p.Prime], 0 < e →
      (porcEvolutionClassCount (GaloisField p e) n : ℚ) =
        (P (p ^ e % M)).eval ((p ^ e : ℕ) : ℚ)
