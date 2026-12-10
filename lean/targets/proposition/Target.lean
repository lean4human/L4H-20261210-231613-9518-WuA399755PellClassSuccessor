import Mathlib.Algebra.Group.Even
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Data.Nat.Find
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination

def pellClassDiscriminant (k : ℕ) : ℤ := (k : ℤ)^2 + 1

def pellClassSol (k : ℕ) (x y : ℤ) : Prop :=
  x^2 - pellClassDiscriminant k * y^2 = pellClassDiscriminant k

def pellClassSameClass (k : ℕ) (x y r s : ℤ) : Prop :=
  ∃ u v : ℤ,
    u^2 - pellClassDiscriminant k * v^2 = 1 ∧
    x = r*u + pellClassDiscriminant k*s*v ∧
    y = r*v + s*u

def pellClassMultipleClasses (k : ℕ) : Prop :=
  ∃ x y r s : ℤ,
    pellClassSol k x y ∧ pellClassSol k r s ∧ ¬ pellClassSameClass k x y r s

def pellClassNextSquarePartner (k m : ℕ) : Prop :=
  k < m ∧ IsSquare ((k^2 + 1)*(m^2 + 1)) ∧
    ∀ n : ℕ, k < n → IsSquare ((k^2 + 1)*(n^2 + 1)) → m ≤ n

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 0 < k →
    ∃ m : ℕ, pellClassNextSquarePartner k m ∧
      (m < 4*k^3 + 3*k ↔ pellClassMultipleClasses k)
