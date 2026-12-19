/-
  魔女こいにっき • Recall flags, Lean 4.19.0
  See recall.csv for the SCRIPT.SRC instructions behind these constants.

  Scope: start at zero, retain this value across the modeled actions, and
  include only these four bitwise OR updates. The list is newest first.
  This is a local model. It does not assume every list is playable.
-/
import Std

namespace MajoKoi

inductive Recall where
  | pro2_1_15 | a_7_01 | j_6_01 | j_6_13
  deriving DecidableEq, Repr
open Recall

def mask : Recall → Nat
  | pro2_1_15 => 2  -- ED_3_02
  | a_7_01    => 8  -- ED_3_04
  | j_6_01    => 4  -- ED_3_03
  | j_6_13    => 1  -- ED_3_01

def flags : List Recall → Nat
  | [] => 0
  | r :: past => flags past ||| mask r

def collected (past : List Recall) : Prop :=
  pro2_1_15 ∈ past ∧ a_7_01 ∈ past ∧ j_6_01 ∈ past ∧ j_6_13 ∈ past

private def fromMembership (past : List Recall) : Nat :=
  (if pro2_1_15 ∈ past then 2 else 0) |||
  (if a_7_01 ∈ past then 8 else 0) |||
  (if j_6_01 ∈ past then 4 else 0) |||
  (if j_6_13 ∈ past then 1 else 0)

private theorem invariant (past : List Recall) :
    flags past = fromMembership past := by
  induction past with
  | nil => rfl
  | cons r past ih =>
    rw [flags, ih]
    by_cases h₁ : pro2_1_15 ∈ past <;> by_cases h₂ : a_7_01 ∈ past <;>
      by_cases h₃ : j_6_01 ∈ past <;> by_cases h₄ : j_6_13 ∈ past <;>
      cases r <;> simp [fromMembership, mask, h₁, h₂, h₃, h₄]

/-- The equality test is satisfied precisely when all four choices have occurred. -/
theorem complete_iff_all (past : List Recall) :
    flags past = 15 ↔ collected past := by
  rw [invariant]
  unfold fromMembership collected
  by_cases h₁ : pro2_1_15 ∈ past <;> by_cases h₂ : a_7_01 ∈ past <;>
    by_cases h₃ : j_6_01 ∈ past <;> by_cases h₄ : j_6_13 ∈ past <;>
    simp [h₁, h₂, h₃, h₄]

/-- Selecting one memory again cannot increase its contribution. -/
theorem repeat_same (r : Recall) (past : List Recall) :
    flags (r :: r :: past) = flags (r :: past) := by
  simp [invariant, fromMembership]

example : flags [j_6_01, j_6_13, pro2_1_15, a_7_01] = 15 := by decide
example : flags [j_6_01, j_6_01, pro2_1_15, a_7_01] = 14 := by decide

#print axioms complete_iff_all
#print axioms repeat_same
end MajoKoi
