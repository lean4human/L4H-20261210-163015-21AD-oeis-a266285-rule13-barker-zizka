import Mathlib

open PowerSeries

/-- Wolfram rule 13 with the left bit as the most significant neighbourhood bit. -/
def a266285Rule13 (l c r : Bool) : Bool :=
  Nat.testBit 13 (4 * l.toNat + 2 * c.toNat + r.toNat)

/-- Evolution on the integer line from one ON cell at the origin. -/
def a266285Row (g : Bool → Bool → Bool → Bool) : ℕ → ℤ → Bool
  | 0, r => decide (r = 0)
  | m + 1, r => g (a266285Row g m (r - 1)) (a266285Row g m r) (a266285Row g m (r + 1))

/-- Number of ON cells in the inclusive window from -n through n at time n. -/
def a266285OnCount (n : ℕ) : ℕ :=
  ((Finset.Icc (-(n : ℤ)) n).filter fun x => a266285Row a266285Rule13 n x = true).card

def wishpool_target_prop : Prop :=
  (∀ n : ℕ, (a266285OnCount n : ℚ) = ((-1) ^ n * (3 - 2 * n) + 4 * n + 1) / 4) ∧
  (∀ n : ℕ, 3 < n → (a266285OnCount n : ℤ) = 2 * a266285OnCount (n - 2) - a266285OnCount (n - 4)) ∧
  (PowerSeries.mk (fun n => (a266285OnCount n : ℤ)) * ((1 - X) ^ 2 * (1 + X) ^ 2) =
    1 + X + 2 * X ^ 3) ∧
  (∀ n : ℕ, a266285OnCount (2 * n) = n + 1) ∧
  (∀ n : ℕ, a266285OnCount (2 * n + 1) = 3 * n + 1)
