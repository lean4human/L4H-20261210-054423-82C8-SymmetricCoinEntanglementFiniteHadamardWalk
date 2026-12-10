import Mathlib

open scoped BigOperators ComplexConjugate

/-- Apply the Hadamard gate, then shift coin component 0 left and 1 right. -/
noncomputable def HadamardCircle.hadamardStep
    (p : ℕ) (ψ : Fin 2 × ZMod p → ℂ) : Fin 2 × ZMod p → ℂ :=
  fun j => if j.1 = 0 then
    (ψ (0, j.2 + 1) + ψ (1, j.2 + 1)) / (Real.sqrt 2 : ℂ)
  else (ψ (0, j.2 - 1) - ψ (1, j.2 - 1)) / (Real.sqrt 2 : ℂ)

noncomputable def HadamardCircle.walkState
    (p n : ℕ) (c : Fin 2 → ℂ) : Fin 2 × ZMod p → ℂ :=
  (HadamardCircle.hadamardStep p)^[n] (fun j => if j.2 = 0 then c j.1 else 0)

noncomputable def HadamardCircle.cStar : Fin 2 → ℂ :=
  ![1 / (Real.sqrt 2 : ℂ), Complex.I / (Real.sqrt 2 : ℂ)]

def HadamardCircle.unitSpinor (c : Fin 2 → ℂ) : Prop :=
  ∑ b, Complex.normSq (c b) = 1

/-- Coordinates of the state with one photon, indexed by mode occupations. -/
noncomputable def HadamardCircle.wState {ι : Type*} [Fintype ι]
    (lam : ι → ℂ) : (ι → Bool) → ℂ := by
  classical
  exact fun s => ∑ k, if s = Function.update (fun _ => false) k true then lam k else 0

noncomputable def HadamardCircle.productState {ι : Type*} [Fintype ι]
    (z : ι → Fin 2 → ℂ) : (ι → Bool) → ℂ :=
  fun s => ∏ k, z k (if s k then 1 else 0)

def HadamardCircle.unitFactors {ι : Type*} (z : ι → Fin 2 → ℂ) : Prop :=
  ∀ k, HadamardCircle.unitSpinor (z k)

noncomputable def HadamardCircle.overlap {ι : Type*} [Fintype ι]
    (lam : ι → ℂ) (z : ι → Fin 2 → ℂ) : ℂ := by
  classical
  exact ∑ s : ι → Bool, conj (HadamardCircle.productState z s) * HadamardCircle.wState lam s

noncomputable def HadamardCircle.gMax {ι : Type*} [Fintype ι] (lam : ι → ℂ) : ℝ :=
  sSup {t | ∃ z : ι → Fin 2 → ℂ,
    HadamardCircle.unitFactors z ∧ t = Complex.normSq (HadamardCircle.overlap lam z)}

noncomputable def HadamardCircle.geometricEntanglement {ι : Type*} [Fintype ι]
    (lam : ι → ℂ) : ℝ :=
  1 - HadamardCircle.gMax lam

def wishpool_target_prop : Prop :=
  ∀ (p : ℕ) (hp : 1 ≤ p) (n : ℕ) (c : Fin 2 → ℂ), HadamardCircle.unitSpinor c →
    letI : NeZero p := ⟨by omega⟩
    HadamardCircle.geometricEntanglement (HadamardCircle.walkState p n c) ≤
      HadamardCircle.geometricEntanglement (HadamardCircle.walkState p n HadamardCircle.cStar)
