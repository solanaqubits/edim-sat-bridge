import Bridge.Decoded
import OAI.Algorithms.SubexponentialSAT.SAT

namespace Bridge
open OAI.Algorithms.SubexponentialSAT

def bounded (n : ℕ) (l : Nat × Bool) : Option (SAT.Literal (Fin n)) :=
  if h : l.1 < n then some ⟨⟨l.1, h⟩, l.2⟩ else none

def clause (n : ℕ) (row : Std.Sat.CNF.Clause Nat) : SAT.Clause (Fin n) :=
  (row.filterMap (bounded n)).toFinset

/-- The sized domain stays fixed even for an empty formula. Only use on valid inputs. -/
def pack (n : ℕ) (f : Std.Sat.CNF Nat) : SAT.CNF (Fin n) :=
  (f.clauses.toList.map (clause n)).toFinset

def extend {n : ℕ} (a : Fin n → Bool) (i : Nat) : Bool :=
  if h : i < n then a ⟨i,h⟩ else false

def models (n : ℕ) (f : Std.Sat.CNF Nat) : Finset (Fin n → Bool) :=
  Finset.univ.filter fun a => f.eval (extend a)

end Bridge
