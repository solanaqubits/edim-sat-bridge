import Bridge.EDIM

-- Independently stated decoder contract. This file is an input to Comparator only.
namespace Bridge

def Valid (n : Nat) (f : Std.Sat.CNF Nat) : Prop :=
  ∀ row ∈ f.clauses, row.length = 3 ∧ ∀ lit ∈ row, lit.1 < n

theorem decoded {n : Nat} {raw : Array (List Int)} {f : Std.Sat.CNF Nat}
    (h : IMBench.decodeCNF n raw = some f) : Valid n f := by
  sorry

end Bridge
