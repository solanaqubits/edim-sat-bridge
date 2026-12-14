import Std.Tactic.BVDecide.LRAT.Checker

namespace IMBench
open Std.Sat Std.Tactic.BVDecide

def decodeCNF (n : Nat) (raw : Array (List Int)) : Option (CNF Nat) := do
  guard (n > 0)
  let rows ← raw.mapM fun row => do
    guard (row.length == 3 && (row.map Int.natAbs).eraseDups.length == 3)
    row.mapM fun lit => do
      guard (lit != 0 && lit.natAbs <= n)
      return (lit.natAbs - 1, decide (lit > 0))
  return ⟨rows⟩

end IMBench
