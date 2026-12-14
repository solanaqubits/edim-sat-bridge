import Bridge.EDIM
namespace Bridge
-- Negative control. Same theorem text, different body of Valid.
def Valid (n : Nat) (f : Std.Sat.CNF Nat) : Prop :=
  ∀ row ∈ f.clauses, row.length = 3 ∧ ∀ lit ∈ row, lit.1 ≤ n

theorem decoded {n : Nat} {raw : Array (List Int)} {f : Std.Sat.CNF Nat}
    (h : IMBench.decodeCNF n raw = some f) : Valid n f := by sorry
end Bridge
