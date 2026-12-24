import Mathlib.Data.Nat.Prime.Defs

def israelTwinStarts (m : ℕ) : List ℕ :=
  (List.range m).filter fun p =>
    let q := m - p
    decide (p < q ∧ p.Prime ∧ (p - 2).Prime ∧ q.Prime ∧ (q - 2).Prime)

def israelWays (m : ℕ) : ℕ := (israelTwinStarts m).length

def israelLeast (n : ℕ) (z : ℤ) : Prop :=
  (∃ m : ℕ, 1 ≤ m ∧ z = (m : ℤ) ∧ israelWays m = n ∧
    ∀ k : ℕ, 1 ≤ k → k < m → israelWays k ≠ n) ∨
  (z = -1 ∧ ∀ m : ℕ, 1 ≤ m → israelWays m ≠ n)

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∃ m : ℕ, 1 ≤ m ∧ israelWays m = n ∧
    ∀ z : ℤ, israelLeast n z ↔ z = (m : ℤ)
