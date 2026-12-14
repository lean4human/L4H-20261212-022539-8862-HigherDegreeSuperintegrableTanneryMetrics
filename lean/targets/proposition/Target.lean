import Mathlib

def wishpool_target_prop : Prop :=
  let Plane := ℝ × ℝ
  let Phase := Plane × Plane
  let polar : Set ℝ := Set.Ioo 0 Real.pi
  let meridian := fun (h : ℝ → ℝ) (r : ℝ) => 1 + h (Real.cos r)
  let tannery := fun (h : ℝ → ℝ) =>
    ContDiffOn ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) h (Set.Icc (-1) 1) ∧
    (∀ x ∈ Set.Icc (-1) 1, h (-x) = -h x) ∧
    h (-1) = 0 ∧ h 1 = 0 ∧
    ∀ r ∈ Set.Icc 0 Real.pi, 0 < meridian h r
  let radius := fun (x : Plane) => Real.sqrt (x.1 ^ 2 + x.2 ^ 2)
  let chartDirection := fun (x : Plane) =>
    (Complex.ofReal x.1 + Complex.I * Complex.ofReal x.2) /
      Complex.ofReal (radius x)
  let chartCoordinates := fun (h : ℝ → ℝ) (north : Bool) (z : Phase) =>
    let t := radius z.1
    let r := if north = true then 2 * Real.arctan t else Real.pi - 2 * Real.arctan t
    let sign : ℝ := if north = true then 1 else -1
    let u := sign * (1 + t ^ 2) / (2 * t * meridian h r) *
      (z.1.1 * z.2.1 + z.1.2 * z.2.2)
    let v := -z.1.2 * z.2.1 + z.1.1 * z.2.2
    (r, (u, v))
  let angleDerivative := fun (F : Phase → ℝ) (z : Phase) =>
    deriv (fun θ => F ((z.1.1, θ), z.2)) z.1.2
  let flowDerivative := fun (h : ℝ → ℝ) (F : Phase → ℝ) (z : Phase) =>
    let r := z.1.1
    let u := z.2.1
    let v := z.2.2
    (u / meridian h r) * deriv (fun s => F ((s, z.1.2), z.2)) r +
      (v / Real.sin r ^ 2) * angleDerivative F z +
      (v ^ 2 * Real.cos r / (meridian h r * Real.sin r ^ 3)) *
        deriv (fun w => F (z.1, (w, v))) u
  let isHomogeneousIntegral := fun (h : ℝ → ℝ) (m : ℕ) (F : Phase → ℝ) =>
    (∃ a : ℕ → Plane → ℝ,
      (∀ j ∈ Finset.range (m + 1),
        ContDiffOn ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) (a j) {q | q.1 ∈ polar} ∧
        ∀ r ∈ polar, ∀ θ : ℝ, a j (r, θ + 2 * Real.pi) = a j (r, θ)) ∧
      ∀ z : Phase, z.1.1 ∈ polar →
        F z = Finset.sum (Finset.range (m + 1)) (fun j =>
          a j z.1 * z.2.1 ^ (m - j) * z.2.2 ^ j)) ∧
    (∀ north : Bool, ∃ G : Phase → ℝ, ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) G ∧
      ∀ z : Phase, z.1 ≠ (0, 0) →
        let q := chartCoordinates h north z
        G z = F ((q.1, Complex.arg (chartDirection z.1)), q.2)) ∧
    (∀ z : Phase, z.1.1 ∈ polar → flowDerivative h F z = 0)
  let isIrreducibleIntegral := fun (h : ℝ → ℝ) (m : ℕ) (F : Phase → ℝ) =>
    ¬ ∃ (N : ℕ) (d : ℕ → ℕ) (P Q : ℕ → Phase → ℝ),
      (∀ j < N, 0 < d j ∧ d j < m ∧
        isHomogeneousIntegral h (d j) (P j) ∧ isHomogeneousIntegral h (m - d j) (Q j)) ∧
      ∀ z : Phase, z.1.1 ∈ polar →
        F z = Finset.sum (Finset.range N) (fun j => P j z * Q j z)
  let hasIntegral := fun (h : ℝ → ℝ) (m : ℕ) (strict : Bool) =>
    ∃ F : Phase → ℝ, isHomogeneousIntegral h m F ∧
      ({z : Phase | z.1.1 ∈ polar} ⊆
        closure {z : Phase | z.1.1 ∈ polar ∧ z.2.1 ≠ 0 ∧ angleDerivative F z ≠ 0}) ∧
      (strict = true → isIrreducibleIntegral h m F)
  let angularFactor := fun (h : ℝ → ℝ) (k : ℕ) (r : ℝ) =>
    Complex.I * Complex.ofReal ((k : ℝ) * meridian h r / Real.sin r ^ 2)
  let radialFactor := fun (m j : ℕ) (r : ℝ) =>
    Complex.ofReal (((m + 2 - j : ℕ) : ℝ) * Real.cos r / Real.sin r ^ 3)
  let coefficients := fun (h : ℝ → ℝ) (m k : ℕ) (c : Fin (m + 1) → ℂ) =>
    Nat.rec (motive := fun _ => ℕ → ℝ → ℂ) (fun _ _ => 0)
      (fun j previous n r =>
        if n = j then
          let initial : ℂ := if hj : j < m + 1 then c ⟨j, hj⟩ else 0
          initial - (∫ s in (Real.pi / 2)..r,
            (if 0 < j then angularFactor h k s * previous (j - 1) s else 0) +
            (if 1 < j then radialFactor m j s * previous (j - 2) s else 0))
        else previous n r)
      (m + 1)
  let boundedAtPole := fun (G : Phase → ℝ) =>
    ∀ (n : ℕ) (p : Plane), ∃ ε B : ℝ, 0 < ε ∧
      ∀ z : Phase, z.1 ≠ (0, 0) → ‖z - ((0, 0), p)‖ < ε →
        ‖iteratedFDeriv ℝ n G z‖ ≤ B
  let criterion := fun (h : ℝ → ℝ) (m : ℕ) (strict : Bool) =>
    ∃ k : ℕ, 0 < k ∧
      ∃ c : Fin (m + 1) → ℂ, (∃ j, c j ≠ 0) ∧
        let a := coefficients h m k c
        let mode : Phase → ℝ := fun z =>
          let P := Finset.sum (Finset.range (m + 1)) (fun j =>
            a j z.1.1 * Complex.ofReal (z.2.1 ^ (m - j) * z.2.2 ^ j))
          (Complex.exp (Complex.I * Complex.ofReal ((k : ℝ) * z.1.2)) * P).re
        (∀ r ∈ polar,
          angularFactor h k r * a m r + radialFactor m (m + 1) r * a (m - 1) r = 0) ∧
        (∀ north : Bool, boundedAtPole (fun z =>
          let q := chartCoordinates h north z
          mode ((q.1, Complex.arg (chartDirection z.1)), q.2))) ∧
        (strict = true → isIrreducibleIntegral h m mode)
  ∀ h : ℝ → ℝ, tannery h → ∀ m : ℕ, 4 ≤ m → ∀ strict : Bool,
    (hasIntegral h m strict ↔ criterion h m strict)
