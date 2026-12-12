import Mathlib

def wishpool_target_prop : Prop :=
  ∀ roots : Fin 6 → ℝ, Function.Injective roots →
  let Phase := (ℝ × ℝ) × (ℝ × ℝ)
  let c : ℝ → ℝ := fun x => (List.ofFn roots).foldl (fun s r => s * (x - r)) 1
  let q : ℝ → ℝ := fun x => c x / (x ^ 2 + 1)
  let denominator := fun a d : ℝ => (a ^ 2 + d + 1) ^ 2 - 4 * a ^ 2 * d
  let reducedPotential : ℝ → ℝ → ℝ × ℝ := fun a d =>
    let numerator := (List.ofFn roots).foldl
      (fun (s : ℝ × ℝ) r => (s.1 * (a - r) + d * s.2, s.1 + (a - r) * s.2)) (1, 0)
    let m := a ^ 2 + d + 1
    let det := denominator a d
    ((m * numerator.1 - 2 * a * d * numerator.2) / det,
      (m * numerator.2 - 2 * a * numerator.1) / det)
  let potential : ℝ → ℝ → ℝ := fun a d => (reducedPotential a d).2
  let h : Phase → ℝ := fun s => s.2.1 * s.2.2 / 2 + potential s.1.1 s.1.2
  let f : Phase → ℝ := fun s =>
    s.1.1 * h s - s.2.1 ^ 2 / 8 - s.1.2 * s.2.2 ^ 2 / 2 -
      (reducedPotential s.1.1 s.1.2).1
  let vectorField : Phase → Phase := fun s =>
    let a := s.1.1
    let d := s.1.2
    let u := s.2.1
    let v := s.2.2
    ((v / 2, u / 2), (-(deriv (fun x => potential x d) a),
      -(deriv (fun y => potential a y) d)))
  let solvesOn : (ℝ → Phase) → Set ℝ → Prop := fun path times =>
    ∀ t ∈ times, denominator (path t).1.1 (path t).1.2 ≠ 0 ∧
      HasDerivAt path (vectorField (path t)) t
  let solvesNear : (ℝ → Phase) → ℝ → Prop := fun path T =>
    ∃ radius : ℝ, 0 < radius ∧ solvesOn path (Set.Ioo (T - radius) (T + radius))
  let leadingTerm : (ℝ → Phase) → ℝ → ℕ → ℝ → Prop := fun path T order coefficient =>
    coefficient ≠ 0 ∧
    Filter.Tendsto (fun t : ℝ => (path (T + t)).1.2 / t ^ order)
      (nhdsWithin (0 : ℝ) ({0}ᶜ : Set ℝ)) (nhds coefficient)
  let contact : (ℝ → Phase) → ℝ → Prop := fun path T =>
    let a := (path T).1.1
    let u := (path T).2.1
    let v := (path T).2.2
    (u ≠ 0 ∧ leadingTerm path T 1 (u / 2)) ∨
    (u = 0 ∧ ∃ r : ℕ, 2 ≤ r ∧ r ≤ 6 ∧
      (∀ j : ℕ, 2 ≤ j → j < r → iteratedDeriv j q a = 0) ∧
      iteratedDeriv r q a ≠ 0 ∧
      (((r = 2 ∨ v ≠ 0) ∧ leadingTerm path T r
          (-(iteratedDeriv r q a) * (v / 2) ^ (r - 2) / (2 * (Nat.factorial r : ℝ)))) ∨
        (v = 0 ∧ r = 3 ∧ leadingTerm path T 4 ((iteratedDeriv 3 q a) ^ 2 / 576)) ∨
        (v = 0 ∧ 4 ≤ r ∧ Filter.EventuallyEq (nhds T) path (fun _ => path T))))
  let contactGerm : (ℝ → Phase) → ℝ → Prop := fun path T =>
    solvesNear path T ∧
    (∀ other : ℝ → Phase, solvesNear other T → other T = path T →
      Filter.EventuallyEq (nhds T) other path) ∧
    contact path T ∧
    Filter.Eventually (fun t => h (path t) = h (path T) ∧ f (path t) = f (path T)) (nhds T)
  (∀ T a u v : ℝ, ∃ path : ℝ → Phase, path T = ((a, 0), (u, v)) ∧ contactGerm path T) ∧
  (∀ T a radius : ℝ, 0 < radius → ∀ incoming : ℝ → Phase,
    solvesOn incoming (Set.Ioo (T - radius) T) →
    (∀ t ∈ Set.Ioo (T - radius) T, 0 ≤ (incoming t).1.2) →
    Filter.Tendsto (fun t => (incoming t).1) (nhdsWithin T (Set.Iio T)) (nhds (a, 0)) →
    ∃ extension : ℝ → Phase, (extension T).1 = (a, 0) ∧ contactGerm extension T ∧
      Filter.EventuallyEq (nhdsWithin T (Set.Iio T)) incoming extension ∧
      ∀ other : ℝ → Phase, solvesNear other T →
        Filter.EventuallyEq (nhdsWithin T (Set.Iio T)) incoming other →
        Filter.EventuallyEq (nhds T) other extension)
