/-
Static model for the default map, based on SCRIPT.SRC at 0x3B8C–0x4334.
It counts diary-block orders, not paths through all local menus.
It abstracts the title screen, successful menu returns, and save data.
-/
import Std
namespace MajoKoi.Orders
inductive Book where
 | K | L | S | F | R | H | M | P | D
 deriving Repr, DecidableEq, BEq
open Book

def available (used : List Book) : List Book :=
  let n := used.length
  if n == 7 then [P] else
  if n == 8 then [D] else
  let pool := if n % 2 == 0 then [K,L,S,F] else [M,R,H]
  pool.filter fun b =>
    !(used.contains b) && (b != S || used.contains R) && (b != F || used.contains H)

def grow (paths : List (List Book)) : List (List Book) :=
  paths.flatMap fun p => (available p).map fun b => p ++ [b]

def schedules : Nat → List (List Book)
 | 0 => [[]]
 | n+1 => grow (schedules n)

def before (a b : Book) (xs : List Book) : Bool := xs.idxOf a < xs.idxOf b

def valid (xs : List Book) : Bool :=
  xs.length == 9 && [K,L,S,F,R,H,M,P,D].all (xs.contains ·) &&
  xs.drop 7 == [P,D] && before R S xs && before H F xs && xs.idxOf R < 6

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000
theorem schedule_count : (schedules 9).length = 28 := by decide +kernel
theorem complete_and_ordered : (schedules 9).all valid = true := by decide +kernel
theorem different_paths : (schedules 9).eraseDups.length = 28 := by decide +kernel

-- The encoded recall order is derived from R, the day-seven frame and D.
-- This definition follows the real positions in a full pass, prior to any early exit.
def recallAt (dayIndex : Nat) (b : Book) : List Nat :=
  (if dayIndex == 6 then [8] else []) ++
  (if b == R then [2] else if b == D then [4,1] else [])

def recallOrder (p : List Book) : List Nat :=
  p.zipIdx.flatMap fun (b,i) => recallAt i b

theorem stable_recall_order :
    (schedules 9).all (fun p => recallOrder p == [2,8,4,1]) = true := by decide +kernel

-- The following ranks are computed externally from the 28 reconstructed
-- first-pass traces. They do not encode what a reader actually inferred.
def alignedSteps : List (List Nat) := [
  [4092, 22504, 23415, 25465, 26975, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650],
  [4092, 16327, 17238, 19288, 26975, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650],
  [4092, 16327, 17238, 19288, 27255, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650],
  [4092, 22504, 23415, 25465, 26975, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650],
  [4092, 16682, 17593, 19643, 26975, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650],
  [4092, 16682, 17593, 19643, 27610, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650],
  [4092, 22504, 23415, 25465, 26975, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650],
  [4092, 14779, 15690, 17740, 27610, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650],
  [4092, 8127, 9038, 11088, 26975, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650],
  [4092, 8127, 9038, 11088, 27610, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650],
  [4092, 8127, 9038, 11088, 27610, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650],
  [4092, 8127, 9038, 11088, 27255, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650],
  [4092, 8127, 9038, 11088, 27610, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650],
  [4092, 8127, 9038, 11088, 27610, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650],
  [4092, 22504, 23415, 25465, 26975, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650],
  [4092, 15830, 16741, 18791, 26975, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650],
  [4092, 15830, 16741, 18791, 26758, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650],
  [4092, 22504, 23415, 25465, 26975, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650],
  [4092, 16682, 17593, 19643, 26975, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650],
  [4092, 16682, 17593, 19643, 27610, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650],
  [4092, 22504, 23415, 25465, 26975, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650],
  [4092, 14779, 15690, 17740, 27610, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650],
  [4092, 7630, 8541, 10591, 26975, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650],
  [4092, 7630, 8541, 10591, 27610, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650],
  [4092, 7630, 8541, 10591, 27610, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650],
  [4092, 7630, 8541, 10591, 26758, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650],
  [4092, 7630, 8541, 10591, 27610, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650],
  [4092, 7630, 8541, 10591, 27610, 34311, 34619, 34677, 38190, 38752, 38774, 39250, 39294, 39470, 39471, 39477, 39650]]
-- Columns use JSON IDs [4092, 6156, 7067, 9117, 14044, 14626, 14934, 14992, 37428, 29021, 38814, 39290, 39334, 39510, 40188, 39511, 39684].
def increasing : List Nat → Bool
 | [] | [_] => true
 | a::b::xs => decide (a < b) && increasing (b::xs)
theorem anchor_order :
  alignedSteps.length = 28 ∧ alignedSteps.all
    (fun xs => xs.length == 17 && increasing xs) = true := by decide +kernel

-- Each pair is one proposed precedence edge from dependencies.csv.
-- Increasing node IDs witness acyclicity of this candidate graph.
def precedences : List (Nat × Nat) := [(1, 2), (3, 4), (1, 4), (2, 5), (4, 5), (4, 6), (5, 7), (6, 7), (7, 8), (8, 9), (9, 10), (10, 11), (11, 12), (12, 13), (13, 14), (14, 15), (15, 16), (16, 17), (17, 18), (16, 19), (18, 20), (20, 21), (21, 22), (22, 23), (20, 24), (20, 25), (20, 26), (20, 27), (27, 28), (20, 29), (23, 30), (30, 31), (31, 32), (32, 33), (19, 33), (33, 34), (34, 35), (17, 36), (32, 36), (36, 37), (37, 38), (38, 39), (39, 40), (35, 41), (40, 41), (41, 42), (42, 43), (43, 44), (44, 45), (45, 46), (46, 47), (47, 48), (48, 49), (49, 50), (50, 51), (50, 52), (51, 53), (52, 53), (53, 54), (54, 55), (55, 56), (56, 57), (57, 58), (57, 59), (57, 60), (60, 61), (59, 62), (61, 62), (62, 63), (63, 64)]
theorem chronology_forward :
  precedences.all (fun (x,y) => 0 < x && x < y && y <= 64) = true := by decide +kernel

#print axioms schedule_count
#print axioms different_paths
#print axioms complete_and_ordered
#print axioms stable_recall_order
#print axioms anchor_order
#print axioms chronology_forward
end MajoKoi.Orders
