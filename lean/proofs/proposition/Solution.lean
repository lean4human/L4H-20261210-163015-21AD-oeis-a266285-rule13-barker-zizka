-- trureturing-ref: 5c944556f920f3b2806b458e82866ad0544e7b5b
import Target
import D5.S3.StatisticalMechanics.CellularAutomata.Rule13OnCellCount

open D5.S0.Automata.RuleThirtyTwentyTwoMersenneSignRefutation (row)
open D5.S3.StatisticalMechanics.CellularAutomata.Rule13OnCellCount (rule13 onCount claim result)

private theorem a266285Row_eq_upstream (g : Bool → Bool → Bool → Bool) (n : ℕ) (x : ℤ) :
    a266285Row g n x = row g n x := by
  induction n generalizing x with
  | zero => simp only [a266285Row, row, eq_comm]
  | succ n ih => simp only [a266285Row, row, ih]

private theorem a266285OnCount_eq_upstream (n : ℕ) :
    a266285OnCount n = onCount n := by
  have rule_eq : a266285Rule13 = rule13 := rfl
  simp only [a266285OnCount, onCount, rule_eq, a266285Row_eq_upstream]

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, claim, a266285OnCount_eq_upstream] using result
