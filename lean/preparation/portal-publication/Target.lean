import Mathlib

/-- The T-quaternion generator represents i + j + k and has square -3. -/
abbrev TelveenusTQuaternionRing (n : ℕ) : Type :=
  QuadraticAlgebra (ZMod n) (-3) 0

/-- Telveenus, arXiv:2608.09136v2, Conjecture 9, printed page 3. -/
def wishpool_target_prop : Prop :=
  ∀ (p e : ℕ), Nat.Prime p → 0 < e →
    Nat.card (Units (TelveenusTQuaternionRing (p ^ e))) =
      p ^ (2 * (e - 1)) * Nat.card (Units (TelveenusTQuaternionRing p))
