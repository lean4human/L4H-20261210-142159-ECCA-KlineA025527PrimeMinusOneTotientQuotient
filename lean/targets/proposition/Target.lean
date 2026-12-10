import Mathlib

def wishpool_target_prop : Prop :=
  ∀ j : ℤ, 1 ≤ j →
    let p := Nat.nth Nat.Prime (j.toNat - 1)
    let m := p - 1
    (m.factorial : ℚ) / (Nat.lcmUpto m : ℚ) =
      (Nat.totient m.factorial : ℚ) / (Nat.totient (Nat.lcmUpto m) : ℚ)
